import 'dart:async';

import 'push_service.dart';

/// How pushes reach the app (plan C6). The attendee API only ever sees a
/// device token through [DeviceRegistration], and only a real transport can
/// produce one. See `docs/push.md`.
abstract class PushTransport {
  /// A real registration token, or null when this transport cannot deliver
  /// remote pushes (no Firebase project yet). Never a placeholder.
  Future<String?> token();

  /// Token rotations (FCM refreshes tokens; the server upsert is idempotent).
  Stream<String> get tokenRefreshes;

  /// Pushes received while the app is in the foreground.
  Stream<IncomingPush> get foreground;

  /// Pushes whose tap launched or resumed the app.
  Stream<IncomingPush> get opened;
}

/// Today's transport: nothing remote. Local reminders come from
/// `ReminderScheduler`; the mock server's scripted pushes come in through
/// `mockPushBridge`. [token] is null, so `PUT /me/devices` is never called.
class LocalPushTransport implements PushTransport {
  const LocalPushTransport();

  @override
  Future<String?> token() async => null;

  @override
  Stream<String> get tokenRefreshes => const Stream.empty();

  @override
  Stream<IncomingPush> get foreground => const Stream.empty();

  @override
  Stream<IncomingPush> get opened => const Stream.empty();
}

// TODO(phase-4 push): FirebasePushTransport. Once the Firebase project exists
// (STEP's Google org, iOS + Android apps with the final bundle ids, APNs .p8
// key uploaded, `flutterfire configure` run — see docs/push.md):
//   - add firebase_core + firebase_messaging to pubspec;
//   - `token()` → FirebaseMessaging.instance.getToken() (after
//     requestPermission on iOS, which ReminderScheduler already asks for);
//   - `tokenRefreshes` → FirebaseMessaging.instance.onTokenRefresh;
//   - `foreground` → FirebaseMessaging.onMessage mapped through
//     `IncomingPush.fromData` (data payload `{type, pushId, inboxId, deepLink, v}`);
//   - `opened` → onMessageOpenedApp + getInitialMessage;
//   - Android channels critical/organiser/meetings/chat/reminders/sponsored
//     created at start (category == channel id == prefs key).
// Nothing here may ever fabricate a token.
