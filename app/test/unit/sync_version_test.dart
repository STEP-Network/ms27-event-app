import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/api_providers.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/db/daos/content_dao.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/sync/sync_engine.dart';
import 'package:ms27_app/core/sync/sync_plan.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/auth/domain/auth_repository.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../support/pump_app.dart';

/// A device must never silently stop updating.
///
/// `/content/manifest` and every collection endpoint are cached independently
/// at the CDN (`public, s-maxage=20, stale-while-revalidate=60`), so a tick can
/// read a manifest that already says version N+1 while the collection endpoint
/// still serves N. The engine used to record the *manifest's* number, which
/// latched a version the device never received: `planSync` stopped selecting
/// that collection and the stale body stayed until the next publish.
///
/// These fakes reproduce exactly that skew: `manifestVersions` can run ahead of
/// `bodyVersions`, and each endpoint ETags what it actually serves.
class _SkewedContentApi implements ContentApi {
  final Map<String, int> manifestVersions = {for (final c in SyncCollections.all) c: 1};
  final Map<String, int> bodyVersions = {for (final c in SyncCollections.all) c: 1};
  final List<String> fetched = [];

  int _body(String key) => bodyVersions[key] ?? 1;
  String _etag(String key) => '$key:${_body(key)}';

  @override
  Future<ContentManifest> fetchManifest() async => ContentManifest(versions: {...manifestVersions}, serverTime: DateTime.utc(2027));

  @override
  Future<DocFetch<EventLists>> fetchLists({String? etag, EventLists base = const EventLists()}) async {
    fetched.add(SyncCollections.lists);
    if (etag == _etag(SyncCollections.lists)) return const DocFetch.notModified();
    return DocFetch.value(base, etag: _etag(SyncCollections.lists), version: _body(SyncCollections.lists));
  }

  @override
  Future<DocFetch<KitTemplates>> fetchShareTemplates({String? etag, KitTemplates? base}) async {
    fetched.add(SyncCollections.shareTemplates);
    const key = SyncCollections.shareTemplates;
    if (etag == _etag(key)) return const DocFetch.notModified();
    final copy = KitLanguage(date: 'v${_body(key)}', venue: 'The Hangar', variants: const [], posts: const []);
    return DocFetch.value(KitTemplates(en: copy, da: copy), etag: _etag(key), version: _body(key));
  }

  @override
  Future<DocFetch<Map<String, Object?>>> fetchDoc(String key, {String? etag}) async {
    fetched.add(key);
    if (etag == _etag(key)) return const DocFetch.notModified();
    return DocFetch.value({'servedVersion': _body(key)}, etag: _etag(key), version: _body(key));
  }

  @override
  Future<Map<String, Object?>?> fetchPartnersDoc() async => null;

  @override
  Future<Map<String, Object?>?> fetchPartnerSlotsDoc() async => null;
}

class _SkewedProgramApi implements ProgramApi {
  int bodyVersion = 1;

  @override
  Future<ProgramFetch> fetchProgram({String? etag, DateTime? updatedSince, List<StageInfo> stages = const [], List<SpeakerInfo> speakers = const []}) async {
    if (etag == 'program:$bodyVersion') return const ProgramNotModified();
    return ProgramFull(
      version: bodyVersion,
      etag: 'program:$bodyVersion',
      sessions: [makeSession('m$bodyVersion', '09:40', '10:10', title: 'Programme v$bodyVersion')],
      stages: const [],
      speakers: const [],
    );
  }
}

class _Auth extends Mock implements AuthRepository {}

/// Never called (nothing is bound), but overriding it keeps the real Dio client
/// — and with it `package_info_plus` — out of a unit test.
class _NoMasterclassApi implements MasterclassApi {
  @override
  Future<MasterclassAvailability> fetchAvailability(String sessionId) => throw UnimplementedError();
  @override
  Future<BookOutcome> book(String sessionId) => throw UnimplementedError();
  @override
  Future<void> cancel(String sessionId) => throw UnimplementedError();
}

void main() {
  late AppDatabase db;
  late _SkewedContentApi content;
  late _SkewedProgramApi program;
  late ProviderContainer container;
  late SyncEngine engine;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    // The outbox worker's transport reaches `dioProvider`, which asks
    // package_info_plus for the version header. Nothing here makes a request.
    PackageInfo.setMockInitialValues(appName: 'ms27', packageName: 'dk.stepnetwork.ms27App', version: '1.0.0', buildNumber: '1', buildSignature: '');
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    content = _SkewedContentApi();
    program = _SkewedProgramApi();
    final auth = _Auth();
    when(auth.currentSession).thenAnswer((_) async => null);
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        contentApiProvider.overrideWithValue(content),
        programApiProvider.overrideWithValue(program),
        masterclassApiProvider.overrideWithValue(_NoMasterclassApi()),
        authRepositoryProvider.overrideWithValue(auth),
        syncEngineProvider.overrideWith(SyncEngine.new),
      ],
    );
    engine = container.read(syncEngineProvider);
    addTearDown(container.dispose);
  });
  tearDown(() => db.close());

  /// What the next tick would pull, i.e. what `_syncShared` computes.
  Future<List<String>> pending() async => planSync(content.manifestVersions, await db.contentDao.syncVersions(), tracked: SyncCollections.all);

  test('a document whose manifest ran ahead of the body is refetched on the next tick and converges', () async {
    await engine.tick();
    expect(await pending(), isEmpty, reason: 'the first tick pulls everything');
    expect((await db.contentDao.getDoc(ContentKeys.practicalInfo))?['servedVersion'], 1);

    // The publish is visible in the manifest; the document endpoint still
    // serves the old body from the edge, so the conditional GET comes back 304.
    content.manifestVersions[ContentKeys.practicalInfo] = 2;
    content.fetched.clear();
    await engine.tick();

    expect(content.fetched, contains(ContentKeys.practicalInfo));
    expect((await db.contentDao.syncStateFor(ContentKeys.practicalInfo))?.version, 1, reason: 'a not-modified response must never move the stored version');
    expect(await pending(), [ContentKeys.practicalInfo], reason: 'so the following tick asks again');

    // The edge catches up.
    content.bodyVersions[ContentKeys.practicalInfo] = 2;
    await engine.tick();

    expect((await db.contentDao.getDoc(ContentKeys.practicalInfo))?['servedVersion'], 2);
    expect((await db.contentDao.syncStateFor(ContentKeys.practicalInfo))?.version, 2);
    expect(await pending(), isEmpty);
  });

  test('a body older than the manifest records its own version, not the manifest’s', () async {
    content.manifestVersions[ContentKeys.appTexts] = 5;
    content.bodyVersions[ContentKeys.appTexts] = 3;
    await engine.tick();

    expect((await db.contentDao.syncStateFor(ContentKeys.appTexts))?.version, 3);
    expect(await pending(), [ContentKeys.appTexts]);

    content.bodyVersions[ContentKeys.appTexts] = 5;
    await engine.tick();
    expect(await pending(), isEmpty);
    expect((await db.contentDao.getDoc(ContentKeys.appTexts))?['servedVersion'], 5);
  });

  test('the share kit behaves the same way', () async {
    content.manifestVersions[SyncCollections.shareTemplates] = 4;
    content.bodyVersions[SyncCollections.shareTemplates] = 2;
    await engine.tick();

    expect((await db.contentDao.syncStateFor(SyncCollections.shareTemplates))?.version, 2);
    expect(await pending(), [SyncCollections.shareTemplates]);

    content.bodyVersions[SyncCollections.shareTemplates] = 4;
    await engine.tick();
    expect(await pending(), isEmpty);
    expect(KitTemplates.fromJson((await db.contentDao.getDoc(ContentKeys.kit))!).en.date, 'v4');
  });

  test('the programme keeps the version its response carried, and a 304 keeps the old one', () async {
    await engine.tick();
    expect(await pending(), isEmpty);
    expect((await db.sessionsDao.watchAll().first).single.title, 'Programme v1');

    content.manifestVersions[SyncCollections.program] = 2;
    await engine.tick();

    expect((await db.contentDao.syncStateFor(SyncCollections.program))?.version, 1, reason: 'ProgramNotModified must leave sync_state alone');
    expect(await pending(), [SyncCollections.program]);

    program.bodyVersion = 2;
    await engine.tick();

    expect((await db.sessionsDao.watchAll().first).single.title, 'Programme v2');
    expect((await db.contentDao.syncStateFor(SyncCollections.program))?.version, 2);
    expect(await pending(), isEmpty);
  });
}
