import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../features/auth/data/auth_repository_impl.dart';
import '../data/api_providers.dart';
import '../data/apis.dart';
import '../db/app_database.dart';
import 'analytics_batch.dart';

part 'analytics_sink.g.dart';

/// Counter kinds the API accepts (`AnalyticsCounter.kind`).
abstract final class AnalyticsKinds {
  static const stripImpression = 'strip_impression';
  static const stripTap = 'strip_tap';
  static const kitSave = 'kit_save';
  static const kitCopy = 'kit_copy';
}

/// Fire-and-forget usage counters and events. Nothing personal goes in here:
/// refIds are slot ids and template variants, meta is free of PII.
abstract class AnalyticsSink {
  void count(String kind, String refId, {int by = 1});
  void event(String kind, {String? refId, Map<String, Object?>? meta});
  Future<void> flush();
}

/// Drops everything (widget tests, unbound sessions in tests).
class NoopAnalyticsSink implements AnalyticsSink {
  const NoopAnalyticsSink();
  @override
  void count(String kind, String refId, {int by = 1}) {}
  @override
  void event(String kind, {String? refId, Map<String, Object?>? meta}) {}
  @override
  Future<void> flush() async {}
}

/// Buffers in Drift `analytics_events` and posts `POST /analytics/batch` every
/// [interval] and when the app goes to the background, ≤200 counters + ≤100
/// events per request, each with its own `Idempotency-Key`. Rows stay queued
/// until a batch is accepted; without a bound session nothing is sent.
class DriftAnalyticsSink implements AnalyticsSink {
  DriftAnalyticsSink(
    this._db,
    this._api, {
    required this.canSend,
    DateTime Function()? now,
    this.interval = const Duration(seconds: 30),
    this.maxQueued = 5000,
  }) : _now = now ?? DateTime.now;

  final AppDatabase _db;
  final AnalyticsApi _api;

  /// Whether a bearer session exists (analytics is an authenticated route).
  final Future<bool> Function() canSend;
  final DateTime Function() _now;
  final Duration interval;
  final int maxQueued;

  Timer? _timer;
  AppLifecycleListener? _lifecycle;
  bool _flushing = false;
  int _writes = 0;

  void start() {
    _timer ??= Timer.periodic(interval, (_) => unawaited(flush()));
    _lifecycle ??= AppLifecycleListener(onPause: () => unawaited(flush()), onInactive: () => unawaited(flush()));
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _lifecycle?.dispose();
    _lifecycle = null;
  }

  @override
  void count(String kind, String refId, {int by = 1}) => unawaited(_write(() => _db.analyticsDao.bump(kind: kind, refId: refId, minute: minuteBucket(_now()), by: by)));

  @override
  void event(String kind, {String? refId, Map<String, Object?>? meta}) => unawaited(
    _write(() => _db.analyticsDao.addEvent(kind: kind, refId: refId, metaJson: meta == null ? null : jsonEncode(meta), at: _now())),
  );

  Future<void> _write(Future<void> Function() op) async {
    try {
      await op();
      if (++_writes % 100 == 0) await _db.analyticsDao.prune(maxQueued);
    } catch (e) {
      debugPrint('analytics write failed: $e');
    }
  }

  @override
  Future<void> flush() async {
    if (_flushing) return;
    _flushing = true;
    try {
      if (!await canSend()) return;
      while (true) {
        final rows = await _db.analyticsDao.pending(counters: maxCountersPerBatch, events: maxEventsPerBatch);
        if (rows.isEmpty) return;
        await _api.postBatch(batchBody(rows), idempotencyKey: const Uuid().v4());
        await _db.analyticsDao.deleteIds([for (final r in rows) r.id]);
      }
    } catch (e) {
      debugPrint('analytics flush failed: $e');
    } finally {
      _flushing = false;
    }
  }
}

@Riverpod(keepAlive: true)
AnalyticsSink analyticsSink(Ref ref) {
  final sink = DriftAnalyticsSink(
    ref.watch(appDatabaseProvider),
    ref.watch(analyticsApiProvider),
    canSend: () async => (await ref.read(authRepositoryProvider).currentSession()) != null,
  )..start();
  ref.onDispose(sink.dispose);
  return sink;
}
