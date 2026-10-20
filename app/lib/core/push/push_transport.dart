import 'dart:async';

import 'incoming_push.dart';

/// How pushes reach the app (plan C6). The attendee API only ever sees a
/// device token through [DeviceRegistration], and only a real transport can
/// produce one. iOS registers with APNs directly (`ApnsPushTransport`),
/// Android through FCM (`FirebasePushTransport`); mock builds and widget tests
/// use [LocalPushTransport]. See `docs/push.md`.
abstract class PushTransport {
  /// `apns` or `fcm` — sent with the token so the server picks the sender.
  String get provider;

  /// Starts the platform registration (APNs `registerForRemoteNotifications`,
  /// FCM initialisation + Android channels). Called once the account is in the
  /// app; idempotent.
  Future<void> activate();

  /// A real registration token, or null when this transport cannot deliver
  /// remote pushes (simulator, unconfigured build). Never a placeholder.
  Future<String?> token();

  /// Token arrivals and rotations (the server upsert is idempotent).
  Stream<String> get tokenRefreshes;

  /// Pushes received while the app is running (foreground, or background with
  /// `banner: false`).
  Stream<IncomingPush> get foreground;

  /// Pushes whose tap launched or resumed the app.
  Stream<IncomingPush> get opened;
}

/// Nothing remote: local reminders come from `ReminderScheduler`, the mock
/// server's scripted pushes from `mockPushBridge`. [token] is null, so
/// `PUT /me/devices` is never called.
class LocalPushTransport implements PushTransport {
  const LocalPushTransport();

  @override
  String get provider => 'fcm';

  @override
  Future<void> activate() async {}

  @override
  Future<String?> token() async => null;

  @override
  Stream<String> get tokenRefreshes => const Stream.empty();

  @override
  Stream<IncomingPush> get foreground => const Stream.empty();

  @override
  Stream<IncomingPush> get opened => const Stream.empty();
}
