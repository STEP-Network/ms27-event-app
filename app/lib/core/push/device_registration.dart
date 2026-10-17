import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/l10n/locale_setting.dart';
import '../../features/auth/data/auth_repository_impl.dart';
import '../data/api_providers.dart';
import '../network/dio_client.dart';
import 'push_transport.dart';

part 'device_registration.g.dart';

/// `PUT /me/devices {fcmToken, platform, locale, appVersion, reminderMode}` —
/// called only when the [PushTransport] hands over a real token, so a build
/// without Firebase never registers a fake device. Re-sent on token refresh
/// and after a (re)bind; `DELETE /me/devices/:token` on sign-out.
class DeviceRegistration {
  DeviceRegistration(this._ref, this._transport);

  final Ref _ref;
  final PushTransport _transport;
  StreamSubscription<String>? _refreshSub;
  String? _registered;

  void start() {
    _refreshSub ??= _transport.tokenRefreshes.listen((t) => unawaited(register(token: t)));
    _ref.listen(appGateProvider, (prev, gate) {
      if (gate?.inApp == true && prev?.inApp != true) unawaited(register());
      if (gate != null && !gate.bound && _registered != null) unawaited(forget());
    }, fireImmediately: true);
  }

  Future<void> register({String? token}) async {
    final t = token ?? await _transport.token();
    if (t == null || t.isEmpty) return;
    try {
      await _ref.read(profileApiProvider).putDevice(
        fcmToken: t,
        platform: kIsWeb
            ? 'web'
            : Platform.isIOS
                ? 'ios'
                : 'android',
        locale: _ref.read(uiLanguageCodeProvider),
        appVersion: await appVersionLabel(),
      );
      _registered = t;
    } catch (e) {
      debugPrint('device registration failed: $e');
    }
  }

  Future<void> forget() async {
    final t = _registered;
    _registered = null;
    if (t == null) return;
    try {
      await _ref.read(profileApiProvider).deleteDevice(t);
    } catch (e) {
      debugPrint('device forget failed: $e');
    }
  }

  void dispose() => unawaited(_refreshSub?.cancel());
}

@Riverpod(keepAlive: true)
PushTransport pushTransport(Ref ref) => const LocalPushTransport();

@Riverpod(keepAlive: true)
DeviceRegistration deviceRegistration(Ref ref) {
  final reg = DeviceRegistration(ref, ref.watch(pushTransportProvider));
  ref.onDispose(reg.dispose);
  return reg;
}
