// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's clock. Overridable in dev (prototype clock chips), real in prod.

@ProviderFor(eventClock)
final eventClockProvider = EventClockProvider._();

/// The app's clock. Overridable in dev (prototype clock chips), real in prod.

final class EventClockProvider
    extends $FunctionalProvider<EventClock, EventClock, EventClock>
    with $Provider<EventClock> {
  /// The app's clock. Overridable in dev (prototype clock chips), real in prod.
  EventClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventClockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventClockHash();

  @$internal
  @override
  $ProviderElement<EventClock> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EventClock create(Ref ref) {
    return eventClock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventClock value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventClock>(value),
    );
  }
}

String _$eventClockHash() => r'948d6aad0b660912fcf3f5951371c276bd3811ea';

/// Current time: emits now, then every clock tick, and again when the app resumes.

@ProviderFor(now)
final nowProvider = NowProvider._();

/// Current time: emits now, then every clock tick, and again when the app resumes.

final class NowProvider
    extends
        $FunctionalProvider<AsyncValue<DateTime>, DateTime, Stream<DateTime>>
    with $FutureModifier<DateTime>, $StreamProvider<DateTime> {
  /// Current time: emits now, then every clock tick, and again when the app resumes.
  NowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nowProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nowHash();

  @$internal
  @override
  $StreamProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<DateTime> create(Ref ref) {
    return now(ref);
  }
}

String _$nowHash() => r'693413b541d9ef5b945dc445a7ac84ec407d147b';

/// Minutes of the event day for the current time (prototype `nowM()`).

@ProviderFor(nowMinutes)
final nowMinutesProvider = NowMinutesProvider._();

/// Minutes of the event day for the current time (prototype `nowM()`).

final class NowMinutesProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Minutes of the event day for the current time (prototype `nowM()`).
  NowMinutesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nowMinutesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nowMinutesHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return nowMinutes(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$nowMinutesHash() => r'89900873fb6256f6b4c4ee4d8769a801cedb4b35';

/// `"09:28"` for the current event time, or `"24:00"` once the day is over.

@ProviderFor(nowLabel)
final nowLabelProvider = NowLabelProvider._();

/// `"09:28"` for the current event time, or `"24:00"` once the day is over.

final class NowLabelProvider extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// `"09:28"` for the current event time, or `"24:00"` once the day is over.
  NowLabelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nowLabelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nowLabelHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return nowLabel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$nowLabelHash() => r'aba776d20f54d3628c2d7252cdd6d45e918bb832';

@ProviderFor(isAfterEvent)
final isAfterEventProvider = IsAfterEventProvider._();

final class IsAfterEventProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsAfterEventProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isAfterEventProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isAfterEventHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isAfterEvent(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isAfterEventHash() => r'8e63ce25bb29ae3d11a9e76dbcf2a378bdfbe788';
