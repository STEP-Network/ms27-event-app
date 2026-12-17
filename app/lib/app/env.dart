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

  // Android FCM client identifiers, supplied per build (`--dart-define=FIREBASE_ANDROID_*`
  // or an `env/*.local.json`). They are public app identifiers, not secrets, but they are
  // still never committed: no `google-services.json`, no generated `firebase_options.dart`.
  static const _firebaseApiKey = String.fromEnvironment('FIREBASE_ANDROID_API_KEY');
  static const _firebaseAppId = String.fromEnvironment('FIREBASE_ANDROID_APP_ID');
  static const _firebaseSenderId = String.fromEnvironment('FIREBASE_ANDROID_SENDER_ID');
  static const _firebaseProjectId = String.fromEnvironment('FIREBASE_ANDROID_PROJECT_ID');

  /// The Android Firebase app, or null when any of the four defines is missing
  /// (the push transport then behaves like the local one: no token, no pushes).
  static FirebaseAndroidConfig? get firebaseAndroid =>
      _firebaseApiKey.isEmpty || _firebaseAppId.isEmpty || _firebaseSenderId.isEmpty || _firebaseProjectId.isEmpty
          ? null
          : const FirebaseAndroidConfig(apiKey: _firebaseApiKey, appId: _firebaseAppId, senderId: _firebaseSenderId, projectId: _firebaseProjectId);

  static bool get isDev => flavor == 'dev';
  static bool get isMock => backend == 'mock';

  /// Dev-only surfaces (gallery, prototype controls) need both a dev flavour and a
  /// non-release build, so a mis-flagged store build can never expose them.
  static bool get showDevTools => isDev && !kReleaseMode;

  /// A release build serving invented data, which is the one combination
  /// nothing stood in the way of (2026-12-17).
  ///
  /// `BACKEND` defaults to `mock`, so `flutter build appbundle --release`
  /// WITHOUT `--dart-define-from-file=env/prod.json` compiles an app that
  /// reads `assets/mock/**`: twelve invented attendees placed inside real
  /// companies, twenty-four invented sessions, five of them crediting real
  /// named speakers with talks that do not exist.
  ///
  /// And it would do it silently. Every "this is a prototype" label is
  /// behind [showDevTools], which `kReleaseMode` turns off — so the one
  /// build where the warnings matter is the one build without them.
  ///
  /// Only discipline prevented it: typing a flag. [assertRealBackend] turns
  /// that into something the machine checks, called from `main()` before the
  /// first frame.
  static bool get mockInRelease => kReleaseMode && isMock;

  /// Throws in a release build wired to the mock backend. Call it from
  /// `main()`. A crash on the first frame is a bad day; shipping invented
  /// people under real companies' names to the App Store is a worse one,
  /// and this one is caught on the first launch of the first build.
  static void assertRealBackend() {
    if (!mockInRelease) return;
    throw StateError(
      'This is a RELEASE build running the mock backend. It would show invented '
      'attendees and an invented programme, with every prototype warning hidden. '
      'Build with --dart-define-from-file=env/prod.json (see app/README.md).',
    );
  }
}

/// `FirebaseOptions` without importing firebase_core here (see `Env.firebaseAndroid`).
class FirebaseAndroidConfig {
  const FirebaseAndroidConfig({required this.apiKey, required this.appId, required this.senderId, required this.projectId});
  final String apiKey;
  final String appId;
  final String senderId;
  final String projectId;
}
