// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_bridge.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Remote pushes → [PushService]: a push received while the app runs is
/// handled (inbox row, refresh, banner); a tapped notification follows its
/// deep link. No-op in mock builds, where `mockPushBridge` plays the server.

@ProviderFor(pushBridge)
final pushBridgeProvider = PushBridgeProvider._();

/// Remote pushes → [PushService]: a push received while the app runs is
/// handled (inbox row, refresh, banner); a tapped notification follows its
/// deep link. No-op in mock builds, where `mockPushBridge` plays the server.

final class PushBridgeProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Remote pushes → [PushService]: a push received while the app runs is
  /// handled (inbox row, refresh, banner); a tapped notification follows its
  /// deep link. No-op in mock builds, where `mockPushBridge` plays the server.
  PushBridgeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushBridgeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushBridgeHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return pushBridge(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$pushBridgeHash() => r'b792eb9f5dda1eec96f050b3cded2a44502bfb3b';
