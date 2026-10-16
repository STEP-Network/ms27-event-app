import 'package:freezed_annotation/freezed_annotation.dart';

part 'kit.freezed.dart';
part 'kit.g.dart';

/// One LinkedIn share-kit image variant (`{id, k, h, s, label}` / API
/// `{variant, kicker, headline, subtitle, label, colours}`). [gradient] and
/// [accent] come from the template's `colours` when the portal sends them.
@freezed
abstract class KitVariant with _$KitVariant {
  const factory KitVariant({
    @Default('') String id,
    required String kicker,
    required String headline,
    required String subtitle,
    required String label,
    @Default(<String>[]) List<String> gradient,
    String? accent,
  }) = _KitVariant;

  factory KitVariant.fromJson(Map<String, Object?> json) => _$KitVariantFromJson(json);

  factory KitVariant.fromPrototypeJson(Map<String, Object?> j, {int index = 0}) => KitVariant(
    id: (j['id'] as String?) ?? defaultIds[index % defaultIds.length],
    kicker: j['k']! as String,
    headline: j['h']! as String,
    subtitle: j['s']! as String,
    label: j['label']! as String,
  );

  /// Variant slugs in prototype order (`ShareTemplate.variant` on the API).
  static const defaultIds = ['classic', 'see_you', 'lets_meet', 'topics', 'find_me'];
}

/// Share-kit copy for one language. [defaults] hold the placeholder fallbacks and
/// place phrases the prototype hard-coded (`THE BIG DEBATE`, `Main Stage, Hall A`…).
@freezed
abstract class KitLanguage with _$KitLanguage {
  const KitLanguage._();

  const factory KitLanguage({
    required String date,
    required String venue,
    required List<KitVariant> variants,
    required List<String> posts,
    @Default(<String, String>{}) Map<String, String> defaults,
  }) = _KitLanguage;

  factory KitLanguage.fromJson(Map<String, Object?> json) => _$KitLanguageFromJson(json);

  factory KitLanguage.fromPrototypeJson(Map<String, Object?> j) => KitLanguage(
    date: j['date']! as String,
    venue: j['venue']! as String,
    variants: [for (final (i, v) in (j['v']! as List).indexed) KitVariant.fromPrototypeJson(v as Map<String, Object?>, index: i)],
    posts: (j['post']! as List).cast<String>(),
    defaults: ((j['defaults'] as Map?) ?? const {}).cast<String, String>(),
  );

  String fallback(String key, String otherwise) => defaults[key] ?? otherwise;
}

@freezed
abstract class KitTemplates with _$KitTemplates {
  const KitTemplates._();

  const factory KitTemplates({
    required KitLanguage en,
    required KitLanguage da,
    @Default(<List<String>>[]) List<List<String>> gradients,
    @Default(<String>[]) List<String> accents,
    @Default('') String defaultSessionId,
    @Default(0) int version,
  }) = _KitTemplates;

  factory KitTemplates.fromJson(Map<String, Object?> json) => _$KitTemplatesFromJson(json);

  KitLanguage of(String lang) => lang == 'da' ? da : en;

  /// Gradient stops for variant [i]: the template's own colours, else the seed's.
  List<String> gradientFor(int i, KitVariant v) =>
      v.gradient.length >= 2 ? v.gradient : (gradients.isEmpty ? const ['#1E5AC8', '#5B4DB8', '#A069B4'] : gradients[i % gradients.length]);

  String accentFor(int i, KitVariant v) => v.accent ?? (accents.isEmpty ? '#F8C9DF' : accents[i % accents.length]);

  /// `GET /share-templates` rows `{variant, lang, label, kicker, headline,
  /// subtitle, postText, colours, sortOrder}` over [base] (date, venue, defaults
  /// and the seed colours stay from the bundle until the API carries them).
  factory KitTemplates.fromShareTemplates(List<Object?> rows, {KitTemplates? base, int version = 0}) {
    KitLanguage lang(String code, KitLanguage? fallback) {
      final mine = [for (final r in rows) if ((r! as Map)['lang'] == code) r as Map<String, Object?>]
        ..sort((a, b) => ((a['sortOrder'] as num?) ?? 0).compareTo((b['sortOrder'] as num?) ?? 0));
      if (mine.isEmpty && fallback != null) return fallback;
      return KitLanguage(
        date: fallback?.date ?? '',
        venue: fallback?.venue ?? '',
        defaults: fallback?.defaults ?? const {},
        variants: [
          for (final r in mine)
            KitVariant(
              id: (r['variant'] as String?) ?? '',
              kicker: (r['kicker'] as String?) ?? '',
              headline: (r['headline'] as String?) ?? '',
              subtitle: (r['subtitle'] as String?) ?? '',
              label: (r['label'] as String?) ?? '',
              gradient: _gradientOf(r['colours']),
              accent: r['colours'] is Map ? (r['colours']! as Map)['accent'] as String? : null,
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
      defaultSessionId: base?.defaultSessionId ?? '',
      version: version,
    );
  }

  /// `colours: {from, mid, to, accent}` or `{gradient: [...]}`.
  static List<String> _gradientOf(Object? colours) {
    if (colours is! Map) return const [];
    if (colours['gradient'] is List) return (colours['gradient']! as List).cast<String>();
    return [for (final k in const ['from', 'mid', 'to']) if (colours[k] is String) colours[k]! as String];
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
    defaultSessionId: (kit['defaultSession'] as String?) ?? '',
  );
}
