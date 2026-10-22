import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_exception.dart';
import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/logic/recommendations.dart';
import '../../../core/models/models.dart';
import '../../agenda/data/cached_agenda_repository.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../contacts/data/cached_contact_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../domain/directory_repository.dart';
import 'cached_meeting_repository.dart';

part 'cached_directory_repository.g.dart';

class CachedDirectoryRepository implements DirectoryRepository {
  CachedDirectoryRepository(this._db, this._api, {this.maxPages = 5});

  final AppDatabase _db;
  final DirectoryApi _api;
  final int maxPages;

  @override
  Stream<List<Person>> watchPeople() => _db.socialDao.watchPeople();

  @override
  Stream<List<Recommendation>> watchRecommendations() => _db.socialDao.watchRecommendations();

  @override
  Future<void> refresh() async {
    final all = <Person>[];
    String? cursor;
    for (var i = 0; i < maxPages; i++) {
      final page = await _api.fetchDirectory(cursor: cursor);
      all.addAll(page.people);
      cursor = page.nextCursor;
      if (cursor == null) break;
    }
    await _db.socialDao.replaceDirectory(await _withoutMe(all));
  }

  @override
  Future<void> search({String query = '', String group = 'all'}) async {
    try {
      final page = await _api.fetchDirectory(q: query.trim().isEmpty ? null : query, group: group == 'all' ? null : group);
      await _db.socialDao.upsertPeople(await _withoutMe(page.people));
    } catch (e) {
      debugPrint('directory search failed, using cache: $e');
    }
  }

  /// The signed-in attendee never appears in her own list (the first drive
  /// against the real API returned the caller's card; the server now leaves it
  /// out too, this keeps older servers honest).
  Future<List<Person>> _withoutMe(List<Person> people) async {
    final raw = await _db.kvGet(sessionKvKey);
    final me = raw == null ? null : (jsonDecode(raw) as Map)['accountId'] as String?;
    return me == null ? people : [for (final p in people) if (p.id != me) p];
  }

  @override
  Future<PersonDetail?> fetchPerson(String id) async {
    try {
      final detail = await _api.fetchPerson(id);
      await _db.socialDao.upsertPeople([detail.person]);
      return detail;
    } on ApiException catch (e) {
      if (e.statusCode == 404) return null;
      rethrow;
    }
  }

  @override
  Future<void> refreshRecommendations() async {
    final recs = await _api.fetchRecommendations();
    await _db.socialDao.upsertPeople([for (final r in recs) if (r.person != null) r.person!]);
    await _db.socialDao.replaceRecommendations(recs);
  }
}

@Riverpod(keepAlive: true)
DirectoryRepository directoryRepository(Ref ref) => CachedDirectoryRepository(ref.watch(appDatabaseProvider), ref.watch(directoryApiProvider));

@Riverpod(keepAlive: true)
Stream<List<Person>> people(Ref ref) => ref.watch(directoryRepositoryProvider).watchPeople();

@riverpod
Map<String, Person> peopleById(Ref ref) => {
  for (final p in ref.watch(peopleProvider).value ?? const <Person>[]) p.id: p,
};

@Riverpod(keepAlive: true)
Stream<List<Recommendation>> serverRecommendations(Ref ref) => ref.watch(directoryRepositoryProvider).watchRecommendations();

/// "Suggested for you": the server's list stays authoritative whenever it has
/// one; offline the same scorer runs locally (shared interests, shared My-day
/// sessions, complementary work type — max 3, never speakers, hidden profiles,
/// contacts already met or anyone with an open meeting).
@riverpod
List<Recommendation> recommendations(Ref ref) {
  final people = ref.watch(peopleByIdProvider);
  final meetings = ref.watch(meetingsProvider).value ?? const <Meeting>[];
  final contacts = ref.watch(contactsProvider).value ?? const <Contact>[];
  final exclude = {for (final m in meetings) if (m.status.isOpen) m.personId, for (final c in contacts) c.personId};
  final server = ref.watch(serverRecommendationsProvider).value ?? const <Recommendation>[];
  final fromServer = [for (final r in server) if (people[r.personId] != null && !exclude.contains(r.personId)) r.copyWith(person: people[r.personId])];
  if (fromServer.isNotEmpty) return fromServer.take(3).toList();
  final me = ref.watch(profileProvider).value ?? const Profile();
  return rankPeople(
    people: people.values.toList(),
    myInterests: me.interests.toSet(),
    mySessionIds: ref.watch(mineSessionIdsProvider),
    myWorkType: me.workType,
    myId: ref.watch(authSessionProvider).value?.accountId ?? '',
    excludeIds: exclude,
  );
}
