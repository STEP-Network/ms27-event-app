import 'package:flutter/foundation.dart';

/// Build-time configuration, supplied with `--dart-define-from-file=env/{dev,prod}.json`.
///
/// Nothing here is secret: the files under `env/` hold only flavour, backend kind and
/// public base URLs. Credentials live in `env/*.local.json` (git-ignored) or on the server.
abstract final class Env {
  static const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'dev');

  /// `mock` serves everything from `assets/mock`; `http` talks to the portal API.
  static const backend = String.fromEnvironment('BACKEND', defaultValue: 'mock');

  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000/api/v1',
  );

  /// Whether the event clock may be moved by hand (dev prototype controls).
  static const eventClockOverride = bool.fromEnvironment(
    'EVENT_CLOCK_OVERRIDE',
    defaultValue: true,
  );

  static bool get isDev => flavor == 'dev';
  static bool get isMock => backend == 'mock';

  /// Dev-only surfaces (gallery, prototype controls) need both a dev flavour and a
  /// non-release build, so a mis-flagged store build can never expose them.
  static bool get showDevTools => isDev && !kReleaseMode;
}
