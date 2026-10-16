import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/daos/content_dao.dart';
import '../../../core/models/models.dart';
import '../domain/program_repository.dart';

part 'cached_program_repository.g.dart';

/// Programme cache over `GET /program`. Full pulls replace everything; deltas
/// (`?updated_since`, mapped with the cached stages) upsert changed sessions and
/// drop tombstones. Availability is refreshed per masterclass on demand.
class CachedProgramRepository implements ProgramRepository {
  CachedProgramRepository(this._db, this._api, this._masterclass);

  final AppDatabase _db;
  final ProgramApi _api;
  final MasterclassApi _masterclass;

  @override
  Stream<List<Session>> watchSessions() => _db.sessionsDao.watchAll();

  @override
  Stream<Session?> watchSession(String id) => _db.sessionsDao.watchById(id);

  @override
  Stream<Map<String, MasterclassAvailability>> watchAvailability() => _db.sessionsDao.watchAvailability();

  @override
  Stream<List<Person>> watchPeople() => _db.sessionsDao.watchPeople();

  /// Pulls the programme; [force] ignores the stored ETag / cursor (used after a
  /// language change, since titles are stored in one language).
  @override
  Future<void> refresh({bool force = false}) async {
    final state = force ? null : await _db.contentDao.syncStateFor(SyncCollections.program);
    final fetch = await _api.fetchProgram(
      etag: state?.etag,
      updatedSince: state?.updatedSince,
      stages: force ? const [] : await _db.sessionsDao.getStages(),
      speakers: force ? const [] : await _db.sessionsDao.getSpeakers(),
    );
    switch (fetch) {
      case ProgramNotModified():
        return;
      case ProgramFull(:final sessions, :final stages, :final speakers, :final version, :final etag):
        await _db.sessionsDao.replaceAll(sessions);
        await _db.sessionsDao.replaceStages(stages);
        await _db.sessionsDao.replaceSpeakers(speakers);
        await _storeTracks(stages);
        await _db.contentDao.putSyncState(SyncCollections.program, etag: etag, version: version, updatedSince: _cursor(sessions));
        await _seedAvailability(sessions);
      case ProgramDelta(:final changed, :final deletedIds, :final version, :final etag):
        if (changed.isNotEmpty) await _db.sessionsDao.upsertAll(changed);
        if (deletedIds.isNotEmpty) await _db.sessionsDao.deleteByIds(deletedIds);
        final cursor = _cursor(changed) ?? state?.updatedSince;
        await _db.contentDao.putSyncState(SyncCollections.program, etag: etag, version: version, updatedSince: cursor);
        await _seedAvailability(changed);
    }
    await _db.sessionsDao.upsertPeople(await _api.fetchDirectory());
  }

  /// Breakout stages are the programme's tracks; keep the lists document in step.
  Future<void> _storeTracks(List<StageInfo> stages) async {
    final tracks = [for (final s in stages) if (s.kind == 'breakout') LabelledId(id: s.slug, label: s.name)];
    if (tracks.isEmpty) return;
    final doc = await _db.contentDao.getDoc(ContentKeys.lists);
    final lists = doc == null ? const EventLists() : EventLists.fromJson(doc);
    final state = await _db.contentDao.syncStateFor(SyncCollections.lists);
    await _db.contentDao.putDoc(ContentKeys.lists, lists.copyWith(tracks: tracks).toJson(), etag: state?.etag, version: state?.version ?? 0);
  }

  /// Seat counts from the programme itself, until the availability poll refines them.
  Future<void> _seedAvailability(List<Session> sessions) async {
    final existing = await _db.sessionsDao.watchAvailability().first;
    await _db.sessionsDao.upsertAvailability([
      for (final s in sessions)
        if (s.isMasterclass && s.capacity != null)
          existing[s.id]?.copyWith(capacity: s.capacity!) ??
              MasterclassAvailability(sessionId: s.id, capacity: s.capacity!, bookedByOthers: s.baseBooked ?? 0),
    ]);
  }

  static DateTime? _cursor(List<Session> sessions) {
    DateTime? max;
    for (final s in sessions) {
      final u = s.updatedAt;
      if (u != null && (max == null || u.isAfter(max))) max = u;
    }
    return max;
  }

  /// `GET /sessions/:id/availability` for one session; failures leave the cache as is.
  Future<void> refreshAvailability(String sessionId) async {
    try {
      await _db.sessionsDao.upsertAvailability([await _masterclass.fetchAvailability(sessionId)]);
    } catch (e) {
      debugPrint('availability refresh for $sessionId failed: $e');
    }
  }

  /// Refreshes every masterclass in the cache (sync tick).
  Future<void> refreshAllAvailability() async {
    final sessions = await _db.sessionsDao.watchAll().first;
    for (final s in sessions.where((s) => s.isMasterclass)) {
      await refreshAvailability(s.id);
    }
  }
}

@Riverpod(keepAlive: true)
CachedProgramRepository cachedProgramRepository(Ref ref) =>
    CachedProgramRepository(ref.watch(appDatabaseProvider), ref.watch(programApiProvider), ref.watch(masterclassApiProvider));

@Riverpod(keepAlive: true)
ProgramRepository programRepository(Ref ref) => ref.watch(cachedProgramRepositoryProvider);

@Riverpod(keepAlive: true)
Stream<List<Session>> sessions(Ref ref) => ref.watch(programRepositoryProvider).watchSessions();

/// One session from the cached list (no extra query; the list is already streamed).
@riverpod
Session? sessionById(Ref ref, String id) =>
    (ref.watch(sessionsProvider).value ?? const <Session>[]).where((s) => s.id == id).firstOrNull;

@Riverpod(keepAlive: true)
Stream<Map<String, MasterclassAvailability>> availability(Ref ref) =>
    ref.watch(programRepositoryProvider).watchAvailability();

/// Refreshes one masterclass's seat state when its screen opens.
@riverpod
Future<void> availabilityRefresh(Ref ref, String sessionId) =>
    ref.watch(cachedProgramRepositoryProvider).refreshAvailability(sessionId);

@Riverpod(keepAlive: true)
Stream<List<Person>> people(Ref ref) => ref.watch(programRepositoryProvider).watchPeople();

@riverpod
Map<String, Person> peopleById(Ref ref) => {
  for (final p in ref.watch(peopleProvider).value ?? const <Person>[]) p.id: p,
};
