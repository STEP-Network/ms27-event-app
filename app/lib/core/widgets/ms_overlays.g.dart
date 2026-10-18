// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ms_overlays.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ToastController)
final toastControllerProvider = ToastControllerProvider._();

final class ToastControllerProvider
    extends $NotifierProvider<ToastController, MsToastState?> {
  ToastControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toastControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toastControllerHash();

  @$internal
  @override
  ToastController create() => ToastController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MsToastState? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MsToastState?>(value),
    );
  }
}

String _$toastControllerHash() => r'903a9e152878f2b28ffc4b8f81953627cfaf9deb';

abstract class _$ToastController extends $Notifier<MsToastState?> {
  MsToastState? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MsToastState?, MsToastState?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MsToastState?, MsToastState?>,
              MsToastState?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(BannerController)
final bannerControllerProvider = BannerControllerProvider._();

final class BannerControllerProvider
    extends $NotifierProvider<BannerController, MsBannerState?> {
  BannerControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bannerControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bannerControllerHash();

  @$internal
  @override
  BannerController create() => BannerController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MsBannerState? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MsBannerState?>(value),
    );
  }
}

String _$bannerControllerHash() => r'eceb7b4cc63114ae8b9c9b3f949c45c0481777fc';

abstract class _$BannerController extends $Notifier<MsBannerState?> {
  MsBannerState? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MsBannerState?, MsBannerState?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MsBannerState?, MsBannerState?>,
              MsBannerState?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
