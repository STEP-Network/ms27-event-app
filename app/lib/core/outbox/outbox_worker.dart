import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../data/api_exception.dart';
import '../db/app_database.dart';
import '../mock/mock_server.dart';
import '../network/dio_client.dart';

part 'outbox_worker.g.dart';

/// Result of replaying one queued write.
class OutboxResult {
  const OutboxResult.ok(this.statusCode, [this.body]) : error = null;
  const OutboxResult.failed(this.error) : statusCode = 0, body = null;

  final int statusCode;
  final Map<String, Object?>? body;
  final ApiException? error;

  bool get isOk => error == null;
}

/// How queued writes reach a backend: Dio in prod, the in-memory server in mock.
abstract class OutboxTransport {
  Future<OutboxResult> send(OutboxRow row);
}

class HttpOutboxTransport implements OutboxTransport {
  HttpOutboxTransport(this._dio);
  final Dio _dio;

  @override
  Future<OutboxResult> send(OutboxRow row) async {
    try {
      final res = await _dio.request<Object?>(
        row.path,
        data: row.bodyJson == null ? null : jsonDecode(row.bodyJson!),
        options: Options(method: row.method, headers: {'Idempotency-Key': row.id}),
      );
      final data = res.data;
      return OutboxResult.ok(res.statusCode ?? 200, data is Map ? data.cast<String, Object?>() : null);
    } catch (e) {
      return OutboxResult.failed(apiExceptionOf(e));
    }
  }
}

class MockOutboxTransport implements OutboxTransport {
  MockOutboxTransport(this._server);
  final MockServer _server;

  @override
  Future<OutboxResult> send(OutboxRow row) async {
    try {
      final res = await _server.handle(
        row.method,
        row.path,
        row.bodyJson == null ? null : jsonDecode(row.bodyJson!) as Map<String, Object?>,
        idempotencyKey: row.id,
      );
      if (res.isError) return OutboxResult.failed(res.toException());
      return OutboxResult.ok(res.status, res.body);
    } on ApiException catch (e) {
      return OutboxResult.failed(e);
    }
  }
}

/// A queued write the server rejected for good (terminal 4xx or retries exhausted).
class OutboxFailure {
  const OutboxFailure(this.row, this.error);
  final OutboxRow row;
  final ApiException error;
}

/// Called when a queued write finishes: `result.isOk` → confirm the optimistic
/// change; terminal failure → revert and surface to the user.
typedef OutboxCompletion = Future<void> Function(OutboxRow row, OutboxResult result);

/// Drains the outbox in priority/FIFO order with exponential backoff; one in-flight
/// request at a time so writes stay ordered.
class OutboxWorker {
  OutboxWorker(this._db, this._transport, {this.maxAttempts = 8, this.baseDelay = const Duration(seconds: 2)});

  final AppDatabase _db;
  final OutboxTransport _transport;
  final int maxAttempts;
  final Duration baseDelay;
  final Map<String, OutboxCompletion> _completions = {};
  final _drained = StreamController<void>.broadcast();
  final _failures = StreamController<OutboxFailure>.broadcast();
  Timer? _retryTimer;
  bool _draining = false;
  bool _again = false;

  /// Fires after each drain pass that processed at least one row.
  Stream<void> get drained => _drained.stream;

  /// Terminal failures, after the tag-specific completion ran.
  Stream<OutboxFailure> get failures => _failures.stream;

  /// Registers the completion handler for rows whose [OutboxRow.tag] starts with
  /// [tagPrefix] (e.g. `agenda`).
  void onComplete(String tagPrefix, OutboxCompletion handler) => _completions[tagPrefix] = handler;

  Future<String> enqueue({
    required String method,
    required String path,
    Map<String, Object?>? body,
    String? tag,
    int priority = 0,
  }) async {
    final id = const Uuid().v4();
    await _db.outboxDao.enqueue(
      OutboxCompanion.insert(
        id: id,
        createdAt: DateTime.now(),
        method: method,
        path: path,
        bodyJson: Value(body == null ? null : jsonEncode(body)),
        tag: Value(tag),
        priority: Value(priority),
        nextAttemptAt: DateTime.now(),
      ),
    );
    unawaited(drain());
    return id;
  }

  Future<void> drain() async {
    if (_draining) {
      _again = true;
      return;
    }
    _draining = true;
    try {
      var processed = 0;
      do {
        _again = false;
        final rows = await _db.outboxDao.due(DateTime.now());
        for (final row in rows) {
          processed++;
          final result = await _transport.send(row);
          if (result.isOk) {
            await _db.outboxDao.markDone(row.id);
            await _complete(row, result);
          } else if (result.error!.isRetryable && (result.error!.isTransport || row.attempts + 1 < maxAttempts)) {
            // Transport errors (offline) never exhaust the attempts: the row waits,
            // with capped backoff, until the network is back; a reconnect calls
            // [drainNow].
            final attempts = row.attempts + 1;
            final delay = baseDelay * pow(2, attempts - 1).toDouble();
            final capped = delay > const Duration(minutes: 10) ? const Duration(minutes: 10) : delay;
            await _db.outboxDao.retryLater(row.id, attempts: attempts, nextAttemptAt: DateTime.now().add(capped), error: result.error.toString());
            _scheduleRetry(capped);
          } else {
            await _db.outboxDao.markFailed(row.id, result.error.toString());
            await _complete(row, result);
            _failures.add(OutboxFailure(row, result.error!));
          }
        }
      } while (_again);
      if (processed > 0) _drained.add(null);
    } finally {
      _draining = false;
    }
  }

  Future<void> _complete(OutboxRow row, OutboxResult result) async {
    final tag = row.tag;
    if (tag == null) return;
    for (final e in _completions.entries) {
      if (tag.startsWith(e.key)) {
        try {
          await e.value(row, result);
        } catch (err, st) {
          debugPrint('outbox completion for $tag failed: $err\n$st');
        }
      }
    }
  }

  void _scheduleRetry(Duration after) {
    _retryTimer?.cancel();
    _retryTimer = Timer(after, () => unawaited(drain()));
  }

  /// Reconnect path: every pending row becomes due at once, then drains in order.
  Future<void> drainNow() async {
    await _db.outboxDao.makeAllDue(DateTime.now());
    _retryTimer?.cancel();
    await drain();
  }

  void start() => unawaited(drain());

  void dispose() {
    _retryTimer?.cancel();
    _drained.close();
    _failures.close();
  }
}

@Riverpod(keepAlive: true)
OutboxTransport outboxTransport(Ref ref) => HttpOutboxTransport(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
Stream<OutboxFailure> outboxFailures(Ref ref) => ref.watch(outboxWorkerProvider).failures;

@Riverpod(keepAlive: true)
OutboxWorker outboxWorker(Ref ref) {
  final worker = OutboxWorker(ref.watch(appDatabaseProvider), ref.watch(outboxTransportProvider));
  ref.onDispose(worker.dispose);
  return worker;
}
