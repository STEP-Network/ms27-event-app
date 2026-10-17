// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkin_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(checkinRepository)
final checkinRepositoryProvider = CheckinRepositoryProvider._();

final class CheckinRepositoryProvider
    extends
        $FunctionalProvider<
          CheckinRepository,
          CheckinRepository,
          CheckinRepository
        >
    with $Provider<CheckinRepository> {
  CheckinRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkinRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkinRepositoryHash();

  @$internal
  @override
  $ProviderElement<CheckinRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CheckinRepository create(Ref ref) {
    return checkinRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CheckinRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CheckinRepository>(value),
    );
  }
}

String _$checkinRepositoryHash() => r'e06b1714d061ff375319b4b20b635fcd6a824721';

/// Stats header; re-read when the screen asks (after each scan).

@ProviderFor(checkinStats)
final checkinStatsProvider = CheckinStatsProvider._();

/// Stats header; re-read when the screen asks (after each scan).

final class CheckinStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<CheckinStats>,
          CheckinStats,
          FutureOr<CheckinStats>
        >
    with $FutureModifier<CheckinStats>, $FutureProvider<CheckinStats> {
  /// Stats header; re-read when the screen asks (after each scan).
  CheckinStatsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkinStatsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkinStatsHash();

  @$internal
  @override
  $FutureProviderElement<CheckinStats> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CheckinStats> create(Ref ref) {
    return checkinStats(ref);
  }
}

String _$checkinStatsHash() => r'b1bea9d58e9134581ff0839ce9534f6ad50a4f0e';
