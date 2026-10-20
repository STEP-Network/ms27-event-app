import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import 'device_registration.dart';
import 'push_service.dart';

part 'push_bridge.g.dart';

/// Remote pushes → [PushService]: a push received while the app runs is
/// handled (inbox row, refresh, banner); a tapped notification is stored and
/// then followed. No-op in mock builds, where `mockPushBridge` plays the server.
@Riverpod(keepAlive: true)
void pushBridge(Ref ref) {
  if (Env.isMock) return;
  final transport = ref.watch(pushTransportProvider);
  final service = ref.read(pushServiceProvider);
  final subs = [
    transport.foreground.listen((p) => unawaited(service.handle(p))),
    transport.opened.listen((p) => unawaited(service.opened(p))),
  ];
  ref.onDispose(() {
    for (final s in subs) {
      unawaited(s.cancel());
    }
  });
}
