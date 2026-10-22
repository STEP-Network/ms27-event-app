import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/db/daos/content_dao.dart';
import 'package:ms27_app/core/mock/mock_apis.dart';
import 'package:ms27_app/core/sync/sync_plan.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';

import 'mock_server_test.dart' show testServer;

/// Manifest-driven content sync against the mock: documents the server has not
/// published (404) are skipped but recorded, so the next tick pulls nothing.
void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('refresh stores lists, kit and every published document', () async {
    final server = testServer();
    final api = MockContentApi(server);
    final repo = CachedContentRepository(db, api);
    await repo.refresh();

    expect((await db.contentDao.getDoc(ContentKeys.lists))?['interests'], isNotEmpty);
    expect((await db.contentDao.getDoc(ContentKeys.kit))?['en'], isNotNull);
    expect((await db.contentDao.getDoc(ContentKeys.featureFlags))?['kit'], isTrue);
    expect((await db.contentDao.getDoc(ContentKeys.practicalInfo))?['sections'], hasLength(2));
    expect((await db.contentDao.getDoc(ContentKeys.appTexts))?['onboarding'], isNotNull);
    expect((await repo.watchPartners().first).tiers.map((t) => t.id), ['presenting', 'main', 'collab']);
    expect((await repo.watchPartnerSlides().first).length, 4);

    final manifest = await api.fetchManifest();
    final local = await db.contentDao.syncVersions();
    expect(planSync(manifest.versions, local, tracked: SyncCollections.all), ['program'], reason: 'everything but the programme is recorded as synced');
    expect(await repo.watchDoc(ContentKeys.eventConfig).first, containsPair('reminderLeadMin', 10));
  });

  test('a document the server has not published is tolerated and not retried', () async {
    final server = testServer();
    await server.ensureLoaded();
    server.docs.remove(ContentKeys.appTexts);
    final api = MockContentApi(server);
    final repo = CachedContentRepository(db, api);
    await repo.refresh();

    expect(await db.contentDao.getDoc(ContentKeys.appTexts), isNull, reason: '404 leaves the cache alone');
    final manifest = await api.fetchManifest();
    final local = await db.contentDao.syncVersions();
    expect(
      planSync(manifest.versions, local, tracked: SyncCollections.all),
      ['program'],
      reason: 'the version is recorded anyway, so the next tick does not retry',
    );
  });
}
