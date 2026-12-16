import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_exception.dart';
import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/daos/content_dao.dart';
import '../../../core/models/models.dart';
import '../domain/content_repository.dart';
import '../domain/feature_flags.dart';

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
  Stream<List<PartnerSlide>> watchPartnerSlides() => _db.contentDao.watchDoc(ContentKeys.partnerSlots).map(PartnerSlide.listFromApi);

  @override
  Stream<PartnerCatalog> watchPartners() => _db.contentDao.watchDoc(ContentKeys.partners).map(PartnerCatalog.fromApi);

  @override
  Stream<KitTemplates?> watchKit() =>
      _db.contentDao.watchDoc(ContentKeys.kit).map((d) => d == null ? null : KitTemplates.fromJson(d));

  @override
  Stream<Map<String, Object?>?> watchDoc(String key) => _db.contentDao.watchDoc(key);

  /// Pulls one collection and records **the version the response carried**,
  /// never the manifest's.
  ///
  /// The manifest and each document are cached independently at the CDN
  /// (`public, s-maxage=20, stale-while-revalidate=60`), so a tick inside that
  /// skew window can read a manifest at version N+1 while the document
  /// endpoint still serves N. Recording N+1 then latched a version the device
  /// never received: `planSync` stopped selecting the collection and the body
  /// the device held stayed stale until the *next* publish — silently, with no
  /// error and no symptom. So the version written is `doc.version`, and a
  /// not-modified response writes nothing at all: the next tick asks again and
  /// converges as soon as the CDN catches up.
  @override
  Future<void> refreshCollection(String collection, {int manifestVersion = 0}) async {
    final state = await _db.contentDao.syncStateFor(collection);
    switch (collection) {
      case SyncCollections.lists:
        final current = await _db.contentDao.getDoc(ContentKeys.lists);
        final doc = await _api.fetchLists(etag: state?.etag, base: current == null ? const EventLists() : EventLists.fromJson(current));
        if (!doc.modified) return;
        await _db.contentDao.putDoc(ContentKeys.lists, doc.value!.toJson(), etag: doc.etag, version: doc.version);
        await _db.contentDao.putSyncState(collection, etag: doc.etag, version: _carried(doc.version, manifestVersion));
      case SyncCollections.shareTemplates:
        await _refreshShareTemplates(etag: state?.etag, manifestVersion: manifestVersion);
      default:
        if (!ContentKeys.serverDocs.contains(collection)) return;
        final DocFetch<Map<String, Object?>> doc;
        try {
          doc = await _api.fetchDoc(collection, etag: state?.etag);
        } on ApiException catch (e) {
          // No published version yet: keep whatever is cached (or the seed) and
          // remember the manifest version so the tick does not retry forever.
          // There is no body to converge on here, and publishing the document
          // bumps the version again, so this cannot latch a version we missed.
          if (e.statusCode != 404) rethrow;
          await _db.contentDao.putSyncState(collection, etag: state?.etag, version: manifestVersion);
          return;
        }
        if (!doc.modified) return;
        await _db.contentDao.putDoc(collection, doc.value!, etag: doc.etag, version: doc.version);
        await _db.contentDao.putSyncState(collection, etag: doc.etag, version: _carried(doc.version, manifestVersion));
        // The share kit's frame (date, venue, placeholder defaults) is served
        // on `/share-templates` beside the copy, but publishing the settings
        // document bumps only THIS key: `share_templates` keeps its version
        // and therefore its ETag, so the frame has to be asked for again
        // without one or the edit would never reach the image.
        if (collection == ContentKeys.shareKitSettings) await _refreshShareTemplates();
    }
  }

  /// `/share-templates` → the cached `kit` document. Without [etag] the fetch
  /// is unconditional; a null [manifestVersion] leaves `sync_state` alone
  /// because the pull was triggered by another collection's version.
  Future<void> _refreshShareTemplates({String? etag, int? manifestVersion}) async {
    final current = await _db.contentDao.getDoc(ContentKeys.kit);
    final doc = await _api.fetchShareTemplates(etag: etag, base: current == null ? null : KitTemplates.fromJson(current));
    if (!doc.modified) return;
    await _db.contentDao.putDoc(ContentKeys.kit, doc.value!.toJson(), etag: doc.etag, version: doc.version);
    if (manifestVersion == null) return;
    await _db.contentDao.putSyncState(SyncCollections.shareTemplates, etag: doc.etag, version: _carried(doc.version, manifestVersion));
  }

  /// The version to record: the one the body carried. [manifestVersion] only
  /// stands in for a server that omits `version` from the body (0), where
  /// there is no other number to converge on.
  static int _carried(int bodyVersion, int manifestVersion) => bodyVersion > 0 ? bodyVersion : manifestVersion;

  @override
  Future<void> refresh() async {
    final manifest = await _api.fetchManifest();
    for (final c in SyncCollections.all.where((c) => c != SyncCollections.program)) {
      await refreshCollection(c, manifestVersion: manifest.versions[c] ?? 0);
    }
    await refreshPartners();
  }

  @override
  Future<void> refreshPartners() async {
    final partners = await _api.fetchPartnersDoc();
    if (partners != null) await _db.contentDao.putDoc(ContentKeys.partners, partners);
    final slots = await _api.fetchPartnerSlotsDoc();
    if (slots != null) await _db.contentDao.putDoc(ContentKeys.partnerSlots, slots);
  }
}

@Riverpod(keepAlive: true)
ContentRepository contentRepository(Ref ref) =>
    CachedContentRepository(ref.watch(appDatabaseProvider), ref.watch(contentApiProvider));

@Riverpod(keepAlive: true)
Stream<EventLists> eventLists(Ref ref) => ref.watch(contentRepositoryProvider).watchLists();

@Riverpod(keepAlive: true)
Stream<List<PartnerSlide>> partnerSlides(Ref ref) => ref.watch(contentRepositoryProvider).watchPartnerSlides();

@Riverpod(keepAlive: true)
Stream<PartnerCatalog> partnerCatalog(Ref ref) => ref.watch(contentRepositoryProvider).watchPartners();

/// `content/venue_map` parsed; empty until synced or seeded.
@Riverpod(keepAlive: true)
Stream<VenueMap> venueMap(Ref ref) => ref.watch(contentRepositoryProvider).watchDoc(ContentKeys.venueMap).map(VenueMap.fromJson);

/// `content/practical_info` parsed; empty until synced or seeded.
@Riverpod(keepAlive: true)
Stream<PracticalInfo> practicalInfo(Ref ref) => ref.watch(contentRepositoryProvider).watchDoc(ContentKeys.practicalInfo).map(PracticalInfo.fromJson);

@Riverpod(keepAlive: true)
Stream<KitTemplates?> kitTemplates(Ref ref) => ref.watch(contentRepositoryProvider).watchKit();

/// `content/feature_flags` (plan cut order): missing keys fall back to
/// [featureFlagDefaults].
@Riverpod(keepAlive: true)
Stream<Map<String, Object?>?> featureFlagsDoc(Ref ref) => ref.watch(contentRepositoryProvider).watchDoc(ContentKeys.featureFlags);

/// `keepAlive`, because the router's redirect reads it on every navigation
/// and the router itself is kept alive (2026-12-16). An autoDispose provider
/// read from a keepAlive one is what `only_use_keep_alive_inside_keep_alive`
/// warns about, and the warning is right: a flag that decides whether a route
/// exists should not be rebuilt from scratch on each read. It is a map lookup
/// over a document that is already cached.
@Riverpod(keepAlive: true)
bool featureFlag(Ref ref, String key) => featureFlagValue(ref.watch(featureFlagsDocProvider).value, key);

/// `content/event_config` (reminder lead, meeting hours…).
@Riverpod(keepAlive: true)
Stream<Map<String, Object?>?> eventConfigDoc(Ref ref) => ref.watch(contentRepositoryProvider).watchDoc(ContentKeys.eventConfig);
