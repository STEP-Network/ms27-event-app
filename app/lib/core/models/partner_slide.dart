import 'localized.dart';

/// One logo or text mark in a partner-strip slide. [width] is the logo width at the
/// strip's 20 px height. [logoWhiteUrl] is the variant for dark surfaces.
class PartnerSlideItem {
  const PartnerSlideItem({this.partnerId, this.logoDarkUrl, this.logoWhiteUrl, this.text, this.width});

  final String? partnerId;
  final String? logoDarkUrl;
  final String? logoWhiteUrl;
  final String? text;
  final double? width;

  bool get isText => logoDarkUrl == null && logoWhiteUrl == null;

  String? logoFor({required bool dark}) => dark ? (logoWhiteUrl ?? logoDarkUrl) : (logoDarkUrl ?? logoWhiteUrl);

  /// Text spoken for this mark (and shown when a logo fails to load).
  String get label => text ?? partnerId ?? '';

  factory PartnerSlideItem.fromJson(Map<String, Object?> j) => PartnerSlideItem(
    partnerId: j['partnerId'] as String?,
    logoDarkUrl: _str(j['logoDarkUrl']),
    logoWhiteUrl: _str(j['logoWhiteUrl'] ?? j['logoLightUrl']),
    text: _str(j['text'] ?? j['textLabel']),
    width: (j['width'] as num?)?.toDouble(),
  );
}

/// Where a tap on the strip goes: `partners`, `partner`, `session`, `map`, `url`, `none`.
class SlideTarget {
  const SlideTarget({this.type = 'partners', this.value});
  final String type;
  final String? value;
}

/// One rotation of the partner strip (`GET /partner-slots`).
class PartnerSlide {
  const PartnerSlide({
    required this.id,
    required this.label,
    required this.items,
    this.weight = 1,
    this.activeFrom,
    this.activeTo,
    this.target = const SlideTarget(),
  });

  final String id;
  final LText label;
  final List<PartnerSlideItem> items;
  final int weight;
  final DateTime? activeFrom;
  final DateTime? activeTo;
  final SlideTarget target;

  bool isActive(DateTime now) => (activeFrom == null || !now.isBefore(activeFrom!)) && (activeTo == null || now.isBefore(activeTo!));

  String accessibilityLabel(String lang) => '${label.pick(lang)}: ${items.map((i) => i.label).join(', ')}';

  factory PartnerSlide.fromJson(Map<String, Object?> j) {
    final t = j['target'];
    return PartnerSlide(
      id: '${j['id']}',
      label: ltext(j['label']),
      weight: ((j['weight'] as num?) ?? 1).toInt().clamp(1, 100),
      activeFrom: _time(j['activeFrom']),
      activeTo: _time(j['activeTo']),
      items: [for (final i in (j['items'] as List?) ?? const []) PartnerSlideItem.fromJson((i! as Map).cast<String, Object?>())],
      target: t is Map
          ? SlideTarget(type: (t['type'] as String?) ?? 'partners', value: t['value'] as String?)
          : SlideTarget(type: (j['targetType'] as String?) ?? 'partners', value: j['targetRef'] as String?),
    );
  }

  /// `GET /partner-slots`: the plan shape `{slides: [{…, items}]}` or the flat
  /// OpenAPI list `{slots: [{slideGroup, logoDarkUrl, textLabel, targetType, …}]}`
  /// where each slot becomes a one-item slide. The single place for this mapping.
  ///
  /// The caption above the logos is the *group's* caption ("Presented by"),
  /// taken from the published `groupLabels` when the API sends them and from
  /// [_groupLabels] otherwise. A slot's own `label` is only a last resort: in
  /// the admin it is usually just the company's name, which read as a caption
  /// turned the strip into "Adform / ADFORM".
  static List<PartnerSlide> listFromApi(Map<String, Object?>? json) {
    if (json == null) return const [];
    if (json['slides'] is List) {
      return [for (final s in json['slides']! as List) PartnerSlide.fromJson((s! as Map).cast<String, Object?>())];
    }
    final rows = [for (final r in (json['slots'] as List?) ?? const []) (r! as Map).cast<String, Object?>()]
      ..sort((a, b) => ((a['sortOrder'] as num?) ?? 0).compareTo((b['sortOrder'] as num?) ?? 0));
    final published = json['groupLabels'] is Map ? (json['groupLabels']! as Map).cast<String, Object?>() : const <String, Object?>{};
    LText caption(Map<String, Object?> r) {
      final group = r['slideGroup'];
      final own = group is String && published[group] != null ? ltext(published[group]) : const <String, String>{};
      if (own.isNotEmpty) return own;
      return _groupLabels[group] ?? (r['label'] is String ? ltext(r['label']) : const {});
    }

    return [
      for (final r in rows)
        PartnerSlide(
          id: '${r['id']}',
          label: caption(r),
          weight: ((r['weight'] as num?) ?? 1).toInt().clamp(1, 100),
          activeFrom: _time(r['activeFrom']),
          activeTo: _time(r['activeTo']),
          items: [PartnerSlideItem.fromJson({...r, 'partnerId': r['companyId']})],
          target: SlideTarget(type: (r['targetType'] as String?) ?? 'partners', value: r['targetRef'] as String?),
        ),
    ];
  }

  /// Shipped captions, used until `/partner-slots` publishes `groupLabels`.
  static const _groupLabels = <String, LText>{
    'presented_by': {'en': 'Presented by', 'da': 'Præsenteret af'},
    'main_sponsors': {'en': 'Main sponsor', 'da': 'Hovedsponsor'},
    'collaboration': {'en': 'In collaboration with', 'da': 'I samarbejde med'},
  };
}

String? _str(Object? v) => v is String && v.trim().isNotEmpty ? v : null;
DateTime? _time(Object? v) => v is String ? DateTime.tryParse(v) : null;

/// Smooth weighted round-robin (nginx's algorithm): a slide with weight 3 shows
/// three times as often as weight 1, spread out rather than back to back.
/// Returns indices into [weights]; the sequence length is the weight sum.
List<int> weightedRotation(List<int> weights) {
  if (weights.isEmpty) return const [];
  final total = weights.fold<int>(0, (a, b) => a + b.clamp(1, 1 << 20));
  final current = List<int>.filled(weights.length, 0);
  final out = <int>[];
  for (var n = 0; n < total; n++) {
    var best = 0;
    for (var i = 0; i < weights.length; i++) {
      current[i] += weights[i].clamp(1, 1 << 20);
      if (current[i] > current[best]) best = i;
    }
    current[best] -= total;
    out.add(best);
  }
  return out;
}
