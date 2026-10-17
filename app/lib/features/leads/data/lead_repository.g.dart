// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(leadRepository)
final leadRepositoryProvider = LeadRepositoryProvider._();

final class LeadRepositoryProvider
    extends $FunctionalProvider<LeadRepository, LeadRepository, LeadRepository>
    with $Provider<LeadRepository> {
  LeadRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leadRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leadRepositoryHash();

  @$internal
  @override
  $ProviderElement<LeadRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LeadRepository create(Ref ref) {
    return leadRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LeadRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LeadRepository>(value),
    );
  }
}

String _$leadRepositoryHash() => r'ba1d050b73bd82e1ecadd947a6aaa5cbf21b5994';

@ProviderFor(leads)
final leadsProvider = LeadsProvider._();

final class LeadsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Lead>>,
          List<Lead>,
          Stream<List<Lead>>
        >
    with $FutureModifier<List<Lead>>, $StreamProvider<List<Lead>> {
  LeadsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leadsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leadsHash();

  @$internal
  @override
  $StreamProviderElement<List<Lead>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Lead>> create(Ref ref) {
    return leads(ref);
  }
}

String _$leadsHash() => r'020e36d7dc576e676772b3f015210e8993734cd7';
