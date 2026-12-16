// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The editable `content/event_config` document as a model: the event day, zone,
/// doors, meeting window, rating window and reminder lead, each falling back to
/// [EventConfig.fallback] until the document has synced (or if an admin typed
/// something the app cannot read).
///
/// Watching this rebuilds the UI when the document changes. Seeding
/// [EventConfigScope] here keeps the synchronous accessor behind [EventDate] —
/// used by model `fromJson`, pure logic and the mock server — on the same value.

@ProviderFor(eventConfig)
final eventConfigProvider = EventConfigProvider._();

/// The editable `content/event_config` document as a model: the event day, zone,
/// doors, meeting window, rating window and reminder lead, each falling back to
/// [EventConfig.fallback] until the document has synced (or if an admin typed
/// something the app cannot read).
///
/// Watching this rebuilds the UI when the document changes. Seeding
/// [EventConfigScope] here keeps the synchronous accessor behind [EventDate] —
/// used by model `fromJson`, pure logic and the mock server — on the same value.

final class EventConfigProvider
    extends $FunctionalProvider<EventConfig, EventConfig, EventConfig>
    with $Provider<EventConfig> {
  /// The editable `content/event_config` document as a model: the event day, zone,
  /// doors, meeting window, rating window and reminder lead, each falling back to
  /// [EventConfig.fallback] until the document has synced (or if an admin typed
  /// something the app cannot read).
  ///
  /// Watching this rebuilds the UI when the document changes. Seeding
  /// [EventConfigScope] here keeps the synchronous accessor behind [EventDate] —
  /// used by model `fromJson`, pure logic and the mock server — on the same value.
  EventConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventConfigHash();

  @$internal
  @override
  $ProviderElement<EventConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EventConfig create(Ref ref) {
    return eventConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventConfig>(value),
    );
  }
}

String _$eventConfigHash() => r'92efcc6eadc1ee41aefd39dd44d89e9f9dd21623';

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

String _$nowLabelHash() => r'a91c3960768b5b14a232e65063571dc8df27baea';

/// True from midnight after the event day (post-event states: NPS prompt,
/// recordings, "after the event" copy). Moves with `event_config.eventDate`.
///
/// Deliberately NOT `keepAlive`: it watches `eventNow`, which watches the
/// ticking `now` stream, and an immortal provider here would keep that timer
/// running for the life of the process. The one keepAlive caller takes the
/// lint exemption at its own call site instead (`push_service.dart`).

@ProviderFor(isAfterEvent)
final isAfterEventProvider = IsAfterEventProvider._();

/// True from midnight after the event day (post-event states: NPS prompt,
/// recordings, "after the event" copy). Moves with `event_config.eventDate`.
///
/// Deliberately NOT `keepAlive`: it watches `eventNow`, which watches the
/// ticking `now` stream, and an immortal provider here would keep that timer
/// running for the life of the process. The one keepAlive caller takes the
/// lint exemption at its own call site instead (`push_service.dart`).

final class IsAfterEventProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// True from midnight after the event day (post-event states: NPS prompt,
  /// recordings, "after the event" copy). Moves with `event_config.eventDate`.
  ///
  /// Deliberately NOT `keepAlive`: it watches `eventNow`, which watches the
  /// ticking `now` stream, and an immortal provider here would keep that timer
  /// running for the life of the process. The one keepAlive caller takes the
  /// lint exemption at its own call site instead (`push_service.dart`).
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

String _$isAfterEventHash() => r'c0d092f80194ed9b9b35ae7305952151fb177a00';
