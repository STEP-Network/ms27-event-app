import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/clock/event_config.dart';
import 'package:ms27_app/core/data/api_providers.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/db/daos/content_dao.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/sync/sync_engine.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/auth/domain/auth_repository.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// How often the app asks whether anything changed is organiser-editable
/// (`event_config.pollIntervalSec.sync`): tighter on the event day, relaxed
/// afterwards, with no release. These tests pin that the engine follows the
/// published value, clamps what it cannot sensibly use, and that an interval a
/// caller asked for explicitly is never overridden.
class _ConfigApi implements ContentApi {
  _ConfigApi();

  /// What `/content/event_config` serves. Null means the key is absent.
  Object? pollIntervalSec;
  int version = 1;

  @override
  Future<ContentManifest> fetchManifest() async =>
      ContentManifest(versions: {for (final c in SyncCollections.all) c: version}, serverTime: DateTime.utc(2027));

  @override
  Future<DocFetch<EventLists>> fetchLists({String? etag, EventLists base = const EventLists()}) async =>
      DocFetch.value(base, etag: 'lists:$version', version: version);

  @override
  Future<DocFetch<KitTemplates>> fetchShareTemplates({String? etag, KitTemplates? base}) async {
    const copy = KitLanguage(date: '', venue: '', variants: [], posts: []);
    return DocFetch.value(const KitTemplates(en: copy, da: copy), etag: 'kit:$version', version: version);
  }

  @override
  Future<DocFetch<Map<String, Object?>>> fetchDoc(String key, {String? etag}) async {
    final body = <String, Object?>{
      'eventDate': '2027-01-28',
      if (key == ContentKeys.eventConfig && pollIntervalSec != null) 'pollIntervalSec': pollIntervalSec,
    };
    return DocFetch.value(body, etag: '$key:$version', version: version);
  }

  @override
  Future<Map<String, Object?>?> fetchPartnersDoc() async => null;

  @override
  Future<Map<String, Object?>?> fetchPartnerSlotsDoc() async => null;
}

class _NoProgramApi implements ProgramApi {
  @override
  Future<ProgramFetch> fetchProgram({String? etag, DateTime? updatedSince, List<StageInfo> stages = const [], List<SpeakerInfo> speakers = const []}) async =>
      const ProgramFull(version: 1, etag: 'program:1', sessions: [], stages: [], speakers: []);
}

class _Auth extends Mock implements AuthRepository {}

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
  late _ConfigApi content;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    PackageInfo.setMockInitialValues(appName: 'ms27', packageName: 'dk.stepnetwork.ms27App', version: '1.0.0', buildNumber: '1', buildSignature: '');
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    content = _ConfigApi();
  });
  tearDown(() => db.close());

  /// A container whose sync engine is built like the real one, optionally with
  /// a period the caller pinned.
  SyncEngine engineWith({Duration? interval}) {
    final auth = _Auth();
    when(auth.currentSession).thenAnswer((_) async => null);
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        contentApiProvider.overrideWithValue(content),
        programApiProvider.overrideWithValue(_NoProgramApi()),
        masterclassApiProvider.overrideWithValue(_NoMasterclassApi()),
        authRepositoryProvider.overrideWithValue(auth),
        syncEngineProvider.overrideWith((ref) => SyncEngine(ref, interval: interval)),
      ],
    );
    addTearDown(container.dispose);
    return container.read(syncEngineProvider);
  }

  test('the parser keeps the shipped default when the key is missing or unusable', () {
    expect(EventConfig.fromJson(null).syncInterval, EventConfig.defaultSyncInterval);
    expect(EventConfig.fromJson(const {}).syncInterval, EventConfig.defaultSyncInterval);
    expect(EventConfig.fromJson(const {'pollIntervalSec': 'often'}).syncInterval, EventConfig.defaultSyncInterval);
    expect(EventConfig.fromJson(const {'pollIntervalSec': {'qa': 5}}).syncInterval, EventConfig.defaultSyncInterval);
    expect(EventConfig.fromJson(const {'pollIntervalSec': {'sync': 'fast'}}).syncInterval, EventConfig.defaultSyncInterval);
    expect(EventConfig.fromJson(const {'pollIntervalSec': {'sync': 0}}).syncInterval, EventConfig.defaultSyncInterval);
    expect(EventConfig.fromJson(const {'pollIntervalSec': {'sync': -30}}).syncInterval, EventConfig.defaultSyncInterval);
  });

  test('a published interval is honoured and clamped at both ends', () {
    expect(EventConfig.fromJson(const {'pollIntervalSec': {'sync': 20}}).syncInterval, const Duration(seconds: 20));
    expect(EventConfig.fromJson(const {'pollIntervalSec': {'sync': 1}}).syncInterval, EventConfig.minSyncInterval);
    expect(EventConfig.fromJson(const {'pollIntervalSec': {'sync': 86400}}).syncInterval, EventConfig.maxSyncInterval);
  });

  test('the tick period follows the document, and a missing key falls back', () async {
    final engine = engineWith();
    expect(engine.interval, EventConfig.defaultSyncInterval, reason: 'the shipped default until event_config arrives');

    content.pollIntervalSec = {'sync': 25, 'qa': 5};
    await engine.tick();
    expect(engine.interval, const Duration(seconds: 25));

    // An organiser relaxes it once the event is over.
    content.pollIntervalSec = {'sync': 600, 'qa': 5};
    content.version = 2;
    await engine.tick();
    expect(engine.interval, const Duration(minutes: 10));

    // A typo must not busy-loop the device...
    content.pollIntervalSec = {'sync': 1, 'qa': 5};
    content.version = 3;
    await engine.tick();
    expect(engine.interval, EventConfig.minSyncInterval);

    // ...nor park it for a day, which would look exactly like the content
    // having stopped updating.
    content.pollIntervalSec = {'sync': 999999, 'qa': 5};
    content.version = 4;
    await engine.tick();
    expect(engine.interval, EventConfig.maxSyncInterval);

    // The key disappearing restores the default rather than freezing the last
    // value, and the rest of the document still lands.
    content.pollIntervalSec = null;
    content.version = 5;
    await engine.tick();
    expect(engine.interval, EventConfig.defaultSyncInterval);
    expect((await db.contentDao.getDoc(ContentKeys.eventConfig))?['eventDate'], '2027-01-28');
  });

  test('a period the caller pinned is never overridden', () async {
    final engine = engineWith(interval: const Duration(milliseconds: 20));
    content.pollIntervalSec = {'sync': 300, 'qa': 5};
    await engine.tick();
    expect(engine.interval, const Duration(milliseconds: 20));
  });
}
