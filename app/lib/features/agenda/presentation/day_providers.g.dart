// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// My day entries with clash flags. Subtitles are localised by the widgets.

@ProviderFor(dayItems)
final dayItemsProvider = DayItemsProvider._();

/// My day entries with clash flags. Subtitles are localised by the widgets.

final class DayItemsProvider
    extends $FunctionalProvider<List<DayItem>, List<DayItem>, List<DayItem>>
    with $Provider<List<DayItem>> {
  /// My day entries with clash flags. Subtitles are localised by the widgets.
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

String _$dayItemsHash() => r'b0443c768592a6aef800c6bc1fafef0c9cf59a3d';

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
    r'44e4372ec9d612560ea78a3aa8edcdb59eebce6e';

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

String _$nextUpSessionHash() => r'1f0b4dc7f5465faa56c7637d9799d76edc10dfb5';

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

String _$liveSessionsHash() => r'72fe504c83eec751afec6ce960bd4028748de465';
