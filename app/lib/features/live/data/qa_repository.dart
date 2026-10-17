import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/models/models.dart';
import '../../content/data/cached_content_repository.dart';

part 'qa_repository.g.dart';

/// Live Q&A + polls for one session: an in-memory state refreshed by
/// `GET /sessions/:id/live` (ETag → 304) every [pollEvery] while [watchLive]
/// has a listener and the session is live or Q&A-enabled. Writes answer right
/// away (votes, questions) and patch the state locally.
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
      // A session that is neither live nor Q&A-enabled only needs the one read.
      final s = _state[sessionId];
      if (s != null && !s.isLive && !s.qaEnabled) _stop(sessionId);
    } catch (e) {
      debugPrint('live refresh failed for $sessionId: $e');
    }
  }

  void _emit(SessionLive live) {
    _state[live.sessionId] = live;
    final ctl = _controllers[live.sessionId]; // ignore: close_sinks, closed in dispose
    if (ctl != null && !ctl.isClosed) ctl.add(live);
  }

  /// `POST /sessions/:id/questions`; the new question joins the list at once.
  Future<LiveQuestion> ask(String sessionId, String body) async {
    final q = await _api.postQuestion(sessionId, body.trim());
    final s = _state[sessionId];
    if (s != null) _emit(s.copyWith(questions: [...s.questions, q]));
    return q;
  }

  /// Upvote toggle: optimistic count, then the server's count.
  Future<void> toggleVote(String sessionId, LiveQuestion q) async {
    final up = !q.voted;
    _patchQuestion(sessionId, q.id, (x) => x.copyWith(voted: up, voteCount: x.voteCount + (up ? 1 : -1)));
    try {
      final r = await _api.vote(q.id, up: up);
      _patchQuestion(sessionId, q.id, (x) => x.copyWith(voted: r.voted, voteCount: r.voteCount));
    } catch (_) {
      _patchQuestion(sessionId, q.id, (x) => x.copyWith(voted: q.voted, voteCount: q.voteCount));
      rethrow;
    }
  }

  /// One-shot poll vote; the returned poll view replaces the local one.
  Future<LivePoll> votePoll(String sessionId, String pollId, String optionId) async {
    final poll = await _api.votePoll(pollId, optionId);
    final s = _state[sessionId];
    if (s != null) _emit(s.copyWith(polls: [for (final p in s.polls) p.id == pollId ? poll : p]));
    return poll;
  }

  void _patchQuestion(String sessionId, String id, LiveQuestion Function(LiveQuestion) change) {
    final s = _state[sessionId];
    if (s == null) return;
    _emit(s.copyWith(questions: [for (final x in s.questions) x.id == id ? change(x) : x]));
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
