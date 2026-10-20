import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/locale_setting.dart';
import 'package:ms27_app/core/notifications/reminder_scheduler.dart' show reminderChannelId;
import 'package:ms27_app/core/push/device_registration.dart';
import 'package:ms27_app/core/push/firebase_push_transport.dart';
import 'package:ms27_app/core/push/incoming_push.dart';

/// [FirebasePushTransport]'s channel table and its behaviour without Firebase
/// configuration. `flutter test` carries no `FIREBASE_ANDROID_*` dart-defines,
/// so `Env.firebaseAndroid` is null here — exactly the state of a build made
/// before the Firebase project exists, where the transport has to degrade to
/// `LocalPushTransport` rather than throw. The wired-up paths (real token,
/// `onMessage`) need the native plugin and are covered by the device checklist
/// in `docs/push.md`.
void main() {
  late ProviderContainer container;
  late FirebasePushTransport transport;

  setUp(() {
    container = ProviderContainer(
      overrides: [
        uiLanguageCodeProvider.overrideWithValue('da'),
        pushTransportProvider.overrideWith((ref) => FirebasePushTransport(ref)),
      ],
    );
    transport = container.read(pushTransportProvider) as FirebasePushTransport;
  });
  tearDown(() => container.dispose());

  test('announces itself as fcm', () {
    expect(transport.provider, 'fcm');
  });

  test('channel ids are the server push categories and reuse the reminder channel', () {
    expect(FirebasePushTransport.channels.keys, ['meetings', 'chat', 'reminders', 'broadcasts', 'sponsored', 'rating_prompts', 'system']);
    // The local reminders channel must not be duplicated under a second id.
    expect(FirebasePushTransport.channels.containsKey(reminderChannelId), isTrue);
    expect(reminderChannelId, 'reminders');
    // `system` is the manifest's default_notification_channel_id, so it has to
    // exist and be loud enough to be seen.
    expect(FirebasePushTransport.channels['system'], Importance.high);
    expect(FirebasePushTransport.channels['sponsored'], Importance.low);
  });

  group('without FIREBASE_ANDROID_* defines', () {
    test('hands over no token and never throws', () async {
      await expectLater(transport.activate(), completes);
      expect(await transport.token(), isNull);
      // Repeated calls stay cheap and silent.
      await transport.activate();
      expect(await transport.token(), isNull);
    });

    test('delivers no pushes', () async {
      final seen = <IncomingPush>[];
      final subs = [
        transport.foreground.listen(seen.add),
        transport.opened.listen(seen.add),
        transport.tokenRefreshes.listen((t) => seen.add(IncomingPush.fromData(const {'type': 'system'}))),
      ];
      await transport.activate();
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(seen, isEmpty);
      for (final s in subs) {
        await s.cancel();
      }
      await transport.dispose();
    });
  });
}
