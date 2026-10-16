import 'package:freezed_annotation/freezed_annotation.dart';

part 'kit.freezed.dart';
part 'kit.g.dart';

/// One LinkedIn share-kit image variant (`{k, h, s, label}`).
@freezed
abstract class KitVariant with _$KitVariant {
  const factory KitVariant({
    required String kicker,
    required String headline,
    required String subtitle,
    required String label,
  }) = _KitVariant;

  factory KitVariant.fromJson(Map<String, Object?> json) => _$KitVariantFromJson(json);

  factory KitVariant.fromPrototypeJson(Map<String, Object?> j) => KitVariant(
    kicker: j['k']! as String,
    headline: j['h']! as String,
    subtitle: j['s']! as String,
    label: j['label']! as String,
  );
}

/// Share-kit copy for one language.
@freezed
abstract class KitLanguage with _$KitLanguage {
  const factory KitLanguage({
    required String date,
    required String venue,
    required List<KitVariant> variants,
    required List<String> posts,
  }) = _KitLanguage;

  factory KitLanguage.fromJson(Map<String, Object?> json) => _$KitLanguageFromJson(json);

  factory KitLanguage.fromPrototypeJson(Map<String, Object?> j) => KitLanguage(
    date: j['date']! as String,
    venue: j['venue']! as String,
    variants: [for (final v in j['v']! as List) KitVariant.fromPrototypeJson(v as Map<String, Object?>)],
    posts: (j['post']! as List).cast<String>(),
  );
}

@freezed
abstract class KitTemplates with _$KitTemplates {
  const factory KitTemplates({
    required KitLanguage en,
    required KitLanguage da,
    @Default(<List<String>>[]) List<List<String>> gradients,
    @Default(<String>[]) List<String> accents,
  }) = _KitTemplates;

  factory KitTemplates.fromJson(Map<String, Object?> json) => _$KitTemplatesFromJson(json);

  /// `GET /share-templates` rows `{variant, lang, label, kicker, headline,
  /// subtitle, postText, sortOrder}` over [base] (date, venue, gradients and
  /// accents stay from the seed until the API carries them).
  factory KitTemplates.fromShareTemplates(List<Object?> rows, {KitTemplates? base}) {
    KitLanguage lang(String code, KitLanguage? fallback) {
      final mine = [for (final r in rows) if ((r! as Map)['lang'] == code) r as Map<String, Object?>]
        ..sort((a, b) => ((a['sortOrder'] as num?) ?? 0).compareTo((b['sortOrder'] as num?) ?? 0));
      if (mine.isEmpty && fallback != null) return fallback;
      return KitLanguage(
        date: fallback?.date ?? '',
        venue: fallback?.venue ?? '',
        variants: [
          for (final r in mine)
            KitVariant(
              kicker: (r['kicker'] as String?) ?? '',
              headline: (r['headline'] as String?) ?? '',
              subtitle: (r['subtitle'] as String?) ?? '',
              label: (r['label'] as String?) ?? '',
            ),
        ],
        posts: [for (final r in mine) (r['postText'] as String?) ?? ''],
      );
    }

    return KitTemplates(
      en: lang('en', base?.en),
      da: lang('da', base?.da),
      gradients: base?.gradients ?? const [],
      accents: base?.accents ?? const [],
    );
  }

  factory KitTemplates.fromPrototypeJson(
    Map<String, Object?> kit, {
    List<Object?> grads = const [],
    List<Object?> acc = const [],
  }) => KitTemplates(
    en: KitLanguage.fromPrototypeJson(kit['en']! as Map<String, Object?>),
    da: KitLanguage.fromPrototypeJson(kit['da']! as Map<String, Object?>),
    gradients: [for (final g in grads) (g! as List).cast<String>()],
    accents: acc.cast<String>(),
  );
}
