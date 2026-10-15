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
