// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_request_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(leadRequestRepository)
final leadRequestRepositoryProvider = LeadRequestRepositoryProvider._();

final class LeadRequestRepositoryProvider
    extends
        $FunctionalProvider<
          LeadRequestRepository,
          LeadRequestRepository,
          LeadRequestRepository
        >
    with $Provider<LeadRequestRepository> {
  LeadRequestRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leadRequestRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leadRequestRepositoryHash();

  @$internal
  @override
  $ProviderElement<LeadRequestRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LeadRequestRepository create(Ref ref) {
    return leadRequestRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LeadRequestRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LeadRequestRepository>(value),
    );
  }
}

String _$leadRequestRepositoryHash() =>
    r'4d6c1d1acc3b7177b4672307054d7ff318f2f3cc';

/// The stands waiting for her. Drives both the Requests screen and the
/// banner that makes sure she sees them without a notification.

@ProviderFor(leadRequests)
final leadRequestsProvider = LeadRequestsProvider._();

/// The stands waiting for her. Drives both the Requests screen and the
/// banner that makes sure she sees them without a notification.

final class LeadRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<LeadRequest>>,
          List<LeadRequest>,
          Stream<List<LeadRequest>>
        >
    with
        $FutureModifier<List<LeadRequest>>,
        $StreamProvider<List<LeadRequest>> {
  /// The stands waiting for her. Drives both the Requests screen and the
  /// banner that makes sure she sees them without a notification.
  LeadRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leadRequestsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leadRequestsHash();

  @$internal
  @override
  $StreamProviderElement<List<LeadRequest>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<LeadRequest>> create(Ref ref) {
    return leadRequests(ref);
  }
}

String _$leadRequestsHash() => r'c8d35c679d9405b821fd4d472896c769130b4266';
