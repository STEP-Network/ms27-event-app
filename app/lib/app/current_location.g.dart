// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_location.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The router's current location as a provider, for screens that stay mounted in
/// the tab stack but need to know when they are actually on screen (the ticket's
/// brightness boost).

@ProviderFor(CurrentLocation)
final currentLocationProvider = CurrentLocationProvider._();

/// The router's current location as a provider, for screens that stay mounted in
/// the tab stack but need to know when they are actually on screen (the ticket's
/// brightness boost).
final class CurrentLocationProvider
    extends $NotifierProvider<CurrentLocation, String> {
  /// The router's current location as a provider, for screens that stay mounted in
  /// the tab stack but need to know when they are actually on screen (the ticket's
  /// brightness boost).
  CurrentLocationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentLocationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentLocationHash();

  @$internal
  @override
  CurrentLocation create() => CurrentLocation();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$currentLocationHash() => r'75da8d8f79c73fc7e36353de10eceeb953d0b588';

/// The router's current location as a provider, for screens that stay mounted in
/// the tab stack but need to know when they are actually on screen (the ticket's
/// brightness boost).

abstract class _$CurrentLocation extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
