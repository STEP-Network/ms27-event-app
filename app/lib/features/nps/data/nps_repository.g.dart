// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nps_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(npsRepository)
final npsRepositoryProvider = NpsRepositoryProvider._();

final class NpsRepositoryProvider
    extends $FunctionalProvider<NpsRepository, NpsRepository, NpsRepository>
    with $Provider<NpsRepository> {
  NpsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'npsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$npsRepositoryHash();

  @$internal
  @override
  $ProviderElement<NpsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NpsRepository create(Ref ref) {
    return npsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NpsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NpsRepository>(value),
    );
  }
}

String _$npsRepositoryHash() => r'6eea462988b80a72b12eab620934605ad5fa9277';

@ProviderFor(npsAnswer)
final npsAnswerProvider = NpsAnswerProvider._();

final class NpsAnswerProvider
    extends
        $FunctionalProvider<
          AsyncValue<NpsAnswer?>,
          NpsAnswer?,
          Stream<NpsAnswer?>
        >
    with $FutureModifier<NpsAnswer?>, $StreamProvider<NpsAnswer?> {
  NpsAnswerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'npsAnswerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$npsAnswerHash();

  @$internal
  @override
  $StreamProviderElement<NpsAnswer?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<NpsAnswer?> create(Ref ref) {
    return npsAnswer(ref);
  }
}

String _$npsAnswerHash() => r'5c5278fdf2baa7a93e619b6fc98bd0fc659d4e40';
