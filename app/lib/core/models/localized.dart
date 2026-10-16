/// `{en, da}` text as the content API delivers it. Kept as a map so a cached
/// document can be re-rendered when the UI language changes without a refetch.
typedef LText = Map<String, String>;

/// Reads a localized value: a `{en, da}` object, or a plain string (both languages).
LText ltext(Object? value) {
  if (value is String) return {'en': value};
  if (value is Map) {
    return {for (final e in value.entries) if (e.value is String) e.key as String: e.value as String};
  }
  return const {};
}

extension LTextPick on LText {
  /// [lang] → `en` → any value → empty.
  String pick(String lang) => this[lang] ?? this['en'] ?? values.firstOrNull ?? '';

  bool get isBlank => values.every((v) => v.trim().isEmpty);
}
