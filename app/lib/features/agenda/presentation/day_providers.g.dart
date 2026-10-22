// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// My day entries with clash flags.
///
/// The subtitles are built here, in the UI language, because they are what a
/// reminder reads out ("Viper, 1st floor", "Meeting, lounge A") — leaving
/// them empty made every reminder body fall back to the time range.

@ProviderFor(dayItems)
final dayItemsProvider = DayItemsProvider._();

/// My day entries with clash flags.
///
/// The subtitles are built here, in the UI language, because they are what a
/// reminder reads out ("Viper, 1st floor", "Meeting, lounge A") — leaving
/// them empty made every reminder body fall back to the time range.

final class DayItemsProvider
    extends $FunctionalProvider<List<DayItem>, List<DayItem>, List<DayItem>>
    with $Provider<List<DayItem>> {
  /// My day entries with clash flags.
  ///
  /// The subtitles are built here, in the UI language, because they are what a
  /// reminder reads out ("Viper, 1st floor", "Meeting, lounge A") — leaving
  /// them empty made every reminder body fall back to the time range.
  DayItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dayItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dayItemsHash();

  @$internal
  @override
  $ProviderElement<List<DayItem>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<DayItem> create(Ref ref) {
    return dayItems(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<DayItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<DayItem>>(value),
    );
  }
}

String _$dayItemsHash() => r'b80bc599e369f8a7f9aaf5fc5ead9a2d3c5b7280';

/// Day items overlapping [sessionId]'s slot, excluding itself.

@ProviderFor(overlapsForSession)
final overlapsForSessionProvider = OverlapsForSessionFamily._();

/// Day items overlapping [sessionId]'s slot, excluding itself.

final class OverlapsForSessionProvider
    extends $FunctionalProvider<List<DayItem>, List<DayItem>, List<DayItem>>
    with $Provider<List<DayItem>> {
  /// Day items overlapping [sessionId]'s slot, excluding itself.
  OverlapsForSessionProvider._({
    required OverlapsForSessionFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'overlapsForSessionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$overlapsForSessionHash();

  @override
  String toString() {
    return r'overlapsForSessionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<DayItem>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<DayItem> create(Ref ref) {
    final argument = this.argument as String;
    return overlapsForSession(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<DayItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<DayItem>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OverlapsForSessionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$overlapsForSessionHash() =>
    r'471cff296f22036c93c13b4edcde28e5187c35ae';

/// Day items overlapping [sessionId]'s slot, excluding itself.

final class OverlapsForSessionFamily extends $Family
    with $FunctionalFamilyOverride<List<DayItem>, String> {
  OverlapsForSessionFamily._()
    : super(
        retry: null,
        name: r'overlapsForSessionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Day items overlapping [sessionId]'s slot, excluding itself.

  OverlapsForSessionProvider call(String sessionId) =>
      OverlapsForSessionProvider._(argument: sessionId, from: this);

  @override
  String toString() => r'overlapsForSessionProvider';
}

@ProviderFor(nextUpSession)
final nextUpSessionProvider = NextUpSessionProvider._();

final class NextUpSessionProvider
    extends $FunctionalProvider<Session?, Session?, Session?>
    with $Provider<Session?> {
  NextUpSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nextUpSessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nextUpSessionHash();

  @$internal
  @override
  $ProviderElement<Session?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Session? create(Ref ref) {
    return nextUpSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Session? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Session?>(value),
    );
  }
}

String _$nextUpSessionHash() => r'44ea0effb8bcd7cb5fe9f84fa3161ae6511a64c8';

@ProviderFor(liveSessions)
final liveSessionsProvider = LiveSessionsProvider._();

final class LiveSessionsProvider
    extends $FunctionalProvider<List<Session>, List<Session>, List<Session>>
    with $Provider<List<Session>> {
  LiveSessionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'liveSessionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$liveSessionsHash();

  @$internal
  @override
  $ProviderElement<List<Session>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Session> create(Ref ref) {
    return liveSessions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Session> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Session>>(value),
    );
  }
}

String _$liveSessionsHash() => r'e2a91102cc385d5cda68f707c86c4acb337a70bf';
