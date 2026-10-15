import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

import '../core/data/api_providers.dart';
import '../core/outbox/outbox_worker.dart';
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
  tzdata.initializeTimeZones();

  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [prefsProvider.overrideWithValue(prefs), ...backendOverrides(Env.backend)],
  );

  final sync = container.read(syncEngineProvider);
  await sync.seedIfNeeded();

  // Resolve the gate before the router builds so there is no redirect flash.
  await container.read(authSessionProvider.future);
  await container.read(profileProvider.future);

  container.read(outboxWorkerProvider).start();
  sync.start();
  return container;
}
