// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_directory_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(directoryRepository)
final directoryRepositoryProvider = DirectoryRepositoryProvider._();

final class DirectoryRepositoryProvider
    extends
        $FunctionalProvider<
          DirectoryRepository,
          DirectoryRepository,
          DirectoryRepository
        >
    with $Provider<DirectoryRepository> {
  DirectoryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'directoryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$directoryRepositoryHash();

  @$internal
  @override
  $ProviderElement<DirectoryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DirectoryRepository create(Ref ref) {
    return directoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DirectoryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DirectoryRepository>(value),
    );
  }
}

String _$directoryRepositoryHash() =>
    r'043ae6f7c352e824d0f38b6145034a0f35ed2f93';

@ProviderFor(people)
final peopleProvider = PeopleProvider._();

final class PeopleProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Person>>,
          List<Person>,
          Stream<List<Person>>
        >
    with $FutureModifier<List<Person>>, $StreamProvider<List<Person>> {
  PeopleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'peopleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$peopleHash();

  @$internal
  @override
  $StreamProviderElement<List<Person>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Person>> create(Ref ref) {
    return people(ref);
  }
}

String _$peopleHash() => r'7f3b9bc42182ffd67598cb59ad8f7fe4b2c75900';

@ProviderFor(peopleById)
final peopleByIdProvider = PeopleByIdProvider._();

final class PeopleByIdProvider
    extends
        $FunctionalProvider<
          Map<String, Person>,
          Map<String, Person>,
          Map<String, Person>
        >
    with $Provider<Map<String, Person>> {
  PeopleByIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'peopleByIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$peopleByIdHash();

  @$internal
  @override
  $ProviderElement<Map<String, Person>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, Person> create(Ref ref) {
    return peopleById(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, Person> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, Person>>(value),
    );
  }
}

String _$peopleByIdHash() => r'839265fe48eb2f6cdb3cd4085a9765ee7d923238';

@ProviderFor(serverRecommendations)
final serverRecommendationsProvider = ServerRecommendationsProvider._();

final class ServerRecommendationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Recommendation>>,
          List<Recommendation>,
          Stream<List<Recommendation>>
        >
    with
        $FutureModifier<List<Recommendation>>,
        $StreamProvider<List<Recommendation>> {
  ServerRecommendationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverRecommendationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverRecommendationsHash();

  @$internal
  @override
  $StreamProviderElement<List<Recommendation>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Recommendation>> create(Ref ref) {
    return serverRecommendations(ref);
  }
}

String _$serverRecommendationsHash() =>
    r'95071f9d45d29c82d3438f8e199486c835e9abc1';

/// "Suggested for you": the server's list stays authoritative whenever it has
/// one; offline the same scorer runs locally (shared interests, shared My-day
/// sessions, complementary work type — max 3, never speakers, hidden profiles,
/// contacts already met or anyone with an open meeting).

@ProviderFor(recommendations)
final recommendationsProvider = RecommendationsProvider._();

/// "Suggested for you": the server's list stays authoritative whenever it has
/// one; offline the same scorer runs locally (shared interests, shared My-day
/// sessions, complementary work type — max 3, never speakers, hidden profiles,
/// contacts already met or anyone with an open meeting).

final class RecommendationsProvider
    extends
        $FunctionalProvider<
          List<Recommendation>,
          List<Recommendation>,
          List<Recommendation>
        >
    with $Provider<List<Recommendation>> {
  /// "Suggested for you": the server's list stays authoritative whenever it has
  /// one; offline the same scorer runs locally (shared interests, shared My-day
  /// sessions, complementary work type — max 3, never speakers, hidden profiles,
  /// contacts already met or anyone with an open meeting).
  RecommendationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recommendationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recommendationsHash();

  @$internal
  @override
  $ProviderElement<List<Recommendation>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<Recommendation> create(Ref ref) {
    return recommendations(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Recommendation> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Recommendation>>(value),
    );
  }
}

String _$recommendationsHash() => r'96daa3db6af31a5fa4518ca1508c261b7773115b';
