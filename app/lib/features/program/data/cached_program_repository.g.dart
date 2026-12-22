// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_program_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cachedProgramRepository)
final cachedProgramRepositoryProvider = CachedProgramRepositoryProvider._();

final class CachedProgramRepositoryProvider
    extends
        $FunctionalProvider<
          CachedProgramRepository,
          CachedProgramRepository,
          CachedProgramRepository
        >
    with $Provider<CachedProgramRepository> {
  CachedProgramRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cachedProgramRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cachedProgramRepositoryHash();

  @$internal
  @override
  $ProviderElement<CachedProgramRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CachedProgramRepository create(Ref ref) {
    return cachedProgramRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CachedProgramRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CachedProgramRepository>(value),
    );
  }
}

String _$cachedProgramRepositoryHash() =>
    r'e8ac69435306d41c46991b5e698a4f897bd34592';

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

String _$programRepositoryHash() => r'33249c918c45dbd2eef58483259e5c45e45855b8';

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

/// Programme speakers by id — bio and photo for the person screen's speaker
/// view (2026-12-22). Synced with the programme, cached in Drift.

@ProviderFor(speakerInfos)
final speakerInfosProvider = SpeakerInfosProvider._();

/// Programme speakers by id — bio and photo for the person screen's speaker
/// view (2026-12-22). Synced with the programme, cached in Drift.

final class SpeakerInfosProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, SpeakerInfo>>,
          Map<String, SpeakerInfo>,
          Stream<Map<String, SpeakerInfo>>
        >
    with
        $FutureModifier<Map<String, SpeakerInfo>>,
        $StreamProvider<Map<String, SpeakerInfo>> {
  /// Programme speakers by id — bio and photo for the person screen's speaker
  /// view (2026-12-22). Synced with the programme, cached in Drift.
  SpeakerInfosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'speakerInfosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$speakerInfosHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, SpeakerInfo>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, SpeakerInfo>> create(Ref ref) {
    return speakerInfos(ref);
  }
}

String _$speakerInfosHash() => r'6d21a7ff3a6a29ac97bd195d15ee16ee01d92fea';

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

/// Refreshes one masterclass's seat state when its screen opens.

@ProviderFor(availabilityRefresh)
final availabilityRefreshProvider = AvailabilityRefreshFamily._();

/// Refreshes one masterclass's seat state when its screen opens.

final class AvailabilityRefreshProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Refreshes one masterclass's seat state when its screen opens.
  AvailabilityRefreshProvider._({
    required AvailabilityRefreshFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'availabilityRefreshProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$availabilityRefreshHash();

  @override
  String toString() {
    return r'availabilityRefreshProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as String;
    return availabilityRefresh(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AvailabilityRefreshProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$availabilityRefreshHash() =>
    r'15913dafe4369c4ca2ea9dcaf3820cd23a7dc403';

/// Refreshes one masterclass's seat state when its screen opens.

final class AvailabilityRefreshFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, String> {
  AvailabilityRefreshFamily._()
    : super(
        retry: null,
        name: r'availabilityRefreshProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Refreshes one masterclass's seat state when its screen opens.

  AvailabilityRefreshProvider call(String sessionId) =>
      AvailabilityRefreshProvider._(argument: sessionId, from: this);

  @override
  String toString() => r'availabilityRefreshProvider';
}
