// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prefs.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Non-sensitive preferences (theme, UI state). Overridden in bootstrap with the loaded
/// instance; never holds tokens or identifiers (those live in secure storage).

@ProviderFor(prefs)
final prefsProvider = PrefsProvider._();

/// Non-sensitive preferences (theme, UI state). Overridden in bootstrap with the loaded
/// instance; never holds tokens or identifiers (those live in secure storage).

final class PrefsProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Non-sensitive preferences (theme, UI state). Overridden in bootstrap with the loaded
  /// instance; never holds tokens or identifiers (those live in secure storage).
  PrefsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prefsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prefsHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return prefs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$prefsHash() => r'a8fd46eac54c190de5cc8defd5f13fddf5b0d2bb';
