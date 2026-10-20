// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_registration.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Mock builds: nothing remote. iOS: APNs through `AppDelegate`. Android: FCM.

@ProviderFor(pushTransport)
final pushTransportProvider = PushTransportProvider._();

/// Mock builds: nothing remote. iOS: APNs through `AppDelegate`. Android: FCM.

final class PushTransportProvider
    extends $FunctionalProvider<PushTransport, PushTransport, PushTransport>
    with $Provider<PushTransport> {
  /// Mock builds: nothing remote. iOS: APNs through `AppDelegate`. Android: FCM.
  PushTransportProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushTransportProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushTransportHash();

  @$internal
  @override
  $ProviderElement<PushTransport> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PushTransport create(Ref ref) {
    return pushTransport(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PushTransport value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PushTransport>(value),
    );
  }
}

String _$pushTransportHash() => r'32cc9fef5d8313a688534669ecd7dfda4584c444';

@ProviderFor(deviceRegistration)
final deviceRegistrationProvider = DeviceRegistrationProvider._();

final class DeviceRegistrationProvider
    extends
        $FunctionalProvider<
          DeviceRegistration,
          DeviceRegistration,
          DeviceRegistration
        >
    with $Provider<DeviceRegistration> {
  DeviceRegistrationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceRegistrationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceRegistrationHash();

  @$internal
  @override
  $ProviderElement<DeviceRegistration> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeviceRegistration create(Ref ref) {
    return deviceRegistration(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceRegistration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceRegistration>(value),
    );
  }
}

String _$deviceRegistrationHash() =>
    r'b0a107547eb95f32b7ae53f2bf1485e85b633a5d';
