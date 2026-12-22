import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/models/models.dart';
import '../../content/data/cached_content_repository.dart';

part 'qa_repository.g.dart';

/// Live polls for one session: an in-memory state refreshed by
/// `GET /sessions/:id/live` (ETag → 304) every [pollEvery] while [watchLive]
/// has a listener and the session is live. Votes answer right away and patch
/// the state locally. (The Q&A half left on 2026-12-22; the name stays so the
/// diff stays small.)
class QaRepository {
  QaRepository(this._api, {this.pollEvery = const Duration(seconds: 5)});

  final QaApi _api;
  final Duration pollEvery;
  final Map<String, SessionLive> _state = {};
  final Map<String, StreamController<SessionLive>> _controllers = {};
  final Map<String, Timer> _timers = {};
  final Map<String, int> _listeners = {};

  SessionLive? current(String sessionId) => _state[sessionId];

  /// Emits the cached state, then every change; polling runs only while listened.
  Stream<SessionLive> watchLive(String sessionId) {
    // ignore: close_sinks, closed in dispose
    final ctl = _controllers.putIfAbsent(
      sessionId,
      () => StreamController<SessionLive>.broadcast(
        onListen: () {
          _listeners[sessionId] = (_listeners[sessionId] ?? 0) + 1;
          _start(sessionId);
        },
        onCancel: () {
          _listeners[sessionId] = (_listeners[sessionId] ?? 1) - 1;
          if ((_listeners[sessionId] ?? 0) <= 0) _stop(sessionId);
        },
      ),
    );
    return _withCached(sessionId, ctl.stream);
  }

  Stream<SessionLive> _withCached(String sessionId, Stream<SessionLive> live) async* {
    final cached = _state[sessionId];
    if (cached != null) yield cached;
    yield* live;
  }

  void _start(String sessionId) {
    _timers[sessionId]?.cancel();
    unawaited(refresh(sessionId));
    _timers[sessionId] = Timer.periodic(pollEvery, (_) => unawaited(refresh(sessionId)));
  }

  void _stop(String sessionId) {
    _timers.remove(sessionId)?.cancel();
  }

  Future<void> refresh(String sessionId) async {
    try {
      final fetch = await _api.fetchLive(sessionId, etag: _state[sessionId]?.etag);
      if (fetch.modified) _emit(fetch.live!);
      // A session that is not live only needs the one read.
      final s = _state[sessionId];
      if (s != null && !s.isLive) _stop(sessionId);
    } catch (e) {
      debugPrint('live refresh failed for $sessionId: $e');
    }
  }

  void _emit(SessionLive live) {
    _state[live.sessionId] = live;
    final ctl = _controllers[live.sessionId]; // ignore: close_sinks, closed in dispose
    if (ctl != null && !ctl.isClosed) ctl.add(live);
  }

  /// One-shot poll vote; the returned poll view replaces the local one.
  Future<LivePoll> votePoll(String sessionId, String pollId, String optionId) async {
    final poll = await _api.votePoll(pollId, optionId);
    final s = _state[sessionId];
    if (s != null) _emit(s.copyWith(polls: [for (final p in s.polls) p.id == pollId ? poll : p]));
    return poll;
  }

  void dispose() {
    for (final t in _timers.values) {
      t.cancel();
    }
    for (final c in _controllers.values) {
      c.close();
    }
  }
}

@Riverpod(keepAlive: true)
QaRepository qaRepository(Ref ref) {
  final every = (ref.watch(eventConfigDocProvider).value?['pollIntervalSec'] as Map?)?['qa'];
  final repo = QaRepository(ref.watch(qaApiProvider), pollEvery: Duration(seconds: every is num && every >= 2 ? every.toInt() : 5));
  ref.onDispose(repo.dispose);
  return repo;
}

/// Live state for a session; polls only while a widget watches it.
@riverpod
Stream<SessionLive> liveState(Ref ref, String sessionId) => ref.watch(qaRepositoryProvider).watchLive(sessionId);
