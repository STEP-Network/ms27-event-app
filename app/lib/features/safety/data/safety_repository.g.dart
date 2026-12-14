// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'safety_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(safetyRepository)
final safetyRepositoryProvider = SafetyRepositoryProvider._();

final class SafetyRepositoryProvider
    extends
        $FunctionalProvider<
          SafetyRepository,
          SafetyRepository,
          SafetyRepository
        >
    with $Provider<SafetyRepository> {
  SafetyRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'safetyRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$safetyRepositoryHash();

  @$internal
  @override
  $ProviderElement<SafetyRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SafetyRepository create(Ref ref) {
    return safetyRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SafetyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SafetyRepository>(value),
    );
  }
}

String _$safetyRepositoryHash() => r'5880c73ea1e0b38387bacff73e6a77d71180db0f';

@ProviderFor(blockedPeople)
final blockedPeopleProvider = BlockedPeopleProvider._();

final class BlockedPeopleProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BlockedPerson>>,
          List<BlockedPerson>,
          Stream<List<BlockedPerson>>
        >
    with
        $FutureModifier<List<BlockedPerson>>,
        $StreamProvider<List<BlockedPerson>> {
  BlockedPeopleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'blockedPeopleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$blockedPeopleHash();

  @$internal
  @override
  $StreamProviderElement<List<BlockedPerson>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<BlockedPerson>> create(Ref ref) {
    return blockedPeople(ref);
  }
}

String _$blockedPeopleHash() => r'cdc6b31892ff5f6f36051138437ca7916e084e83';
