// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_bridge.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Remote pushes → [PushService]: a push received while the app runs is
/// handled (inbox row, refresh, banner); a tapped notification is stored and
/// then followed. No-op in mock builds, where `mockPushBridge` plays the server.

@ProviderFor(pushBridge)
final pushBridgeProvider = PushBridgeProvider._();

/// Remote pushes → [PushService]: a push received while the app runs is
/// handled (inbox row, refresh, banner); a tapped notification is stored and
/// then followed. No-op in mock builds, where `mockPushBridge` plays the server.

final class PushBridgeProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Remote pushes → [PushService]: a push received while the app runs is
  /// handled (inbox row, refresh, banner); a tapped notification is stored and
  /// then followed. No-op in mock builds, where `mockPushBridge` plays the server.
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

String _$pushBridgeHash() => r'6afe2e9fa2794ca8ec707803170d83e37117cede';
