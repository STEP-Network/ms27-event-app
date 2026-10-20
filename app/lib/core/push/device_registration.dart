import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../../app/l10n/locale_setting.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../data/api_providers.dart';
import '../network/dio_client.dart';
import 'apns_push_transport.dart';
import 'firebase_push_transport.dart';
import 'push_transport.dart';

part 'device_registration.g.dart';

/// `PUT /me/devices {pushToken, provider, platform, locale, appVersion,
/// reminderMode}` — called only when the [PushTransport] hands over a real
/// token, so a build without a push setup never registers a fake device.
/// The transport is activated once the account is in the app; the record is
/// re-sent on token refresh, after a (re)bind and when the UI language
/// changes (the server localises pushes by the device locale);
/// `DELETE /me/devices/:token` on sign-out.
class DeviceRegistration {
  DeviceRegistration(this._ref, this._transport, {Future<String> Function()? appVersion}) : _appVersion = appVersion ?? appVersionLabel;

  final Ref _ref;
  final PushTransport _transport;
  final Future<String> Function() _appVersion;
  StreamSubscription<String>? _refreshSub;
  bool _activated = false;
  String? _registered;
  String? _registeredLocale;

  /// The token the server currently knows for this device, if any.
  String? get registeredToken => _registered;

  void start() {
    _refreshSub ??= _transport.tokenRefreshes.listen((t) => unawaited(register(token: t)));
    _ref.listen(appGateProvider, (prev, gate) {
      if (gate?.inApp == true && prev?.inApp != true) unawaited(register());
      if (gate != null && !gate.bound && _registered != null) unawaited(forget());
    }, fireImmediately: true);
    _ref.listen(uiLanguageCodeProvider, (prev, code) {
      if (prev != null && prev != code && _registered != null) unawaited(register());
    });
  }

  Future<void> register({String? token}) async {
    if (_ref.read(appGateProvider)?.bound != true) return;
    if (!_activated) {
      _activated = true;
      try {
        await _transport.activate();
      } catch (e) {
        debugPrint('push transport activation failed: $e');
      }
    }
    final t = token ?? await _transport.token();
    if (t == null || t.isEmpty) return;
    final locale = _ref.read(uiLanguageCodeProvider);
    if (t == _registered && locale == _registeredLocale) return;
    try {
      await _ref.read(profileApiProvider).putDevice(
        pushToken: t,
        provider: _transport.provider,
        platform: kIsWeb
            ? 'web'
            : Platform.isIOS
                ? 'ios'
                : 'android',
        locale: locale,
        appVersion: await _appVersion(),
      );
      _registered = t;
      _registeredLocale = locale;
    } catch (e) {
      debugPrint('device registration failed: $e');
    }
  }

  Future<void> forget() async {
    final t = _registered;
    forgetLocally();
    if (t == null) return;
    try {
      await _ref.read(profileApiProvider).deleteDevice(t);
    } catch (e) {
      debugPrint('device forget failed: $e');
    }
  }

  /// The server already dropped the record (session revoked elsewhere): just
  /// stop remembering it, no call with the dead bearer.
  void forgetLocally() {
    _registered = null;
    _registeredLocale = null;
  }

  void dispose() => unawaited(_refreshSub?.cancel());
}

/// Mock builds: nothing remote. iOS: APNs through `AppDelegate`. Android: FCM.
@Riverpod(keepAlive: true)
PushTransport pushTransport(Ref ref) {
  if (Env.isMock || kIsWeb) return const LocalPushTransport();
  if (Platform.isIOS) return ApnsPushTransport();
  if (Platform.isAndroid) return FirebasePushTransport(ref);
  return const LocalPushTransport();
}

@Riverpod(keepAlive: true)
DeviceRegistration deviceRegistration(Ref ref) {
  final reg = DeviceRegistration(ref, ref.watch(pushTransportProvider));
  ref.onDispose(reg.dispose);
  return reg;
}
