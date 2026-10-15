import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../features/agenda/data/cached_agenda_repository.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/content/data/cached_content_repository.dart';
import '../../features/inbox/data/cached_inbox_repository.dart';
import '../../features/meet/data/cached_meeting_repository.dart';
import '../../features/program/data/cached_program_repository.dart';
import '../db/app_database.dart';
import '../outbox/outbox_worker.dart';

part 'sync_engine.g.dart';

const _seedKey = 'seed_version';
const _seedVersion = '1';

/// Keeps Drift in step with the backend: seeds on first launch (so the app is never
/// blank), then ticks on start, resume and every 60 s in the foreground. Against the
/// mock backend a tick after seeding is a no-op; the real engine will poll
/// `GET /content/manifest` and fetch changed collections with ETags (plan B2).
class SyncEngine {
  SyncEngine(this._ref, {this.interval = const Duration(seconds: 60)});

  final Ref _ref;
  final Duration interval;
  Timer? _timer;
  AppLifecycleListener? _lifecycle;
  StreamSubscription<void>? _drainSub;
  bool _running = false;
  bool _ticking = false;

  AppDatabase get _db => _ref.read(appDatabaseProvider);

  /// Loads content + programme once. Safe to await before the first frame.
  Future<void> seedIfNeeded() async {
    final seeded = await _db.kvGet(_seedKey);
    if (seeded == _seedVersion) return;
    await _syncShared();
    await _db.kvSet(_seedKey, _seedVersion);
  }

  void start() {
    if (_running) return;
    _running = true;
    _timer = Timer.periodic(interval, (_) => unawaited(tick()));
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(tick()));
    _drainSub = _ref.read(outboxWorkerProvider).drained.listen((_) => unawaited(tick(personalOnly: true)));
    unawaited(tick());
  }

  Future<void> tick({bool personalOnly = false}) async {
    if (_ticking) return;
    _ticking = true;
    try {
      final bound = (await _ref.read(authRepositoryProvider).currentSession()) != null;
      if (Env.isMock) {
        // Mock content never changes after the seed; personal state is replayed by
        // the outbox, so only re-pull it after a drain or when freshly bound.
        if (bound && (personalOnly || !_personalSeeded)) await _syncPersonal();
        return;
      }
      if (!personalOnly) await _syncShared();
      if (bound) await _syncPersonal();
    } catch (e, st) {
      debugPrint('sync tick failed: $e\n$st');
    } finally {
      _ticking = false;
    }
  }

  bool _personalSeeded = false;

  Future<void> _syncShared() async {
    await _ref.read(contentRepositoryProvider).refresh();
    await _ref.read(programRepositoryProvider).refresh();
  }

  Future<void> _syncPersonal() async {
    await _ref.read(agendaRepositoryProvider).refresh();
    await _ref.read(meetingRepositoryProvider).refresh();
    await _ref.read(inboxRepositoryProvider).refresh();
    _personalSeeded = true;
  }

  /// After a bind: pull the account's agenda, meetings and inbox.
  Future<void> syncAfterBind() => tick(personalOnly: true);

  void resetPersonal() => _personalSeeded = false;

  void dispose() {
    _timer?.cancel();
    _lifecycle?.dispose();
    unawaited(_drainSub?.cancel());
    _running = false;
  }
}

@Riverpod(keepAlive: true)
SyncEngine syncEngine(Ref ref) {
  final engine = SyncEngine(ref);
  ref.onDispose(engine.dispose);
  return engine;
}
