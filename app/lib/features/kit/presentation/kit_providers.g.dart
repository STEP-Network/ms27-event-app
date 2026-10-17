// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kit_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// EN / Dansk for the kit (prototype `st.kitLang`), persisted independently of
/// the UI language: a Danish user may well post in English.

@ProviderFor(KitLangSetting)
final kitLangSettingProvider = KitLangSettingProvider._();

/// EN / Dansk for the kit (prototype `st.kitLang`), persisted independently of
/// the UI language: a Danish user may well post in English.
final class KitLangSettingProvider
    extends $NotifierProvider<KitLangSetting, String> {
  /// EN / Dansk for the kit (prototype `st.kitLang`), persisted independently of
  /// the UI language: a Danish user may well post in English.
  KitLangSettingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitLangSettingProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitLangSettingHash();

  @$internal
  @override
  KitLangSetting create() => KitLangSetting();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$kitLangSettingHash() => r'698d89bb4e880c81479e401817d25c9111621ea2';

/// EN / Dansk for the kit (prototype `st.kitLang`), persisted independently of
/// the UI language: a Danish user may well post in English.

abstract class _$KitLangSetting extends $Notifier<String> {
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

@ProviderFor(kitPostStore)
final kitPostStoreProvider = KitPostStoreProvider._();

final class KitPostStoreProvider
    extends $FunctionalProvider<KitPostStore, KitPostStore, KitPostStore>
    with $Provider<KitPostStore> {
  KitPostStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitPostStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitPostStoreHash();

  @$internal
  @override
  $ProviderElement<KitPostStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KitPostStore create(Ref ref) {
    return kitPostStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KitPostStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KitPostStore>(value),
    );
  }
}

String _$kitPostStoreHash() => r'5c136f360a2370e6c714f35248ba776167c78def';

/// The five variants for the current language, profile, interests and session.

@ProviderFor(kitPlan)
final kitPlanProvider = KitPlanProvider._();

/// The five variants for the current language, profile, interests and session.

final class KitPlanProvider
    extends $FunctionalProvider<KitPlan?, KitPlan?, KitPlan?>
    with $Provider<KitPlan?> {
  /// The five variants for the current language, profile, interests and session.
  KitPlanProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitPlanProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitPlanHash();

  @$internal
  @override
  $ProviderElement<KitPlan?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KitPlan? create(Ref ref) {
    return kitPlan(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KitPlan? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KitPlan?>(value),
    );
  }
}

String _$kitPlanHash() => r'7b1909b5268ecea35edd5075710c84c7b9c5eae0';

@ProviderFor(kitAssets)
final kitAssetsProvider = KitAssetsProvider._();

final class KitAssetsProvider
    extends
        $FunctionalProvider<
          AsyncValue<KitAssets>,
          KitAssets,
          FutureOr<KitAssets>
        >
    with $FutureModifier<KitAssets>, $FutureProvider<KitAssets> {
  KitAssetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitAssetsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitAssetsHash();

  @$internal
  @override
  $FutureProviderElement<KitAssets> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<KitAssets> create(Ref ref) {
    return kitAssets(ref);
  }
}

String _$kitAssetsHash() => r'167f0328be834d059ca9b3d9d66caeb85757f68a';

/// Keeps the last few rendered images alive (≈3 MB each) and lets older ones go.

@ProviderFor(KitImageCache)
final kitImageCacheProvider = KitImageCacheProvider._();

/// Keeps the last few rendered images alive (≈3 MB each) and lets older ones go.
final class KitImageCacheProvider
    extends $NotifierProvider<KitImageCache, int> {
  /// Keeps the last few rendered images alive (≈3 MB each) and lets older ones go.
  KitImageCacheProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitImageCacheProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitImageCacheHash();

  @$internal
  @override
  KitImageCache create() => KitImageCache();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$kitImageCacheHash() => r'8e70b47591c87904952a2f0ddcfcac4b4d836bf7';

/// Keeps the last few rendered images alive (≈3 MB each) and lets older ones go.

abstract class _$KitImageCache extends $Notifier<int> {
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

/// Renders (once) the image for a spec; the photo is loaded from whatever source
/// the profile points at, and a photo that fails to load falls back to initials.

@ProviderFor(kitImage)
final kitImageProvider = KitImageFamily._();

/// Renders (once) the image for a spec; the photo is loaded from whatever source
/// the profile points at, and a photo that fails to load falls back to initials.

final class KitImageProvider
    extends
        $FunctionalProvider<AsyncValue<ui.Image>, ui.Image, FutureOr<ui.Image>>
    with $FutureModifier<ui.Image>, $FutureProvider<ui.Image> {
  /// Renders (once) the image for a spec; the photo is loaded from whatever source
  /// the profile points at, and a photo that fails to load falls back to initials.
  KitImageProvider._({
    required KitImageFamily super.from,
    required KitRenderSpec super.argument,
  }) : super(
         retry: null,
         name: r'kitImageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$kitImageHash();

  @override
  String toString() {
    return r'kitImageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ui.Image> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ui.Image> create(Ref ref) {
    final argument = this.argument as KitRenderSpec;
    return kitImage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is KitImageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$kitImageHash() => r'6691848915e1bb99927c6e1ba48a83390b34afec';

/// Renders (once) the image for a spec; the photo is loaded from whatever source
/// the profile points at, and a photo that fails to load falls back to initials.

final class KitImageFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ui.Image>, KitRenderSpec> {
  KitImageFamily._()
    : super(
        retry: null,
        name: r'kitImageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Renders (once) the image for a spec; the photo is loaded from whatever source
  /// the profile points at, and a photo that fails to load falls back to initials.

  KitImageProvider call(KitRenderSpec spec) =>
      KitImageProvider._(argument: spec, from: this);

  @override
  String toString() => r'kitImageProvider';
}
