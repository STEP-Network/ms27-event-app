// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meet_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MeetFilterController)
final meetFilterControllerProvider = MeetFilterControllerProvider._();

final class MeetFilterControllerProvider
    extends $NotifierProvider<MeetFilterController, MeetFilter> {
  MeetFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetFilterControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetFilterControllerHash();

  @$internal
  @override
  MeetFilterController create() => MeetFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MeetFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MeetFilter>(value),
    );
  }
}

String _$meetFilterControllerHash() =>
    r'2cdd50cf8e1c83a2f01d1c40829c9c01614a033f';

abstract class _$MeetFilterController extends $Notifier<MeetFilter> {
  MeetFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MeetFilter, MeetFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MeetFilter, MeetFilter>,
              MeetFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Directory rows for the current filter: group first, then name/company.

@ProviderFor(filteredPeople)
final filteredPeopleProvider = FilteredPeopleProvider._();

/// Directory rows for the current filter: group first, then name/company.

final class FilteredPeopleProvider
    extends $FunctionalProvider<List<Person>, List<Person>, List<Person>>
    with $Provider<List<Person>> {
  /// Directory rows for the current filter: group first, then name/company.
  FilteredPeopleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredPeopleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredPeopleHash();

  @$internal
  @override
  $ProviderElement<List<Person>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Person> create(Ref ref) {
    return filteredPeople(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Person> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Person>>(value),
    );
  }
}

String _$filteredPeopleHash() => r'99c3938271b77cc2fd57413eaa30b39c17cffb2d';

/// `event_config.meetingHours` → (from, to, step) in minutes; the plan's
/// defaults 08:00–18:30 / 5 min when unpublished.

@ProviderFor(meetingWindow)
final meetingWindowProvider = MeetingWindowProvider._();

/// `event_config.meetingHours` → (from, to, step) in minutes; the plan's
/// defaults 08:00–18:30 / 5 min when unpublished.

final class MeetingWindowProvider
    extends
        $FunctionalProvider<
          ({int from, int step, int to}),
          ({int from, int step, int to}),
          ({int from, int step, int to})
        >
    with $Provider<({int from, int step, int to})> {
  /// `event_config.meetingHours` → (from, to, step) in minutes; the plan's
  /// defaults 08:00–18:30 / 5 min when unpublished.
  MeetingWindowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'meetingWindowProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$meetingWindowHash();

  @$internal
  @override
  $ProviderElement<({int from, int step, int to})> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ({int from, int step, int to}) create(Ref ref) {
    return meetingWindow(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(({int from, int step, int to}) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<({int from, int step, int to})>(
        value,
      ),
    );
  }
}

String _$meetingWindowHash() => r'e810439418e27e83bcc2e9f08a9c512776992a96';

/// `event_config.suggestedSlots`, else the lists document's slots.

@ProviderFor(suggestedSlots)
final suggestedSlotsProvider = SuggestedSlotsProvider._();

/// `event_config.suggestedSlots`, else the lists document's slots.

final class SuggestedSlotsProvider
    extends $FunctionalProvider<List<int>, List<int>, List<int>>
    with $Provider<List<int>> {
  /// `event_config.suggestedSlots`, else the lists document's slots.
  SuggestedSlotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'suggestedSlotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$suggestedSlotsHash();

  @$internal
  @override
  $ProviderElement<List<int>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<int> create(Ref ref) {
    return suggestedSlots(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<int>>(value),
    );
  }
}

String _$suggestedSlotsHash() => r'1bab2f0fb96ef8d11356b9964bd2fa92b64532a1';
