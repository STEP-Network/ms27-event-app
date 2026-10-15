// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_program_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(programRepository)
final programRepositoryProvider = ProgramRepositoryProvider._();

final class ProgramRepositoryProvider
    extends
        $FunctionalProvider<
          ProgramRepository,
          ProgramRepository,
          ProgramRepository
        >
    with $Provider<ProgramRepository> {
  ProgramRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'programRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$programRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProgramRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProgramRepository create(Ref ref) {
    return programRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProgramRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProgramRepository>(value),
    );
  }
}

String _$programRepositoryHash() => r'2922f1f71c3497adaa8343e7bd65f56946738fc2';

@ProviderFor(sessions)
final sessionsProvider = SessionsProvider._();

final class SessionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Session>>,
          List<Session>,
          Stream<List<Session>>
        >
    with $FutureModifier<List<Session>>, $StreamProvider<List<Session>> {
  SessionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionsHash();

  @$internal
  @override
  $StreamProviderElement<List<Session>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Session>> create(Ref ref) {
    return sessions(ref);
  }
}

String _$sessionsHash() => r'e515ab2651f8cd5d8431d69e110ff46adbffa2c9';

/// One session from the cached list (no extra query; the list is already streamed).

@ProviderFor(sessionById)
final sessionByIdProvider = SessionByIdFamily._();

/// One session from the cached list (no extra query; the list is already streamed).

final class SessionByIdProvider
    extends $FunctionalProvider<Session?, Session?, Session?>
    with $Provider<Session?> {
  /// One session from the cached list (no extra query; the list is already streamed).
  SessionByIdProvider._({
    required SessionByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'sessionByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sessionByIdHash();

  @override
  String toString() {
    return r'sessionByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Session?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Session? create(Ref ref) {
    final argument = this.argument as String;
    return sessionById(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Session? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Session?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SessionByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sessionByIdHash() => r'4392c9cf12d95a2520f1a42d882450366ede64e1';

/// One session from the cached list (no extra query; the list is already streamed).

final class SessionByIdFamily extends $Family
    with $FunctionalFamilyOverride<Session?, String> {
  SessionByIdFamily._()
    : super(
        retry: null,
        name: r'sessionByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One session from the cached list (no extra query; the list is already streamed).

  SessionByIdProvider call(String id) =>
      SessionByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'sessionByIdProvider';
}

@ProviderFor(availability)
final availabilityProvider = AvailabilityProvider._();

final class AvailabilityProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, MasterclassAvailability>>,
          Map<String, MasterclassAvailability>,
          Stream<Map<String, MasterclassAvailability>>
        >
    with
        $FutureModifier<Map<String, MasterclassAvailability>>,
        $StreamProvider<Map<String, MasterclassAvailability>> {
  AvailabilityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'availabilityProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$availabilityHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, MasterclassAvailability>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, MasterclassAvailability>> create(Ref ref) {
    return availability(ref);
  }
}

String _$availabilityHash() => r'47e75a9561f78538ee3e1e11ceb8a0145982c9da';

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

String _$peopleHash() => r'58b215ecc5cc52da06429992176a7cf7be5c1e0a';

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
