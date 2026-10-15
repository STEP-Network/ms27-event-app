import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../domain/profile_repository.dart';

part 'cached_profile_repository.g.dart';

const _kvKey = 'profile';

/// Profile and preferences in the `kv` table, synced to `PATCH /me` via the outbox.
class CachedProfileRepository implements ProfileRepository {
  CachedProfileRepository(this._db, this._outbox);

  final AppDatabase _db;
  final OutboxWorker _outbox;

  static Profile _decode(String? raw) =>
      raw == null ? const Profile() : Profile.fromJson(jsonDecode(raw) as Map<String, Object?>);

  @override
  Stream<Profile> watch() => _db.kvWatch(_kvKey).map(_decode);

  @override
  Future<Profile> current() async => _decode(await _db.kvGet(_kvKey));

  @override
  Future<void> save(Profile profile) async {
    await _db.kvSet(_kvKey, jsonEncode(profile.toJson()));
    await _outbox.enqueue(method: 'PATCH', path: '/me', body: profile.toJson(), tag: 'profile:save');
  }

  @override
  Future<void> update(Profile Function(Profile) change) async => save(change(await current()));
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) =>
    CachedProfileRepository(ref.watch(appDatabaseProvider), ref.watch(outboxWorkerProvider));

@Riverpod(keepAlive: true)
Stream<Profile> profile(Ref ref) => ref.watch(profileRepositoryProvider).watch();

@riverpod
Set<String> myInterests(Ref ref) => (ref.watch(profileProvider).value ?? const Profile()).interests.toSet();
