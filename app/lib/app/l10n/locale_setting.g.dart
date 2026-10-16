// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locale_setting.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Language setting: `null` follows the phone, otherwise `en` / `da`. Persisted in
/// shared_preferences; the API layer reads the effective code through
/// [uiLanguageCodeProvider] so content arrives in the same language.

@ProviderFor(LocaleSetting)
final localeSettingProvider = LocaleSettingProvider._();

/// Language setting: `null` follows the phone, otherwise `en` / `da`. Persisted in
/// shared_preferences; the API layer reads the effective code through
/// [uiLanguageCodeProvider] so content arrives in the same language.
final class LocaleSettingProvider
    extends $NotifierProvider<LocaleSetting, Locale?> {
  /// Language setting: `null` follows the phone, otherwise `en` / `da`. Persisted in
  /// shared_preferences; the API layer reads the effective code through
  /// [uiLanguageCodeProvider] so content arrives in the same language.
  LocaleSettingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localeSettingProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localeSettingHash();

  @$internal
  @override
  LocaleSetting create() => LocaleSetting();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale?>(value),
    );
  }
}

String _$localeSettingHash() => r'387901bff3199375810136aae020adc85569df7a';

/// Language setting: `null` follows the phone, otherwise `en` / `da`. Persisted in
/// shared_preferences; the API layer reads the effective code through
/// [uiLanguageCodeProvider] so content arrives in the same language.

abstract class _$LocaleSetting extends $Notifier<Locale?> {
  Locale? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Locale?, Locale?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Locale?, Locale?>,
              Locale?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// `da` when the setting or the phone says Danish, otherwise `en`.

@ProviderFor(uiLanguageCode)
final uiLanguageCodeProvider = UiLanguageCodeProvider._();

/// `da` when the setting or the phone says Danish, otherwise `en`.

final class UiLanguageCodeProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// `da` when the setting or the phone says Danish, otherwise `en`.
  UiLanguageCodeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uiLanguageCodeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uiLanguageCodeHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return uiLanguageCode(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$uiLanguageCodeHash() => r'bdbc139f7982710ed8db03a4d01dc1c6e559cb3c';
