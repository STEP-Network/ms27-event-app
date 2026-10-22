import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show ProviderListenable;
import 'package:shared_preferences/shared_preferences.dart';

import '../core/analytics/analytics_sink.dart';
import '../core/clock/clock_providers.dart';
import '../core/clock/event_config.dart';
import '../core/clock/timezones.dart';
import '../core/data/api_providers.dart';
import '../core/db/app_database.dart';
import '../core/db/daos/content_dao.dart';
import '../core/models/models.dart';
import '../core/notifications/reminder_scheduler.dart';
import '../core/outbox/outbox_worker.dart';
import '../core/push/device_registration.dart';
import '../core/push/push_bridge.dart';
import '../core/push/push_service.dart';
import '../core/storage/prefs.dart';
import '../core/sync/sync_engine.dart';
import '../features/auth/data/auth_repository_impl.dart';
import '../features/profile/data/cached_profile_repository.dart';
import 'env.dart';

/// Prepares everything the first frame needs: time zones, preferences, the mock or
/// HTTP backend, a seeded database and the routing gate. Returns the container the
/// app runs in.
Future<ProviderContainer> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  ensureTimeZonesLoaded();

  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [prefsProvider.overrideWithValue(prefs), ...backendOverrides(Env.backend)],
  );

  // The event day, zone and doors are editable (`content/event_config`). Seed the
  // synchronous accessor from the cache before anything parses a `HH:MM` fixture
  // or a stored meeting, then follow the document for the rest of the session.
  EventConfigScope.seed(
    EventConfig.fromJson(await container.read(appDatabaseProvider).contentDao.getDoc(ContentKeys.eventConfig)),
  );
  container.listen(eventConfigProvider, (_, next) => EventConfigScope.seed(next), fireImmediately: true);

  final sync = container.read(syncEngineProvider);
  await sync.seedIfNeeded();

  // Resolve the gate before the router builds so there is no redirect flash.
  // (Not `.future`: for a StreamProvider that is the *last* value, and Drift
  // streams never complete.)
  await _firstValue<AuthSession?>(container, authSessionProvider);
  await _firstValue<Profile>(container, profileProvider);

  container.read(outboxWorkerProvider).start();
  container.read(analyticsSinkProvider);
  sync.start();
  unawaited(container.read(reminderSchedulerProvider).init());
  container.read(mockPushBridgeProvider);
  container.read(pushBridgeProvider);
  container.read(deviceRegistrationProvider).start();
  return container;
}

Future<void> _firstValue<T>(ProviderContainer container, ProviderListenable<AsyncValue<T>> provider) {
  final done = Completer<void>();
  late final ProviderSubscription<AsyncValue<T>> sub;
  sub = container.listen(provider, (_, value) {
    if (!value.isLoading && !done.isCompleted) done.complete();
  }, fireImmediately: true);
  return done.future.whenComplete(sub.close);
}
