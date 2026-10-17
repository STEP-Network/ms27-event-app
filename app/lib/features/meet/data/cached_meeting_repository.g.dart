// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_meeting_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(meetingRepository)
final meetingRepositoryProvider = MeetingRepositoryProvider._();

final class MeetingRepositoryProvider
    extends
        $FunctionalProvider<
          MeetingRepository,
          MeetingRepository,
          MeetingRepository
        >
    with $Provider<MeetingRepository> {
  MeetingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingRepositoryHash();

  @$internal
  @override
  $ProviderElement<MeetingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MeetingRepository create(Ref ref) {
    return meetingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MeetingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MeetingRepository>(value),
    );
  }
}

String _$meetingRepositoryHash() => r'f8ca7873db8d46b6b48d338633816d8b76e83efd';

@ProviderFor(meetings)
final meetingsProvider = MeetingsProvider._();

final class MeetingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Meeting>>,
          List<Meeting>,
          Stream<List<Meeting>>
        >
    with $FutureModifier<List<Meeting>>, $StreamProvider<List<Meeting>> {
  MeetingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingsHash();

  @$internal
  @override
  $StreamProviderElement<List<Meeting>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Meeting>> create(Ref ref) {
    return meetings(ref);
  }
}

String _$meetingsHash() => r'92a643512dc433f699ea33ec5725409a6848aabb';

@ProviderFor(meetingFailures)
final meetingFailuresProvider = MeetingFailuresProvider._();

final class MeetingFailuresProvider
    extends
        $FunctionalProvider<
          AsyncValue<MeetingFailure>,
          MeetingFailure,
          Stream<MeetingFailure>
        >
    with $FutureModifier<MeetingFailure>, $StreamProvider<MeetingFailure> {
  MeetingFailuresProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingFailuresProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingFailuresHash();

  @$internal
  @override
  $StreamProviderElement<MeetingFailure> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MeetingFailure> create(Ref ref) {
    return meetingFailures(ref);
  }
}

String _$meetingFailuresHash() => r'8369f3d14d63cd6486669e0320e366ace707b6d1';

/// Open meetings keyed by the other person (prototype `st.meet[pid]`).

@ProviderFor(meetingByPerson)
final meetingByPersonProvider = MeetingByPersonProvider._();

/// Open meetings keyed by the other person (prototype `st.meet[pid]`).

final class MeetingByPersonProvider
    extends
        $FunctionalProvider<
          Map<String, Meeting>,
          Map<String, Meeting>,
          Map<String, Meeting>
        >
    with $Provider<Map<String, Meeting>> {
  /// Open meetings keyed by the other person (prototype `st.meet[pid]`).
  MeetingByPersonProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingByPersonProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingByPersonHash();

  @$internal
  @override
  $ProviderElement<Map<String, Meeting>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, Meeting> create(Ref ref) {
    return meetingByPerson(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, Meeting> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, Meeting>>(value),
    );
  }
}

String _$meetingByPersonHash() => r'4cc32fc25dbcf4cd238c6c64eaf3804d1335fad1';

/// Meeting locations: the server's list, else the seed's.

@ProviderFor(meetingLocations)
final meetingLocationsProvider = MeetingLocationsProvider._();

/// Meeting locations: the server's list, else the seed's.

final class MeetingLocationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MeetingLocation>>,
          List<MeetingLocation>,
          Stream<List<MeetingLocation>>
        >
    with
        $FutureModifier<List<MeetingLocation>>,
        $StreamProvider<List<MeetingLocation>> {
  /// Meeting locations: the server's list, else the seed's.
  MeetingLocationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingLocationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingLocationsHash();

  @$internal
  @override
  $StreamProviderElement<List<MeetingLocation>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MeetingLocation>> create(Ref ref) {
    return meetingLocations(ref);
  }
}

String _$meetingLocationsHash() => r'dd70185de3ea9d7f2486d3a08b844e87da06e8a1';

/// The server's locations until cached, else the seed's from the lists document.

@ProviderFor(locationsOrSeed)
final locationsOrSeedProvider = LocationsOrSeedProvider._();

/// The server's locations until cached, else the seed's from the lists document.

final class LocationsOrSeedProvider
    extends
        $FunctionalProvider<
          List<MeetingLocation>,
          List<MeetingLocation>,
          List<MeetingLocation>
        >
    with $Provider<List<MeetingLocation>> {
  /// The server's locations until cached, else the seed's from the lists document.
  LocationsOrSeedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationsOrSeedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationsOrSeedHash();

  @$internal
  @override
  $ProviderElement<List<MeetingLocation>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<MeetingLocation> create(Ref ref) {
    return locationsOrSeed(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MeetingLocation> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MeetingLocation>>(value),
    );
  }
}

String _$locationsOrSeedHash() => r'4273893a14e3d557d2df036d9d23a1d697612b09';
