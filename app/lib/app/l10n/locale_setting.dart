import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/http_program_api.dart';
import '../../core/storage/prefs.dart';

part 'locale_setting.g.dart';

const _key = 'locale';

/// Language setting: `null` follows the phone, otherwise `en` / `da`. Persisted in
/// shared_preferences; the API layer reads the effective code through
/// [uiLanguageCodeProvider] so content arrives in the same language.
@Riverpod(keepAlive: true)
class LocaleSetting extends _$LocaleSetting {
  @override
  Locale? build() {
    final stored = ref.watch(prefsProvider).getString(_key);
    return stored == null || stored.isEmpty ? null : Locale(stored);
  }

  Future<void> set(Locale? locale) async {
    state = locale;
    final prefs = ref.read(prefsProvider);
    if (locale == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, locale.languageCode);
    }
  }
}

/// `da` when the setting or the phone says Danish, otherwise `en`.
@Riverpod(keepAlive: true)
String uiLanguageCode(Ref ref) {
  final chosen = ref.watch(localeSettingProvider)?.languageCode;
  final code = chosen ?? PlatformDispatcher.instance.locale.languageCode;
  return code == 'da' ? 'da' : 'en';
}

/// Adapter handing the current UI language to the HTTP APIs.
class ProviderLocale implements LocaleSource {
  ProviderLocale(this._ref);
  final Ref _ref;

  @override
  String get code => _ref.read(uiLanguageCodeProvider);
}
