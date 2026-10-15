import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../domain/meeting_repository.dart';

part 'cached_meeting_repository.g.dart';

class CachedMeetingRepository implements MeetingRepository {
  CachedMeetingRepository(this._db, this._api, this._outbox);

  final AppDatabase _db;
  final MeetingApi _api;
  final OutboxWorker _outbox;

  @override
  Stream<List<Meeting>> watchMeetings() => _db.sessionsDao.watchMeetings();

  Future<void> _setStatus(String id, MeetingStatus status, String action) async {
    final all = await watchMeetings().first;
    final m = all.where((x) => x.id == id).firstOrNull;
    if (m == null) return;
    if (status == MeetingStatus.declined || status == MeetingStatus.cancelled) {
      await _db.sessionsDao.deleteMeeting(id);
    } else {
      await _db.sessionsDao.upsertMeeting(m.copyWith(status: status));
    }
    await _outbox.enqueue(method: 'POST', path: '/meetings/$id/$action', tag: 'meeting:$action:$id');
  }

  @override
  Future<void> accept(String meetingId) => _setStatus(meetingId, MeetingStatus.accepted, 'accept');

  @override
  Future<void> decline(String meetingId) => _setStatus(meetingId, MeetingStatus.declined, 'decline');

  @override
  Future<void> cancel(String meetingId) => _setStatus(meetingId, MeetingStatus.cancelled, 'cancel');

  @override
  Future<void> refresh() async {
    for (final m in await _api.fetchMeetings()) {
      if (m.status == MeetingStatus.declined || m.status == MeetingStatus.cancelled) {
        await _db.sessionsDao.deleteMeeting(m.id);
      } else {
        await _db.sessionsDao.upsertMeeting(m);
      }
    }
  }
}

@Riverpod(keepAlive: true)
MeetingRepository meetingRepository(Ref ref) =>
    CachedMeetingRepository(ref.watch(appDatabaseProvider), ref.watch(meetingApiProvider), ref.watch(outboxWorkerProvider));

@Riverpod(keepAlive: true)
Stream<List<Meeting>> meetings(Ref ref) => ref.watch(meetingRepositoryProvider).watchMeetings();
