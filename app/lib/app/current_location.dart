import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'router.dart';

part 'current_location.g.dart';

/// The router's current location as a provider, for screens that stay mounted in
/// the tab stack but need to know when they are actually on screen (the ticket's
/// brightness boost).
@Riverpod(keepAlive: true)
class CurrentLocation extends _$CurrentLocation {
  @override
  String build() {
    final delegate = ref.watch(routerProvider).routerDelegate;
    void update() => state = delegate.currentConfiguration.uri.toString();
    delegate.addListener(update);
    ref.onDispose(() => delegate.removeListener(update));
    return delegate.currentConfiguration.uri.toString();
  }
}
