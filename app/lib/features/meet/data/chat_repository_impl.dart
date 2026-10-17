import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../domain/chat_repository.dart';

part 'chat_repository_impl.g.dart';

/// Chat lines in Drift; sends go through the outbox (tag `chat:send:` +
/// meeting id + local id), the completion swaps in the server row. The screen polls
/// [refresh] every 5 s while open; pushes / sync refresh it otherwise.
class CachedChatRepository implements ChatRepository {
  CachedChatRepository(this._db, this._api, this._outbox) {
    _outbox.onComplete('chat', _onComplete);
  }

  final AppDatabase _db;
  final MeetingApi _api;
  final OutboxWorker _outbox;

  @override
  Stream<List<ChatMessage>> watchMessages(String meetingId) => _db.socialDao.watchMessages(meetingId);

  @override
  Future<void> send(String meetingId, String body, {bool quick = false}) async {
    final text = body.trim();
    if (text.isEmpty) return;
    final id = 'local-${const Uuid().v4()}';
    await _db.socialDao.upsertMessages([
      ChatMessage(id: id, meetingId: meetingId, fromMe: true, body: text, kind: quick ? 'quick' : 'text', createdAt: DateTime.now(), pending: true),
    ]);
    await _outbox.enqueue(method: 'POST', path: '/meetings/$meetingId/messages', body: {'body': text, 'kind': quick ? 'quick' : 'text'}, tag: 'chat:send:$meetingId:$id');
  }

  @override
  Future<void> refresh(String meetingId) async {
    final cached = await _db.socialDao.getMessages(meetingId);
    final newest = cached.where((m) => !m.pending).map((m) => m.createdAt).fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);
    try {
      final fresh = await _api.fetchMessages(meetingId, after: newest);
      if (fresh.isNotEmpty) await _db.socialDao.upsertMessages(fresh);
    } catch (e) {
      debugPrint('chat refresh failed: $e');
    }
  }

  @override
  Future<void> markRead(String meetingId) async {
    final theirs = (await _db.socialDao.getMessages(meetingId)).where((m) => !m.fromMe && m.readAt == null).toList();
    final meeting = await _db.socialDao.getMeeting(meetingId);
    if (meeting != null && meeting.unreadCount > 0) await _db.socialDao.upsertMeeting(meeting.copyWith(unreadCount: 0));
    if (theirs.isEmpty) return;
    final now = DateTime.now();
    await _db.socialDao.upsertMessages([for (final m in theirs) m.copyWith(readAt: now)]);
    await _outbox.enqueue(method: 'POST', path: '/meetings/$meetingId/messages/read', body: {'upToId': theirs.last.id}, tag: 'chat:read:$meetingId');
  }

  Future<void> _onComplete(OutboxRow row, OutboxResult result) async {
    final parts = row.tag!.split(':');
    if (parts.length < 4 || parts[1] != 'send') return;
    final localId = parts[3];
    if (result.isOk) {
      final body = result.body;
      if (body != null && body['id'] is String) {
        await _db.socialDao.deleteMessage(localId);
        await _db.socialDao.upsertMessages([ChatMessage.fromApiJson(body, myAccountId: body['senderId'] as String? ?? '')]);
      }
      return;
    }
    // 403 chat_not_allowed / other terminal: the line never left, drop it.
    await _db.socialDao.deleteMessage(localId);
  }
}

@Riverpod(keepAlive: true)
ChatRepository chatRepository(Ref ref) => CachedChatRepository(ref.watch(appDatabaseProvider), ref.watch(meetingApiProvider), ref.watch(outboxWorkerProvider));

@riverpod
Stream<List<ChatMessage>> chatMessages(Ref ref, String meetingId) => ref.watch(chatRepositoryProvider).watchMessages(meetingId);

/// Polls the meeting's messages every 5 s while something watches it (the
/// chat screen); the first pull is immediate.
@riverpod
Stream<void> chatPoller(Ref ref, String meetingId, {Duration every = const Duration(seconds: 5)}) async* {
  final repo = ref.watch(chatRepositoryProvider);
  await repo.refresh(meetingId);
  yield null;
  yield* Stream<void>.periodic(every).asyncMap((_) => repo.refresh(meetingId));
}

/// The meeting whose chat is on screen (its pushes refresh silently instead of a banner).
@Riverpod(keepAlive: true)
class ActiveChat extends _$ActiveChat {
  @override
  String? build() => null;

  void set(String? meetingId) => state = meetingId;

  /// Clears [meetingId] if it is still the active one; safe after the
  /// container is gone (the chat screen calls it from `dispose`).
  void clear(String meetingId) {
    if (!ref.mounted || state != meetingId) return;
    state = null;
  }
}
