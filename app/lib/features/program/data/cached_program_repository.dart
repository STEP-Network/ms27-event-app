import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../domain/program_repository.dart';

part 'cached_program_repository.g.dart';

class CachedProgramRepository implements ProgramRepository {
  CachedProgramRepository(this._db, this._api);

  final AppDatabase _db;
  final ProgramApi _api;

  @override
  Stream<List<Session>> watchSessions() => _db.sessionsDao.watchAll();

  @override
  Stream<Session?> watchSession(String id) => _db.sessionsDao.watchById(id);

  @override
  Stream<Map<String, MasterclassAvailability>> watchAvailability() => _db.sessionsDao.watchAvailability();

  @override
  Stream<List<Person>> watchPeople() => _db.sessionsDao.watchPeople();

  @override
  Future<void> refresh() async {
    final sessions = await _api.fetchSessions();
    await _db.sessionsDao.replaceAll(sessions);
    await _db.sessionsDao.upsertAvailability(await _api.fetchAvailability());
    await _db.sessionsDao.upsertPeople(await _api.fetchDirectory());
  }
}

@Riverpod(keepAlive: true)
ProgramRepository programRepository(Ref ref) =>
    CachedProgramRepository(ref.watch(appDatabaseProvider), ref.watch(programApiProvider));

@Riverpod(keepAlive: true)
Stream<List<Session>> sessions(Ref ref) => ref.watch(programRepositoryProvider).watchSessions();

/// One session from the cached list (no extra query; the list is already streamed).
@riverpod
Session? sessionById(Ref ref, String id) =>
    (ref.watch(sessionsProvider).value ?? const <Session>[]).where((s) => s.id == id).firstOrNull;

@Riverpod(keepAlive: true)
Stream<Map<String, MasterclassAvailability>> availability(Ref ref) =>
    ref.watch(programRepositoryProvider).watchAvailability();

@Riverpod(keepAlive: true)
Stream<List<Person>> people(Ref ref) => ref.watch(programRepositoryProvider).watchPeople();

@riverpod
Map<String, Person> peopleById(Ref ref) => {
  for (final p in ref.watch(peopleProvider).value ?? const <Person>[]) p.id: p,
};
