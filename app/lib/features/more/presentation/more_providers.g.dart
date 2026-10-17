// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'more_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Saved contacts ("People I met" tile count).

@ProviderFor(peopleMetCount)
final peopleMetCountProvider = PeopleMetCountProvider._();

/// Saved contacts ("People I met" tile count).

final class PeopleMetCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  /// Saved contacts ("People I met" tile count).
  PeopleMetCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'peopleMetCountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$peopleMetCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return peopleMetCount(ref);
  }
}

String _$peopleMetCountHash() => r'ab093c93c66f3e08784f046896673b74c91ea952';

/// Sessions the attendee has rated (drives the "Rate Media Summit" copy).

@ProviderFor(ratedSessionsCount)
final ratedSessionsCountProvider = RatedSessionsCountProvider._();

/// Sessions the attendee has rated (drives the "Rate Media Summit" copy).

final class RatedSessionsCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  /// Sessions the attendee has rated (drives the "Rate Media Summit" copy).
  RatedSessionsCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ratedSessionsCountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ratedSessionsCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return ratedSessionsCount(ref);
  }
}

String _$ratedSessionsCountHash() =>
    r'd584fe8ddc5ecc0b972840312fcad4ac6d9f11de';

/// NPS answer once given (kv `nps`), null until the sheet exists (phase 3b).

@ProviderFor(npsScore)
final npsScoreProvider = NpsScoreProvider._();

/// NPS answer once given (kv `nps`), null until the sheet exists (phase 3b).

final class NpsScoreProvider
    extends $FunctionalProvider<AsyncValue<int?>, int?, Stream<int?>>
    with $FutureModifier<int?>, $StreamProvider<int?> {
  /// NPS answer once given (kv `nps`), null until the sheet exists (phase 3b).
  NpsScoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'npsScoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$npsScoreHash();

  @$internal
  @override
  $StreamProviderElement<int?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int?> create(Ref ref) {
    return npsScore(ref);
  }
}

String _$npsScoreHash() => r'78a449d50659b0d620f9fd24dac2411a32b70664';
