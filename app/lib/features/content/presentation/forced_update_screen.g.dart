// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forced_update_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// True when `feature_flags.minAppVersion[platform]` is newer than the
/// installed version. Unknown / unparseable values never block the app.

@ProviderFor(forcedUpdateRequired)
final forcedUpdateRequiredProvider = ForcedUpdateRequiredProvider._();

/// True when `feature_flags.minAppVersion[platform]` is newer than the
/// installed version. Unknown / unparseable values never block the app.

final class ForcedUpdateRequiredProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// True when `feature_flags.minAppVersion[platform]` is newer than the
  /// installed version. Unknown / unparseable values never block the app.
  ForcedUpdateRequiredProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forcedUpdateRequiredProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forcedUpdateRequiredHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return forcedUpdateRequired(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$forcedUpdateRequiredHash() =>
    r'dd35dd91c8162dabf4b6303dfe4eadb6ec82997e';
