import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/env.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/data/api_providers.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/db/daos/content_dao.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/sync/seed_loader.dart';
import 'package:ms27_app/core/sync/sync_engine.dart';
import 'package:ms27_app/core/sync/sync_status.dart';

import 'mock_server_test.dart' show DiskBundle;

/// Audit item 5 (2026-10-22): the bundled fixtures are invented demo content —
/// "Welcome to Media Summit '27", "Hosts and afsendere", Mette Holm, Jonas
/// Sørensen, made-up partners — and nothing marks them once they are in Drift.
/// A failed first sync used to write them whatever the backend was, so a real
/// attendee on a real build could end up reading demo data. They are now
/// confined to mock builds.
class _DeadContentApi implements ContentApi {
  int manifestCalls = 0;

  @override
  Future<ContentManifest> fetchManifest() async {
    manifestCalls++;
    throw const ApiException.network('connection refused');
  }

  @override
  Future<DocFetch<EventLists>> fetchLists({String? etag, EventLists base = const EventLists()}) => throw UnimplementedError();
  @override
  Future<DocFetch<KitTemplates>> fetchShareTemplates({String? etag, KitTemplates? base}) => throw UnimplementedError();
  @override
  Future<DocFetch<Map<String, Object?>>> fetchDoc(String key, {String? etag}) => throw UnimplementedError();
  @override
  Future<Map<String, Object?>?> fetchPartnersDoc() => throw UnimplementedError();
  @override
  Future<Map<String, Object?>?> fetchPartnerSlotsDoc() => throw UnimplementedError();
}

void main() {
  late AppDatabase db;
  late _DeadContentApi api;

  ProviderContainer containerFor({required bool allowBundledFixtures}) => ProviderContainer(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
      contentApiProvider.overrideWithValue(api),
      syncEngineProvider.overrideWith((ref) => SyncEngine(ref, allowBundledFixtures: allowBundledFixtures, seedBundle: DiskBundle())),
    ],
  );

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    api = _DeadContentApi();
  });
  tearDown(() => db.close());

  test('an http build never runs the seed loader: the cache stays empty and the app goes offline', () async {
    final container = containerFor(allowBundledFixtures: false);
    addTearDown(container.dispose);

    await container.read(syncEngineProvider).seedIfNeeded();

    expect(api.manifestCalls, 1, reason: 'the API is still tried first');
    expect(await db.sessionsDao.watchAll().first, isEmpty);
    expect(await db.socialDao.watchPeople().first, isEmpty);
    expect(await db.contentDao.getDoc(ContentKeys.lists), isNull);
    expect(await db.contentDao.getDoc(ContentKeys.partners), isNull);
    expect(await db.contentDao.getDoc(ContentKeys.practicalInfo), isNull);
    expect(container.read(syncStatusProvider).offline, isTrue, reason: 'the offline affordance shows instead');
  });

  test('a mock build still seeds, so the first launch is never blank', () async {
    final container = containerFor(allowBundledFixtures: true);
    addTearDown(container.dispose);

    await container.read(syncEngineProvider).seedIfNeeded();

    expect(await db.sessionsDao.watchAll().first, isNotEmpty);
    expect(await db.contentDao.getDoc(ContentKeys.lists), isNotNull);
  });

  test('SeedLoader itself refuses when it is not allowed', () async {
    await SeedLoader(db, allowed: false, bundle: DiskBundle()).load();
    expect(await db.sessionsDao.watchAll().first, isEmpty);
    expect(await db.socialDao.watchPeople().first, isEmpty);
  });

  test('the default comes from the backend define, so only BACKEND=mock may seed', () {
    final container = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(db), contentApiProvider.overrideWithValue(api)]);
    addTearDown(container.dispose);
    expect(container.read(syncEngineProvider).allowBundledFixtures, Env.isMock);
    expect(Env.isMock, Env.backend == 'mock');
  });
}
