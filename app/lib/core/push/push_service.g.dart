// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pushService)
final pushServiceProvider = PushServiceProvider._();

final class PushServiceProvider
    extends $FunctionalProvider<PushService, PushService, PushService>
    with $Provider<PushService> {
  PushServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushServiceHash();

  @$internal
  @override
  $ProviderElement<PushService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PushService create(Ref ref) {
    return pushService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PushService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PushService>(value),
    );
  }
}

String _$pushServiceHash() => r'c4cc95d2ce97546fe2759a971820b918db39502d';

/// Mock builds: the server's scripted events arrive here; they start once the
/// account is bound and onboarded (prototype `startTimers`).

@ProviderFor(mockPushBridge)
final mockPushBridgeProvider = MockPushBridgeProvider._();

/// Mock builds: the server's scripted events arrive here; they start once the
/// account is bound and onboarded (prototype `startTimers`).

final class MockPushBridgeProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Mock builds: the server's scripted events arrive here; they start once the
  /// account is bound and onboarded (prototype `startTimers`).
  MockPushBridgeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockPushBridgeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockPushBridgeHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return mockPushBridge(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$mockPushBridgeHash() => r'2ad4e4997395ad546ee46d38b7832b8b4d5aa851';
