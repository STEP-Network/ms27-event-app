// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_worker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(outboxTransport)
final outboxTransportProvider = OutboxTransportProvider._();

final class OutboxTransportProvider
    extends
        $FunctionalProvider<OutboxTransport, OutboxTransport, OutboxTransport>
    with $Provider<OutboxTransport> {
  OutboxTransportProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxTransportProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxTransportHash();

  @$internal
  @override
  $ProviderElement<OutboxTransport> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OutboxTransport create(Ref ref) {
    return outboxTransport(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxTransport value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxTransport>(value),
    );
  }
}

String _$outboxTransportHash() => r'7614dabc9797bd23a6aa4877da3b14b48cede7a0';

@ProviderFor(outboxWorker)
final outboxWorkerProvider = OutboxWorkerProvider._();

final class OutboxWorkerProvider
    extends $FunctionalProvider<OutboxWorker, OutboxWorker, OutboxWorker>
    with $Provider<OutboxWorker> {
  OutboxWorkerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxWorkerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxWorkerHash();

  @$internal
  @override
  $ProviderElement<OutboxWorker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OutboxWorker create(Ref ref) {
    return outboxWorker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OutboxWorker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OutboxWorker>(value),
    );
  }
}

String _$outboxWorkerHash() => r'7bba037cbadf3722f2c36982636a30f9cb9d5496';
