import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/locale_setting.dart';
import 'package:ms27_app/core/data/api_providers.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/push/device_registration.dart';
import 'package:ms27_app/core/push/incoming_push.dart';
import 'package:ms27_app/core/push/push_transport.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';

class _FakeProfileApi implements ProfileApi {
  final puts = <Map<String, Object?>>[];
  final deletes = <String>[];
  Object? failWith;

  @override
  Future<void> putDevice({
    required String pushToken,
    required String provider,
    required String platform,
    String locale = 'en',
    String? appVersion,
    String reminderMode = 'local',
  }) async {
    if (failWith != null) throw failWith!;
    puts.add({'pushToken': pushToken, 'provider': provider, 'platform': platform, 'locale': locale, 'appVersion': appVersion, 'reminderMode': reminderMode});
  }

  @override
  Future<void> deleteDevice(String token) async => deletes.add(token);

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError('${invocation.memberName}');
}

class _FakeTransport implements PushTransport {
  _FakeTransport({this.current});
  String? current;
  int activations = 0;
  final refreshes = StreamController<String>.broadcast();
  Future<void> close() => refreshes.close();

  @override
  String get provider => 'apns';
  @override
  Future<void> activate() async => activations++;
  @override
  Future<String?> token() async => current;
  @override
  Stream<String> get tokenRefreshes => refreshes.stream;
  @override
  Stream<IncomingPush> get foreground => const Stream.empty();
  @override
  Stream<IncomingPush> get opened => const Stream.empty();
}

/// [DeviceRegistration] against a fake API, transport and gate: provider +
/// token in the body, activation once, re-register on locale change, forget on
/// unbind, never a null token.
void main() {
  late _FakeProfileApi api;
  late _FakeTransport transport;
  late ValueNotifier<AppGate?> gate;
  late ValueNotifier<String> locale;
  late ProviderContainer container;

  DeviceRegistration reg() => container.read(deviceRegistrationProvider);
  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 10));

  setUp(() {
    api = _FakeProfileApi();
    transport = _FakeTransport(current: 'tok-1');
    gate = ValueNotifier(const AppGate(bound: true, consentAnswered: true, onboarded: true));
    locale = ValueNotifier('en');
    container = ProviderContainer(
      overrides: [
        profileApiProvider.overrideWithValue(api),
        pushTransportProvider.overrideWithValue(transport),
        appGateProvider.overrideWith((ref) {
          gate.addListener(ref.invalidateSelf);
          ref.onDispose(() => gate.removeListener(ref.invalidateSelf));
          return gate.value;
        }),
        uiLanguageCodeProvider.overrideWith((ref) {
          locale.addListener(ref.invalidateSelf);
          ref.onDispose(() => locale.removeListener(ref.invalidateSelf));
          return locale.value;
        }),
        deviceRegistrationProvider.overrideWith((ref) => DeviceRegistration(ref, ref.watch(pushTransportProvider), appVersion: () async => '1.0.0+7')),
      ],
    );
  });
  tearDown(() async {
    container.dispose();
    await transport.close();
  });

  test('registers pushToken + provider once in-app, activating the transport once', () async {
    reg().start();
    await settle();
    expect(transport.activations, 1);
    expect(api.puts, hasLength(1));
    expect(api.puts.single['pushToken'], 'tok-1');
    expect(api.puts.single['provider'], 'apns');
    expect(api.puts.single['locale'], 'en');
    expect(api.puts.single['appVersion'], '1.0.0+7');
    expect(api.puts.single['reminderMode'], 'local');
    expect(api.puts.single['platform'], anyOf('ios', 'android'));
    expect(reg().registeredToken, 'tok-1');
    // A second explicit call with the same token/locale is a no-op.
    await reg().register();
    expect(api.puts, hasLength(1));
    expect(transport.activations, 1);
  });

  test('never registers a null or empty token', () async {
    transport.current = null;
    reg().start();
    await settle();
    expect(transport.activations, 1);
    expect(api.puts, isEmpty);
    expect(reg().registeredToken, isNull);
    transport.current = '';
    await reg().register();
    expect(api.puts, isEmpty);
  });

  test('token arrival / rotation re-registers', () async {
    transport.current = null;
    reg().start();
    await settle();
    expect(api.puts, isEmpty);
    transport.refreshes.add('tok-late');
    await settle();
    expect(api.puts.single['pushToken'], 'tok-late');
    transport.refreshes.add('tok-rotated');
    await settle();
    expect(api.puts.last['pushToken'], 'tok-rotated');
    expect(api.puts, hasLength(2));
  });

  test('a locale change re-sends the record with the new locale', () async {
    reg().start();
    await settle();
    expect(api.puts.single['locale'], 'en');
    locale.value = 'da';
    await settle();
    expect(api.puts, hasLength(2));
    expect(api.puts.last['locale'], 'da');
    expect(api.puts.last['pushToken'], 'tok-1');
  });

  test('unbind forgets the registered token on the server', () async {
    reg().start();
    await settle();
    gate.value = const AppGate(bound: false, consentAnswered: true, onboarded: false);
    await settle();
    expect(api.deletes, ['tok-1']);
    expect(reg().registeredToken, isNull);
    // Nothing to forget twice.
    await reg().forget();
    expect(api.deletes, hasLength(1));
  });

  test('not bound: no activation, no call; binding later registers', () async {
    gate.value = const AppGate(bound: false, consentAnswered: true, onboarded: false);
    reg().start();
    await settle();
    expect(transport.activations, 0);
    expect(api.puts, isEmpty);
    gate.value = const AppGate(bound: true, consentAnswered: true, onboarded: true);
    await settle();
    expect(transport.activations, 1);
    expect(api.puts.single['pushToken'], 'tok-1');
  });

  test('a failed PUT keeps nothing registered and is retried next time', () async {
    api.failWith = StateError('offline');
    reg().start();
    await settle();
    expect(reg().registeredToken, isNull);
    api.failWith = null;
    await reg().register();
    expect(api.puts.single['pushToken'], 'tok-1');
    expect(reg().registeredToken, 'tok-1');
  });

  test('forgetLocally drops the token without a server call', () async {
    reg().start();
    await settle();
    reg().forgetLocally();
    expect(reg().registeredToken, isNull);
    gate.value = const AppGate(bound: false, consentAnswered: true, onboarded: false);
    await settle();
    expect(api.deletes, isEmpty);
  });
}
