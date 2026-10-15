import 'package:riverpod_annotation/riverpod_annotation.dart';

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
  Future<void> refresh() async {
    final manifest = await _api.fetchManifest();
    final lists = await _api.fetchLists();
    await _db.contentDao.putDoc(ContentKeys.lists, lists.toJson(), version: manifest.versions['lists'] ?? 0);
    final promo = await _api.fetchPromo();
    await _db.contentDao.putDoc(
      ContentKeys.promo,
      {'groups': [for (final g in promo) g.toJson()]},
      version: manifest.versions['promo'] ?? 0,
    );
    final kit = await _api.fetchKit();
    await _db.contentDao.putDoc(ContentKeys.kit, kit.toJson(), version: manifest.versions['kit'] ?? 0);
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
