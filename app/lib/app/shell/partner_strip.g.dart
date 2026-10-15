// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partner_strip.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Which partner group the strip shows. Kept alive so the position survives
/// navigation; rotation pauses while the app is in the background and is off
/// entirely when the platform asks for reduced motion.

@ProviderFor(PartnerStripController)
final partnerStripControllerProvider = PartnerStripControllerProvider._();

/// Which partner group the strip shows. Kept alive so the position survives
/// navigation; rotation pauses while the app is in the background and is off
/// entirely when the platform asks for reduced motion.
final class PartnerStripControllerProvider
    extends $NotifierProvider<PartnerStripController, int> {
  /// Which partner group the strip shows. Kept alive so the position survives
  /// navigation; rotation pauses while the app is in the background and is off
  /// entirely when the platform asks for reduced motion.
  PartnerStripControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'partnerStripControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$partnerStripControllerHash();

  @$internal
  @override
  PartnerStripController create() => PartnerStripController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$partnerStripControllerHash() =>
    r'a38ef3b98f279bb7ed6162878d15500102b7663d';

/// Which partner group the strip shows. Kept alive so the position survives
/// navigation; rotation pauses while the app is in the background and is off
/// entirely when the platform asks for reduced motion.

abstract class _$PartnerStripController extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
