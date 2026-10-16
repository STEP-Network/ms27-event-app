import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_exception.dart';
import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/daos/content_dao.dart';
import '../../../core/models/models.dart';
import '../domain/content_repository.dart';

part 'cached_content_repository.g.dart';

class CachedContentRepository implements ContentRepository {
  CachedContentRepository(this._db, this._api);

  final AppDatabase _db;
  final ContentApi _api;

  @override
  Stream<EventLists> watchLists() => _db.contentDao
      .watchDoc(ContentKeys.lists)
      .map((d) => d == null ? const EventLists() : EventLists.fromJson(d));

  @override
  Stream<List<PromoGroup>> watchPromo() => _db.contentDao.watchDoc(ContentKeys.promo).map(
    (d) => d == null ? const [] : [for (final g in d['groups']! as List) PromoGroup.fromJson(g as Map<String, Object?>)],
  );

  @override
  Stream<KitTemplates?> watchKit() =>
      _db.contentDao.watchDoc(ContentKeys.kit).map((d) => d == null ? null : KitTemplates.fromJson(d));

  @override
  Stream<Map<String, Object?>?> watchDoc(String key) => _db.contentDao.watchDoc(key);

  @override
  Future<void> refreshCollection(String collection, {int version = 0}) async {
    final state = await _db.contentDao.syncStateFor(collection);
    switch (collection) {
      case SyncCollections.lists:
        final current = await _db.contentDao.getDoc(ContentKeys.lists);
        final doc = await _api.fetchLists(etag: state?.etag, base: current == null ? const EventLists() : EventLists.fromJson(current));
        if (!doc.modified) break;
        await _db.contentDao.putDoc(ContentKeys.lists, doc.value!.toJson(), etag: doc.etag, version: doc.version);
        await _db.contentDao.putSyncState(collection, etag: doc.etag, version: version);
      case SyncCollections.shareTemplates:
        final current = await _db.contentDao.getDoc(ContentKeys.kit);
        final doc = await _api.fetchShareTemplates(etag: state?.etag, base: current == null ? null : KitTemplates.fromJson(current));
        if (!doc.modified) break;
        await _db.contentDao.putDoc(ContentKeys.kit, doc.value!.toJson(), etag: doc.etag, version: doc.version);
        await _db.contentDao.putSyncState(collection, etag: doc.etag, version: version);
      default:
        if (!ContentKeys.serverDocs.contains(collection)) return;
        final DocFetch<Map<String, Object?>> doc;
        try {
          doc = await _api.fetchDoc(collection, etag: state?.etag);
        } on ApiException catch (e) {
          // No published version yet: keep whatever is cached (or the seed) and
          // remember the manifest version so the tick does not retry forever.
          if (e.statusCode != 404) rethrow;
          await _db.contentDao.putSyncState(collection, etag: state?.etag, version: version);
          return;
        }
        if (!doc.modified) break;
        await _db.contentDao.putDoc(collection, doc.value!, etag: doc.etag, version: doc.version);
        await _db.contentDao.putSyncState(collection, etag: doc.etag, version: version);
    }
    if (state == null || state.version != version) {
      await _db.contentDao.putSyncState(collection, etag: state?.etag, version: version);
    }
  }

  @override
  Future<void> refresh() async {
    final manifest = await _api.fetchManifest();
    for (final c in SyncCollections.all.where((c) => c != SyncCollections.program)) {
      await refreshCollection(c, version: manifest.versions[c] ?? 0);
    }
    final promo = await _api.fetchPromo();
    if (promo.isNotEmpty) {
      await _db.contentDao.putDoc(ContentKeys.promo, {'groups': [for (final g in promo) g.toJson()]});
    }
  }
}

@Riverpod(keepAlive: true)
ContentRepository contentRepository(Ref ref) =>
    CachedContentRepository(ref.watch(appDatabaseProvider), ref.watch(contentApiProvider));

@Riverpod(keepAlive: true)
Stream<EventLists> eventLists(Ref ref) => ref.watch(contentRepositoryProvider).watchLists();

@Riverpod(keepAlive: true)
Stream<List<PromoGroup>> promoGroups(Ref ref) => ref.watch(contentRepositoryProvider).watchPromo();

@Riverpod(keepAlive: true)
Stream<KitTemplates?> kitTemplates(Ref ref) => ref.watch(contentRepositoryProvider).watchKit();

/// `content/feature_flags` (plan cut order): missing keys read as off, except
/// the never-cut core (`strip`) which defaults on.
@Riverpod(keepAlive: true)
Stream<Map<String, Object?>?> featureFlagsDoc(Ref ref) => ref.watch(contentRepositoryProvider).watchDoc(ContentKeys.featureFlags);

@riverpod
bool featureFlag(Ref ref, String key) {
  final doc = ref.watch(featureFlagsDocProvider).value;
  final v = doc?[key];
  return v is bool ? v : key == 'strip';
}

/// `content/event_config` (reminder lead, meeting hours…).
@Riverpod(keepAlive: true)
Stream<Map<String, Object?>?> eventConfigDoc(Ref ref) => ref.watch(contentRepositoryProvider).watchDoc(ContentKeys.eventConfig);
