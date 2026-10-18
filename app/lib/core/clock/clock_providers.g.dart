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

/// The current instant as a plain value (the stream's latest tick, else the
/// clock itself), for live / past / next-up state.

@ProviderFor(eventNow)
final eventNowProvider = EventNowProvider._();

/// The current instant as a plain value (the stream's latest tick, else the
/// clock itself), for live / past / next-up state.

final class EventNowProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// The current instant as a plain value (the stream's latest tick, else the
  /// clock itself), for live / past / next-up state.
  EventNowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventNowProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventNowHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return eventNow(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$eventNowHash() => r'c430eb02002bcadf734c4b846f8f78d93a70c166';

/// `"09:28"` on the event clock, or `"24:00"` once the event day is over.

@ProviderFor(nowLabel)
final nowLabelProvider = NowLabelProvider._();

/// `"09:28"` on the event clock, or `"24:00"` once the event day is over.

final class NowLabelProvider extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// `"09:28"` on the event clock, or `"24:00"` once the event day is over.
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

String _$nowLabelHash() => r'ee0bb5da3704ec811798f5805cd8f83c27663961';

/// True from midnight after the event day (post-event states: NPS prompt,
/// recordings, "after the event" copy).

@ProviderFor(isAfterEvent)
final isAfterEventProvider = IsAfterEventProvider._();

/// True from midnight after the event day (post-event states: NPS prompt,
/// recordings, "after the event" copy).

final class IsAfterEventProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// True from midnight after the event day (post-event states: NPS prompt,
  /// recordings, "after the event" copy).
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

String _$isAfterEventHash() => r'435b51f28c7d8940f4d7f3a1444e519592256b89';
