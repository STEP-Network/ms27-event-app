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

@ProviderFor(outboxFailures)
final outboxFailuresProvider = OutboxFailuresProvider._();

final class OutboxFailuresProvider
    extends
        $FunctionalProvider<
          AsyncValue<OutboxFailure>,
          OutboxFailure,
          Stream<OutboxFailure>
        >
    with $FutureModifier<OutboxFailure>, $StreamProvider<OutboxFailure> {
  OutboxFailuresProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'outboxFailuresProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$outboxFailuresHash();

  @$internal
  @override
  $StreamProviderElement<OutboxFailure> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<OutboxFailure> create(Ref ref) {
    return outboxFailures(ref);
  }
}

String _$outboxFailuresHash() => r'5a96787d59e39e1e08be1c0e246dfd6fb22aba92';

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
