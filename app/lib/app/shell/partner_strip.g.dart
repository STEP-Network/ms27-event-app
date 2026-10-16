// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partner_strip.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Position in the weighted rotation of partner slides. Kept alive so it
/// survives navigation; rotation pauses while the app is in the background and
/// is off entirely when the platform asks for reduced motion. An impression is
/// counted once a slide has been on screen for a second.

@ProviderFor(PartnerStripController)
final partnerStripControllerProvider = PartnerStripControllerProvider._();

/// Position in the weighted rotation of partner slides. Kept alive so it
/// survives navigation; rotation pauses while the app is in the background and
/// is off entirely when the platform asks for reduced motion. An impression is
/// counted once a slide has been on screen for a second.
final class PartnerStripControllerProvider
    extends $NotifierProvider<PartnerStripController, int> {
  /// Position in the weighted rotation of partner slides. Kept alive so it
  /// survives navigation; rotation pauses while the app is in the background and
  /// is off entirely when the platform asks for reduced motion. An impression is
  /// counted once a slide has been on screen for a second.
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
    r'424b08292729f70689d188aa309b15168c426477';

/// Position in the weighted rotation of partner slides. Kept alive so it
/// survives navigation; rotation pauses while the app is in the background and
/// is off entirely when the platform asks for reduced motion. An impression is
/// counted once a slide has been on screen for a second.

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
