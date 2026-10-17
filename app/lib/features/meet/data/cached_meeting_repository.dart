import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../../content/data/cached_content_repository.dart';
import '../domain/meeting_repository.dart';

part 'cached_meeting_repository.g.dart';

/// Meetings in Drift, writes replayed through the outbox with tags
/// `meeting:<action>:<meetingId>:<personId>` so completions can confirm
/// (swap the local id for the server's) or revert.
class CachedMeetingRepository implements MeetingRepository {
  CachedMeetingRepository(this._db, this._api, this._outbox) {
    _outbox.onComplete(_tagPrefix, _onComplete);
  }

  static const _tagPrefix = 'meeting';
  static const locationsDocKey = 'meeting_locations';

  final AppDatabase _db;
  final MeetingApi _api;
  final OutboxWorker _outbox;
  final _failures = StreamController<MeetingFailure>.broadcast();

  @override
  Stream<List<Meeting>> watchMeetings() => _db.socialDao.watchMeetings();

  @override
  Stream<MeetingFailure> get failures => _failures.stream;

  @override
  Stream<List<MeetingLocation>> watchLocations() => _db.contentDao.watchDoc(locationsDocKey).map(
    (d) => [for (final j in (d?['locations'] as List?) ?? const []) MeetingLocation.fromJson((j! as Map).cast<String, Object?>())],
  );

  @override
  Future<void> request({required String personId, required int startMin, required MeetingLocation location, String note = ''}) async {
    final id = 'local-${const Uuid().v4()}';
    await _db.socialDao.upsertMeeting(
      Meeting(id: id, personId: personId, direction: MeetingDirection.outgoing, status: MeetingStatus.pending, startMin: startMin, location: location.name, locationId: location.id, note: note, pending: true),
    );
    await _outbox.enqueue(
      method: 'POST',
      path: '/meetings',
      body: {'recipientId': personId, 'startsAt': Meeting.startsAtIsoFor(startMin), 'locationId': location.id, if (note.isNotEmpty) 'note': note},
      tag: _tag('request', id, personId),
      priority: 1,
    );
  }

  @override
  Future<void> propose({required String meetingId, required int startMin, required MeetingLocation location, String note = ''}) async {
    final m = await _db.socialDao.getMeeting(meetingId);
    if (m == null) return;
    await _db.socialDao.upsertMeeting(
      m.copyWith(direction: MeetingDirection.outgoing, status: MeetingStatus.pending, startMin: startMin, location: location.name, locationId: location.id, note: note.isEmpty ? m.note : note, pending: true),
    );
    await _outbox.enqueue(
      method: 'POST',
      path: '/meetings/$meetingId/propose',
      body: {'startsAt': Meeting.startsAtIsoFor(startMin), 'locationId': location.id},
      tag: _tag('propose', meetingId, m.personId),
      priority: 1,
    );
  }

  @override
  Future<void> accept(String meetingId) => _transition(meetingId, 'accept', MeetingStatus.accepted);

  @override
  Future<void> decline(String meetingId) => _transition(meetingId, 'decline', MeetingStatus.declined);

  @override
  Future<void> cancel(String meetingId) => _transition(meetingId, 'cancel', MeetingStatus.cancelled);

  Future<void> _transition(String meetingId, String action, MeetingStatus status) async {
    final m = await _db.socialDao.getMeeting(meetingId);
    if (m == null) return;
    if (status.isOpen) {
      await _db.socialDao.upsertMeeting(m.copyWith(status: status, pending: true));
    } else {
      await _db.socialDao.deleteMeeting(meetingId);
    }
    if (meetingId.startsWith('local-')) return; // never reached the server; nothing to tell it
    await _outbox.enqueue(method: 'POST', path: '/meetings/$meetingId/$action', tag: _tag(action, meetingId, m.personId), priority: 1);
  }

  @override
  Future<void> restore(Meeting meeting) async {
    if (meeting.status == MeetingStatus.pending && meeting.direction == MeetingDirection.outgoing) {
      // A pending request can be sent again as-is.
      await request(personId: meeting.personId, startMin: meeting.startMin, location: MeetingLocation(id: meeting.locationId ?? '', name: meeting.location, tables: 0), note: meeting.note);
      return;
    }
    // The server copy is cancelled for good; ask again so the table is held anew.
    await request(personId: meeting.personId, startMin: meeting.startMin, location: MeetingLocation(id: meeting.locationId ?? '', name: meeting.location, tables: 0), note: meeting.note);
  }

  @override
  Future<MeetingAvailability?> availability(String personId) async {
    try {
      return await _api.fetchAvailability(withId: personId);
    } catch (e) {
      debugPrint('availability unavailable, falling back to local: $e');
      return null;
    }
  }

  @override
  Future<LocationAvailability?> freeTables(int startMin) async {
    try {
      return await _api.fetchLocationAvailability(startMin: startMin);
    } catch (e) {
      debugPrint('table availability unavailable: $e');
      return null;
    }
  }

  @override
  Future<void> refresh() async {
    final server = await _api.fetchMeetings();
    await _db.socialDao.upsertPeople([for (final m in server) if (m.otherParty != null) m.otherParty!]);
    await _db.socialDao.replaceMeetings([for (final m in server) if (m.status.isOpen) m]);
  }

  @override
  Future<void> refreshLocations() async {
    final locations = await _api.fetchLocations();
    if (locations.isEmpty) return;
    await _db.contentDao.putDoc(locationsDocKey, {'locations': [for (final l in locations) l.toJson()]});
  }

  Future<void> _onComplete(OutboxRow row, OutboxResult result) async {
    final parts = row.tag!.split(':');
    if (parts.length < 4) return;
    final action = parts[1];
    final id = parts[2];
    final personId = parts[3];
    final local = await _db.socialDao.getMeeting(id);
    if (result.isOk) {
      final body = result.body;
      if (body != null && body['id'] is String) {
        final server = Meeting.fromApiJson(body);
        if (local != null && local.id != server.id) await _db.socialDao.deleteMeeting(local.id);
        if (server.status.isOpen) {
          await _db.socialDao.upsertMeeting(server.copyWith(pending: false));
        } else {
          await _db.socialDao.deleteMeeting(server.id);
        }
      } else if (local != null) {
        await _db.socialDao.upsertMeeting(local.copyWith(pending: false));
      }
      return;
    }
    // Terminal failure: drop the optimistic request / revert the transition.
    if (action == 'request' && local != null) await _db.socialDao.deleteMeeting(local.id);
    if (action == 'accept' || action == 'propose') {
      try {
        await refresh();
      } catch (_) {}
    }
    _failures.add(MeetingFailure(personId: personId, action: action, error: result.error!));
  }

  static String _tag(String action, String meetingId, String personId) => '$_tagPrefix:$action:$meetingId:$personId';

  void dispose() => _failures.close();
}

@Riverpod(keepAlive: true)
MeetingRepository meetingRepository(Ref ref) {
  final repo = CachedMeetingRepository(ref.watch(appDatabaseProvider), ref.watch(meetingApiProvider), ref.watch(outboxWorkerProvider));
  ref.onDispose(repo.dispose);
  return repo;
}

@Riverpod(keepAlive: true)
Stream<List<Meeting>> meetings(Ref ref) => ref.watch(meetingRepositoryProvider).watchMeetings();

@Riverpod(keepAlive: true)
Stream<MeetingFailure> meetingFailures(Ref ref) => ref.watch(meetingRepositoryProvider).failures;

/// Open meetings keyed by the other person (prototype `st.meet[pid]`).
@riverpod
Map<String, Meeting> meetingByPerson(Ref ref) => {
  for (final m in ref.watch(meetingsProvider).value ?? const <Meeting>[])
    if (m.status.isOpen) m.personId: m,
};

/// Meeting locations: the server's list, else the seed's.
@Riverpod(keepAlive: true)
Stream<List<MeetingLocation>> meetingLocations(Ref ref) => ref.watch(meetingRepositoryProvider).watchLocations();

/// The server's locations until cached, else the seed's from the lists document.
@riverpod
List<MeetingLocation> locationsOrSeed(Ref ref) {
  final server = ref.watch(meetingLocationsProvider).value ?? const <MeetingLocation>[];
  if (server.isNotEmpty) return server;
  return (ref.watch(eventListsProvider).value ?? const EventLists()).locations;
}
