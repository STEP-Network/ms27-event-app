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

String _$meetingRepositoryHash() => r'ca335e9ce68e744f36b359499f85f02632b4c4b5';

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
