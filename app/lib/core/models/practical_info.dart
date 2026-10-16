import 'localized.dart';

/// `url` | `tel` | `mail` | `map` with its value (href, number, address, loc id).
class InfoAction {
  const InfoAction({required this.type, required this.value});
  final String type;
  final String value;

  static InfoAction? fromJson(Object? j) {
    if (j is! Map) return null;
    final type = j['type'] as String?;
    final value = j['value'] as String?;
    if (type == null || value == null || value.isEmpty) return null;
    return InfoAction(type: type, value: value);
  }
}

class InfoRow {
  const InfoRow({required this.icon, required this.title, required this.body, this.action});
  final String icon;
  final LText title;
  final LText body;
  final InfoAction? action;

  factory InfoRow.fromJson(Map<String, Object?> j) => InfoRow(
    icon: (j['icon'] as String?) ?? 'info',
    title: ltext(j['title']),
    body: ltext(j['body']),
    action: InfoAction.fromJson(j['action']),
  );
}

class InfoSection {
  const InfoSection({required this.title, required this.rows});
  final LText title;
  final List<InfoRow> rows;

  factory InfoSection.fromJson(Map<String, Object?> j) => InfoSection(
    title: ltext(j['title']),
    rows: [for (final r in (j['rows'] as List?) ?? const []) InfoRow.fromJson((r! as Map).cast<String, Object?>())],
  );
}

/// `content/practical_info`: hero (date, venue, doors), sections of rows, footer note.
class PracticalInfo {
  const PracticalInfo({
    this.heroDate = const {},
    this.heroVenue = const {},
    this.heroDoors = const {},
    this.sections = const [],
    this.note = const {},
  });

  final LText heroDate;
  final LText heroVenue;
  final LText heroDoors;
  final List<InfoSection> sections;
  final LText note;

  bool get isEmpty => sections.isEmpty && heroVenue.isBlank;

  factory PracticalInfo.fromJson(Map<String, Object?>? j) {
    if (j == null) return const PracticalInfo();
    final hero = j['hero'] is Map ? (j['hero']! as Map).cast<String, Object?>() : const <String, Object?>{};
    return PracticalInfo(
      heroDate: ltext(hero['date']),
      heroVenue: ltext(hero['venue']),
      heroDoors: ltext(hero['doors']),
      sections: [for (final s in (j['sections'] as List?) ?? const []) InfoSection.fromJson((s! as Map).cast<String, Object?>())],
      note: ltext(j['note']),
    );
  }
}
