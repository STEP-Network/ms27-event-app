// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_text.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `content/app_texts`: the strings an organiser can change during the event
/// without a store release. Null until the document has synced (or if it was
/// never published).

@ProviderFor(appTextsDoc)
final appTextsDocProvider = AppTextsDocProvider._();

/// `content/app_texts`: the strings an organiser can change during the event
/// without a store release. Null until the document has synced (or if it was
/// never published).

final class AppTextsDocProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, Object?>?>,
          Map<String, Object?>?,
          Stream<Map<String, Object?>?>
        >
    with
        $FutureModifier<Map<String, Object?>?>,
        $StreamProvider<Map<String, Object?>?> {
  /// `content/app_texts`: the strings an organiser can change during the event
  /// without a store release. Null until the document has synced (or if it was
  /// never published).
  AppTextsDocProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appTextsDocProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appTextsDocHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, Object?>?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, Object?>?> create(Ref ref) {
    return appTextsDoc(ref);
  }
}

String _$appTextsDocHash() => r'1d9308dacbc29cb90209cef7ed5cb8f63d6cc979';

/// One string from `content/app_texts`, or [fallback] — always the ARB string —
/// when the document has no readable value for [key].
///
/// [key] is a dotted path into the document (`onboarding.findTicket`), and the
/// leaf is either a plain string or a `{en, da}` map, which is read in the UI
/// language and then in English. An unknown key, a wrong shape, a blank value or
/// an unsynced document all fall back silently: copy the admin has not touched
/// keeps shipping as translated chrome. The documented keys are in
/// `docs/app-texts.md`.

@ProviderFor(appText)
final appTextProvider = AppTextFamily._();

/// One string from `content/app_texts`, or [fallback] — always the ARB string —
/// when the document has no readable value for [key].
///
/// [key] is a dotted path into the document (`onboarding.findTicket`), and the
/// leaf is either a plain string or a `{en, da}` map, which is read in the UI
/// language and then in English. An unknown key, a wrong shape, a blank value or
/// an unsynced document all fall back silently: copy the admin has not touched
/// keeps shipping as translated chrome. The documented keys are in
/// `docs/app-texts.md`.

final class AppTextProvider extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// One string from `content/app_texts`, or [fallback] — always the ARB string —
  /// when the document has no readable value for [key].
  ///
  /// [key] is a dotted path into the document (`onboarding.findTicket`), and the
  /// leaf is either a plain string or a `{en, da}` map, which is read in the UI
  /// language and then in English. An unknown key, a wrong shape, a blank value or
  /// an unsynced document all fall back silently: copy the admin has not touched
  /// keeps shipping as translated chrome. The documented keys are in
  /// `docs/app-texts.md`.
  AppTextProvider._({
    required AppTextFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'appTextProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$appTextHash();

  @override
  String toString() {
    return r'appTextProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    final argument = this.argument as (String, String);
    return appText(ref, argument.$1, argument.$2);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AppTextProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$appTextHash() => r'0393c7ab9a6d815c774774b565f03813a1d26fd6';

/// One string from `content/app_texts`, or [fallback] — always the ARB string —
/// when the document has no readable value for [key].
///
/// [key] is a dotted path into the document (`onboarding.findTicket`), and the
/// leaf is either a plain string or a `{en, da}` map, which is read in the UI
/// language and then in English. An unknown key, a wrong shape, a blank value or
/// an unsynced document all fall back silently: copy the admin has not touched
/// keeps shipping as translated chrome. The documented keys are in
/// `docs/app-texts.md`.

final class AppTextFamily extends $Family
    with $FunctionalFamilyOverride<String, (String, String)> {
  AppTextFamily._()
    : super(
        retry: null,
        name: r'appTextProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One string from `content/app_texts`, or [fallback] — always the ARB string —
  /// when the document has no readable value for [key].
  ///
  /// [key] is a dotted path into the document (`onboarding.findTicket`), and the
  /// leaf is either a plain string or a `{en, da}` map, which is read in the UI
  /// language and then in English. An unknown key, a wrong shape, a blank value or
  /// an unsynced document all fall back silently: copy the admin has not touched
  /// keeps shipping as translated chrome. The documented keys are in
  /// `docs/app-texts.md`.

  AppTextProvider call(String key, String fallback) =>
      AppTextProvider._(argument: (key, fallback), from: this);

  @override
  String toString() => r'appTextProvider';
}
