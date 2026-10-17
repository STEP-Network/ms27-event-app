import 'dart:ui' show Color;

/// Everything the painter needs for one 1200 × 627 image. Equality is by
/// [cacheKey] so a rendered image is reused until something visible changes.
class KitRenderSpec {
  KitRenderSpec({
    required this.index,
    required this.variantId,
    required this.kicker,
    required this.headline,
    required this.subtitle,
    required this.gradient,
    required this.accent,
    required this.date,
    required this.venue,
    required this.name,
    required this.role,
    this.photoUrl,
    int templateVersion = 0,
    String lang = 'en',
  }) : cacheKey = [
         templateVersion,
         lang,
         index,
         variantId,
         kicker,
         headline,
         subtitle,
         gradient.map((c) => c.toARGB32()).join(','),
         accent.toARGB32(),
         date,
         venue,
         name,
         role,
         photoUrl ?? '',
       ].join('|');

  final int index;
  final String variantId;
  final String kicker;
  final String headline;
  final String subtitle;
  final List<Color> gradient;
  final Color accent;
  final String date;
  final String venue;
  final String name;
  final String role;
  final String? photoUrl;
  final String cacheKey;

  @override
  bool operator ==(Object other) => other is KitRenderSpec && other.cacheKey == cacheKey;

  @override
  int get hashCode => cacheKey.hashCode;
}
