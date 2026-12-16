import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../features/agenda/data/cached_agenda_repository.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/contacts/data/cached_contact_repository.dart';
import '../../features/content/data/cached_content_repository.dart';
import '../../features/inbox/data/cached_inbox_repository.dart';
import '../../features/leads/data/lead_repository.dart';
import '../../features/leads/data/lead_request_repository.dart';
import '../../features/meet/data/cached_directory_repository.dart';
import '../../features/meet/data/cached_meeting_repository.dart';
import '../../features/more/data/notification_prefs_repository.dart';
import '../../features/nps/data/nps_repository.dart';
import '../../features/profile/data/cached_profile_repository.dart';
import '../../features/program/data/cached_program_repository.dart';
import '../../features/ratings/data/rating_repository.dart';
import '../../features/safety/data/safety_repository.dart';
import '../clock/event_config.dart';
import '../data/api_exception.dart';
import '../data/api_providers.dart';
import '../db/app_database.dart';
import '../db/daos/content_dao.dart';
import '../network/dio_client.dart';
import '../outbox/outbox_worker.dart';
import 'seed_loader.dart';
import 'sync_plan.dart';
import 'sync_status.dart';

part 'sync_engine.g.dart';

const _seedKey = 'seed_version';
const _seedVersion = '3';

/// Keeps Drift in step with the backend (plan B2): seeds on first launch (from
/// the API, else — in a mock build only — the bundled fixtures), then ticks on
/// start, resume and every 60 s in the foreground. Each tick polls
/// `GET /content/manifest`, compares `versions` with `sync_state` and pulls only
/// the collections that changed (ETag / `updated_since` underneath); when a
/// ticket is bound it also refreshes `/me`, `/me/agenda` and the masterclass
/// availability. Failures mark the app offline instead of crashing.
class SyncEngine {
  SyncEngine(this._ref, {Duration? interval, bool? allowBundledFixtures, this.seedBundle})
    : _pinnedInterval = interval,
      _interval = interval ?? EventConfig.defaultSyncInterval,
      allowBundledFixtures = allowBundledFixtures ?? Env.isMock;

  final Ref _ref;

  /// A period a caller asked for explicitly (tests). Set, it wins over the
  /// published one for the engine's whole life.
  final Duration? _pinnedInterval;

  /// The period the running timer uses. Starts at the shipped default and
  /// follows `event_config.pollIntervalSec.sync` once that document is in the
  /// cache, so organisers can tighten the tick for the event day and relax it
  /// afterwards without a release.
  Duration _interval;

  /// What the timer is currently firing at, for tests and the dev tools.
  Duration get interval => _interval;

  /// Whether a failed first sync may fall back to `assets/mock`.
  ///
  /// Those fixtures are invented demo content — sample sessions, made-up
  /// attendees and partners — and carry no marker once they are in Drift, so
  /// they may only ever be written in a mock build. In an http build a failed
  /// first sync leaves the cache empty: the offline affordance shows and every
  /// screen renders its own empty state until a tick succeeds.
  final bool allowBundledFixtures;

  /// Where [SeedLoader] reads the fixtures from (tests pass a disk bundle).
  final AssetBundle? seedBundle;
  Timer? _timer;
  AppLifecycleListener? _lifecycle;
  StreamSubscription<void>? _drainSub;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  bool _running = false;
  bool _ticking = false;
  bool _personalSeeded = false;
  bool _healthChecked = false;

  AppDatabase get _db => _ref.read(appDatabaseProvider);
  SyncStatus get _status => _ref.read(syncStatusProvider.notifier);

  /// Loads content + programme once. Safe to await before the first frame. A
  /// failure falls back to the bundled fixtures only when
  /// [allowBundledFixtures]; otherwise the cache stays empty and the app goes
  /// offline.
  Future<void> seedIfNeeded() async {
    final seeded = await _db.kvGet(_seedKey);
    if (seeded == _seedVersion) return;
    try {
      await _syncShared();
    } catch (e) {
      if (allowBundledFixtures) {
        debugPrint('initial sync failed, using bundled fixtures: $e');
        await SeedLoader(_db, allowed: allowBundledFixtures, bundle: seedBundle).load();
      } else {
        debugPrint('initial sync failed; no bundled fixtures outside a mock build: $e');
      }
      _status.failed(e.toString(), network: e is ApiException && e.isRetryable);
    }
    await _db.kvSet(_seedKey, _seedVersion);
  }

  void start() {
    if (_running) return;
    _running = true;
    _timer = Timer.periodic(_interval, (_) => unawaited(tick()));
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(tick()));
    _drainSub = _ref.read(outboxWorkerProvider).drained.listen((_) => unawaited(tick(personalOnly: true)));
    if (!Env.isMock) {
      _connectivitySub = Connectivity().onConnectivityChanged.listen((results) {
        if (results.any((r) => r != ConnectivityResult.none)) unawaited(reconnected());
      });
    }
    unawaited(tick());
  }

  /// Network is back (OS connectivity event, or the mock's offline switch):
  /// replay the outbox first, in order, then refresh.
  Future<void> reconnected() async {
    await _ref.read(outboxWorkerProvider).drainNow();
    await tick();
  }

  /// One sync pass. A tick requested while another is running is coalesced
  /// into one more pass afterwards (a reconnect must not be lost because the
  /// periodic tick happened to be in flight).
  Future<void> tick({bool personalOnly = false}) async {
    if (_ticking) {
      _rerun = true;
      _rerunPersonalOnly &= personalOnly;
      return;
    }
    _ticking = true;
    try {
      var again = true;
      var personal = personalOnly;
      while (again) {
        _rerun = false;
        _rerunPersonalOnly = true;
        await _runTick(personalOnly: personal);
        again = _rerun;
        personal = _rerunPersonalOnly;
      }
    } finally {
      _ticking = false;
    }
    await _retuneInterval();
  }

  /// Re-arms the periodic timer when the published interval has changed.
  /// Read from the cache, not the network: the value arrives with the rest of
  /// `event_config` and takes effect on the tick after that. A failure here
  /// must never cost a sync, so it only ever leaves the current period alone.
  Future<void> _retuneInterval() async {
    if (_pinnedInterval != null) return;
    try {
      final published = EventConfig.fromJson(await _db.contentDao.getDoc(ContentKeys.eventConfig)).syncInterval;
      if (published == _interval) return;
      debugPrint('sync: tick period ${_interval.inSeconds}s -> ${published.inSeconds}s');
      _interval = published;
      // Only re-arm a timer that is actually running: a tick can be driven
      // directly (bind, resume, a test) without the engine having started.
      if (_timer != null) {
        _timer!.cancel();
        _timer = Timer.periodic(_interval, (_) => unawaited(tick()));
      }
    } on Object catch (e) {
      debugPrint('sync: keeping the ${_interval.inSeconds}s tick period: $e');
    }
  }

  bool _rerun = false;
  bool _rerunPersonalOnly = true;

  Future<void> _runTick({required bool personalOnly}) async {
    try {
      if (!_healthChecked && !Env.isMock) await _checkHealth();
      final bound = (await _ref.read(authRepositoryProvider).currentSession()) != null;
      if (!personalOnly) await _syncShared();
      // Mock content never changes after the seed and personal state is replayed
      // by the outbox, so against the mock only re-pull after a drain or a bind.
      final personal = bound && (!Env.isMock || personalOnly || !_personalSeeded);
      if (personal) await _syncPersonal();
      final wasOffline = _ref.read(syncStatusProvider).offline || _ref.read(outboxWorkerProvider).offline;
      _status.online();
      // The network is back (no connectivity event needed): replay the parked
      // outbox in queue order; its drained stream then refreshes personal data.
      if (wasOffline) unawaited(_ref.read(outboxWorkerProvider).drainNow());
    } catch (e, st) {
      debugPrint('sync tick failed: $e\n$st');
      _status.failed(e.toString(), network: e is ApiException && e.isRetryable);
    }
  }

  Future<void> _checkHealth() async {
    _healthChecked = true;
    try {
      final res = await _ref.read(dioProvider).get<Object?>('/health');
      final ok = bodyOf(res)['ok'] == true;
      debugPrint('api health ${Env.apiBaseUrl}/health → ${res.statusCode} ok=$ok db=${bodyOf(res)['db']}');
      _status.health(ok);
    } catch (e) {
      debugPrint('api health ${Env.apiBaseUrl}/health failed: $e');
      _status.health(false);
    }
  }

  Future<void> _syncShared() async {
    final manifest = await _ref.read(contentApiProvider).fetchManifest();
    final local = await _db.contentDao.syncVersions();
    final changed = planSync(manifest.versions, local, tracked: SyncCollections.all);
    // Partners and strip slots are not in the manifest (active windows change
    // without a publish), so they ride along with every tick.
    await _ref.read(contentRepositoryProvider).refreshPartners();
    if (changed.isEmpty) return;
    debugPrint('sync: pulling ${changed.join(', ')}');
    for (final collection in changed) {
      // Neither branch records the MANIFEST's version. The manifest and each
      // collection are cached independently at the CDN, so a tick inside that
      // skew window can see a manifest at N+1 while the collection endpoint
      // still serves N; writing N+1 here latched a version the device never
      // received and `planSync` then stopped selecting the collection until
      // the next publish. Each repository stores the version its own response
      // carried (and nothing at all on a not-modified result), so an
      // unconverged collection is simply pulled again on the following tick.
      if (collection == SyncCollections.program) {
        await _ref.read(programRepositoryProvider).refresh();
      } else {
        await _ref.read(contentRepositoryProvider).refreshCollection(collection, manifestVersion: manifest.versions[collection] ?? 0);
      }
    }
  }

  Future<void> _syncPersonal() async {
    await _ref.read(profileRepositoryProvider).refresh();
    await _ref.read(agendaRepositoryProvider).refresh();
    await _ref.read(cachedProgramRepositoryProvider).refreshAllAvailability();
    await _ref.read(meetingRepositoryProvider).refresh();
    await _ref.read(inboxRepositoryProvider).refresh();
    await _refreshSocial();
    _personalSeeded = true;
  }

  /// Directory, contacts, suggestions, meeting locations, then the phase-4
  /// personal state (ratings, NPS, notification prefs + shared-with, blocked
  /// people, leads for exhibitor staff): each on its own so one unpublished
  /// endpoint never blocks the rest.
  Future<void> _refreshSocial() async {
    final session = await _ref.read(authRepositoryProvider).currentSession();
    for (final step in [
      _ref.read(directoryRepositoryProvider).refresh,
      _ref.read(contactRepositoryProvider).refresh,
      _ref.read(directoryRepositoryProvider).refreshRecommendations,
      _ref.read(meetingRepositoryProvider).refreshLocations,
      _ref.read(ratingRepositoryProvider).refresh,
      _ref.read(npsRepositoryProvider).refresh,
      _ref.read(notificationPrefsRepositoryProvider).refresh,
      // Blocked people: the directory refresh above already leaves them out
      // (the server hides a blocked pair both ways), so this only keeps the
      // Settings list right on a device that did not do the blocking.
      _ref.read(safetyRepositoryProvider).refresh,
      // Stands waiting for her answer. Pulled on every tick, not only when a
      // push arrives: notifications may be off and the hall's wifi may have
      // swallowed the one that was sent, and an unanswered request leaves a
      // stand waiting for something that will never come. Every attendee,
      // not only exhibitor staff — this is her side of the table.
      _ref.read(leadRequestRepositoryProvider).refresh,
      if (session?.feature('leads') == true) _ref.read(leadRepositoryProvider).refresh,
    ]) {
      try {
        await step();
      } on ApiException catch (e) {
        if (e.isRetryable) rethrow;
        debugPrint('social refresh skipped: $e');
      }
    }
  }

  /// After a bind: pull the account's profile, agenda, meetings and inbox.
  Future<void> syncAfterBind() => tick(personalOnly: true);

  /// Full re-pull of the shared content (e.g. after a language change).
  Future<void> resyncShared() async {
    await _db.contentDao.clearSyncState();
    await _ref.read(programRepositoryProvider).refresh(force: true);
    await tick();
  }

  void resetPersonal() => _personalSeeded = false;

  void dispose() {
    _connectivitySub?.cancel();
    _timer?.cancel();
    _lifecycle?.dispose();
    unawaited(_drainSub?.cancel());
    _running = false;
  }
}

@Riverpod(keepAlive: true)
SyncEngine syncEngine(Ref ref) {
  final engine = SyncEngine(ref);
  ref.onDispose(engine.dispose);
  return engine;
}
