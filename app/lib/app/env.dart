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

  // Dev-only overrides for drives and screenshots (`--dart-define=THEME=dark`,
  // `TEXT_SCALE=2.0`, `REDUCE_MOTION=true`, `MOCK_OFFLINE=true`). All of them are
  // ignored unless [showDevTools] holds, so a store build cannot be affected.
  static const _theme = String.fromEnvironment('THEME');
  static const _textScale = String.fromEnvironment('TEXT_SCALE');
  static const _reduceMotion = bool.fromEnvironment('REDUCE_MOTION');
  static const _mockOffline = bool.fromEnvironment('MOCK_OFFLINE');

  /// `light` / `dark` / `system`, or null to use the persisted setting.
  static String? get themeOverride => showDevTools && _theme.isNotEmpty ? _theme : null;

  /// Forced text scale factor (e.g. 1.3, 2.0), or null for the platform's.
  static double? get textScaleOverride => showDevTools ? double.tryParse(_textScale) : null;

  /// Forces `MediaQuery.disableAnimations` (reduced motion) on.
  static bool get reduceMotionOverride => showDevTools && _reduceMotion;

  /// Starts the mock backend with no network (every call fails as a transport error).
  static bool get mockOffline => showDevTools && _mockOffline;

  static bool get isDev => flavor == 'dev';
  static bool get isMock => backend == 'mock';

  /// Dev-only surfaces (gallery, prototype controls) need both a dev flavour and a
  /// non-release build, so a mis-flagged store build can never expose them.
  static bool get showDevTools => isDev && !kReleaseMode;
}
