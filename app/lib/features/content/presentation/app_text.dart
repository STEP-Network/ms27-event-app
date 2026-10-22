import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/l10n/locale_setting.dart';
import '../../../core/db/daos/content_dao.dart';
import '../data/cached_content_repository.dart';

part 'app_text.g.dart';

/// `content/app_texts`: the strings an organiser can change during the event
/// without a store release. Null until the document has synced (or if it was
/// never published).
@Riverpod(keepAlive: true)
Stream<Map<String, Object?>?> appTextsDoc(Ref ref) => ref.watch(contentRepositoryProvider).watchDoc(ContentKeys.appTexts);

/// One string from `content/app_texts`, or [fallback] — always the ARB string —
/// when the document has no readable value for [key].
///
/// [key] is a dotted path into the document (`onboarding.findTicket`), and the
/// leaf is either a plain string or a `{en, da}` map, which is read in the UI
/// language and then in English. An unknown key, a wrong shape, a blank value or
/// an unsynced document all fall back silently: copy the admin has not touched
/// keeps shipping as translated chrome. The documented keys are in
/// `docs/app-texts.md`.
@riverpod
String appText(Ref ref, String key, String fallback) =>
    resolveAppText(ref.watch(appTextsDocProvider).value, key, ref.watch(uiLanguageCodeProvider)) ?? fallback;

/// The lookup behind `appTextProvider`, pure so it can be unit-tested and
/// reused where there is no `Ref`. Null means "nothing usable published".
String? resolveAppText(Map<String, Object?>? doc, String key, String languageCode) {
  Object? node = doc;
  for (final segment in key.split('.')) {
    if (node is! Map) return null;
    node = node[segment];
  }
  final value = switch (node) {
    final String s => s,
    final Map<Object?, Object?> m => (m[languageCode] ?? m['en']) is String ? (m[languageCode] ?? m['en'])! as String : null,
    _ => null,
  };
  return (value ?? '').trim().isEmpty ? null : value;
}
