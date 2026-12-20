import 'localized.dart';

/// One sponsor on the Partners screen. [logoDarkUrl] is the dark-coloured logo for
/// light surfaces, [logoLightUrl] the white one for dark surfaces. `assets/…` paths
/// (mock) and `https://…` (portal) are both accepted by the logo widget.
class Partner {
  const Partner({
    required this.id,
    required this.name,
    this.logoDarkUrl,
    this.logoLightUrl,
    this.logoWidth,
    this.logoHeight,
    this.blurb = const {},
    this.url,
    this.standNumber,
    this.mapLocationId,
  });

  final String id;
  final String name;
  final String? logoDarkUrl;
  final String? logoLightUrl;
  final double? logoWidth;
  final double? logoHeight;
  final LText blurb;
  final String? url;
  final String? standNumber;
  final String? mapLocationId;

  bool get hasLogo => logoDarkUrl != null || logoLightUrl != null;

  String? logoFor({required bool dark}) => dark ? (logoLightUrl ?? logoDarkUrl) : (logoDarkUrl ?? logoLightUrl);

  /// Accepts the plan shape (`url`, `standNumber`, `mapLocationId`) and the
  /// OpenAPI row (`websiteUrl`, `standNo`, `mapAreaId`).
  factory Partner.fromJson(Map<String, Object?> j) => Partner(
    id: '${j['id'] ?? j['name']}',
    name: (j['name'] as String?) ?? '',
    logoDarkUrl: _str(j['logoDarkUrl']),
    logoLightUrl: _str(j['logoLightUrl'] ?? j['logoWhiteUrl']),
    logoWidth: (j['logoWidth'] as num?)?.toDouble(),
    logoHeight: (j['logoHeight'] as num?)?.toDouble(),
    blurb: ltext(j['blurb']),
    url: _str(j['url'] ?? j['websiteUrl']),
    standNumber: _str(j['standNumber'] ?? j['standNo']),
    mapLocationId: _str(j['mapLocationId'] ?? j['mapAreaId']),
  );

  static String? _str(Object? v) => v is String && v.trim().isNotEmpty ? v : null;
}

/// "Presented by" / "Main sponsors" / "In collaboration with".
class PartnerTier {
  const PartnerTier({
    required this.id,
    required this.label,
    required this.partners,
    this.layout = 'grid',
    this.placeholderTitle = const {},
    this.placeholderSub = const {},
  });

  final String id;
  final LText label;
  final List<Partner> partners;

  /// `grid` (logo boxes, 2 columns) or `list` (one row per partner with blurb).
  final String layout;

  /// Dashed "more to come" row shown after the partners (content-controlled).
  final LText placeholderTitle;
  final LText placeholderSub;

  factory PartnerTier.fromJson(Map<String, Object?> j) {
    final ph = j['placeholder'];
    return PartnerTier(
      id: '${j['id'] ?? ''}',
      label: ltext(j['label']),
      layout: (j['layout'] as String?) ?? 'grid',
      partners: [for (final p in (j['partners'] as List?) ?? const []) Partner.fromJson((p! as Map).cast<String, Object?>())],
      placeholderTitle: ph is Map ? ltext(ph['title']) : const {},
      placeholderSub: ph is Map ? ltext(ph['sub']) : const {},
    );
  }
}

/// `GET /partners`. The single place that maps the wire format: either the plan
/// shape `{tiers: [{id, label, partners}]}` or the flat OpenAPI list
/// `{partners: [{…, group, sortOrder}]}` grouped by `group`.
class PartnerCatalog {
  const PartnerCatalog({this.tiers = const []});

  final List<PartnerTier> tiers;

  bool get isEmpty => tiers.every((t) => t.partners.isEmpty);

  Partner? byId(String id) {
    for (final t in tiers) {
      for (final p in t.partners) {
        if (p.id == id) return p;
      }
    }
    return null;
  }

  factory PartnerCatalog.fromApi(Map<String, Object?>? json) {
    if (json == null) return const PartnerCatalog();
    if (json['tiers'] is List) {
      return PartnerCatalog(tiers: [for (final t in json['tiers']! as List) PartnerTier.fromJson((t! as Map).cast<String, Object?>())]);
    }
    final rows = [for (final r in (json['partners'] as List?) ?? const []) (r! as Map).cast<String, Object?>()]
      ..sort((a, b) => ((a['sortOrder'] as num?) ?? 0).compareTo((b['sortOrder'] as num?) ?? 0));
    final labels = json['groupLabels'] is Map ? (json['groupLabels']! as Map).cast<String, Object?>() : const <String, Object?>{};
    final tiers = <PartnerTier>[];
    for (final group in flatGroups) {
      final mine = rows.where((r) => r['group'] == group).toList();
      if (mine.isEmpty) continue;
      tiers.add(
        PartnerTier(
          id: group,
          label: labels[group] != null ? ltext(labels[group]) : _defaultGroupLabels[group]!,
          layout: group == 'main' ? 'list' : 'grid',
          partners: [for (final r in mine) Partner.fromJson(r)],
        ),
      );
    }
    return PartnerCatalog(tiers: tiers);
  }

  /// OpenAPI `Partner.group` values in display order — the public site's
  /// hierarchy since 2026-12-20: Presented by → In collaboration with →
  /// Main sponsors → Other sponsors. `premium`/`small` are retired on the
  /// wire (tier 2+3 now arrive as `other`) but stay parseable, so this build
  /// still renders everything against an older server.
  static const flatGroups = ['presenting', 'collaboration', 'main', 'premium', 'small', 'other'];

  static const _defaultGroupLabels = <String, LText>{
    'presenting': {'en': 'Presented by', 'da': 'Præsenteret af'},
    'collaboration': {'en': 'In collaboration with', 'da': 'I samarbejde med'},
    'main': {'en': 'Main sponsors', 'da': 'Hovedsponsorer'},
    'premium': {'en': 'Premium partners', 'da': 'Premium-partnere'},
    'small': {'en': 'In collaboration with', 'da': 'I samarbejde med'},
    'other': {'en': 'Other sponsors', 'da': 'Øvrige sponsorer'},
  };
}
