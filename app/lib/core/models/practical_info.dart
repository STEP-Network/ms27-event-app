import '../deeplinks/payload_router.dart';
import 'localized.dart';

/// `url` | `tel` | `mail` | `map` with its value (href, number, address, map
/// link or location id).
///
/// Values arrive from the editable `practical_info` document, so only the four
/// known types are kept and only a safe value: a phone number, an email
/// address, an `https` URL, an `ms27://` link the [PayloadRouter] recognises,
/// or a map location. Anything else (a `javascript:`, `data:`, `file:` or
/// plain-`http:` URL, an unknown type, a scheme smuggled into a `tel` value) is
/// dropped and the row renders without an action.
class InfoAction {
  const InfoAction({required this.type, required this.value});
  final String type;
  final String value;

  static const types = {'url', 'tel', 'mail', 'map'};

  /// What [PayloadRouter] resolves `ms27://more/map` to.
  static const _mapRoute = '/more/map';

  static InfoAction? fromJson(Object? j) {
    if (j is! Map) return null;
    final type = (j['type'] as String?)?.trim().toLowerCase();
    final value = (j['value'] as String?)?.trim();
    if (type == null || !types.contains(type) || value == null || value.isEmpty) return null;
    return _safe(type, value) ? InfoAction(type: type, value: value) : null;
  }

  bool get _isDeepLink => value.toLowerCase().startsWith('${PayloadRouter.scheme}:');

  /// The in-app route this action opens, or null when it leaves the app or is
  /// the venue map (the screen builds that route for its own tab branch).
  String? get appRoute => type == 'url' && _isDeepLink ? PayloadRouter.resolveLink(value) : null;

  /// Where a `map` action points: the venue-map location to highlight, or null
  /// for the map as a whole (and for every other type). The admin writes the
  /// link form `ms27://more/map[?loc=…]` — its validator requires it — while
  /// the bundled fixture writes a bare location id; both are read here so the
  /// screen never has to know which one it got.
  String? get mapLoc {
    if (type != 'map') return null;
    if (!_isDeepLink) return value;
    final loc = Uri.tryParse(PayloadRouter.resolveLink(value) ?? '')?.queryParameters['loc'];
    return loc == null || loc.isEmpty ? null : loc;
  }

  /// The href to hand to the browser / dialler / mail client, or null when the
  /// action stays inside the app.
  String? get externalUrl => switch (type) {
    'tel' => 'tel:${value.replaceAll(RegExp('[^+0-9]'), '')}',
    'mail' => value.startsWith('mailto:') ? value : 'mailto:$value',
    'url' when !_isDeepLink => value,
    _ => null,
  };

  static bool _safe(String type, String value) {
    final lower = value.toLowerCase();
    switch (type) {
      case 'tel':
        // Digits, spaces and the usual separators only — never a scheme.
        return RegExp(r'^\+?[0-9][0-9 ()./-]*$').hasMatch(value);
      case 'mail':
        final address = lower.startsWith('mailto:') ? value.substring(7) : value;
        return RegExp(r'^[^\s:@]+@[^\s:@.]+\.[^\s:@]+$').hasMatch(address);
      case 'url':
        if (lower.startsWith('${PayloadRouter.scheme}:')) return PayloadRouter.resolveLink(value) != null;
        final u = Uri.tryParse(value);
        return u != null && u.scheme == 'https' && u.host.isNotEmpty;
      case 'map':
        // Two shapes. The admin writes `ms27://more/map[?loc=…]` (the server's
        // validator accepts nothing else), which is checked by resolving it
        // through the same [PayloadRouter] allow-list that routes every other
        // deep link — never a second parser of our own — and requiring the
        // venue-map route: another host, another path, a smuggled
        // `javascript:` or an `https:` link all fail it. The bundled fixture
        // writes a bare location id, where a scheme or a path separator would
        // mean someone tried to build a link out of it.
        if (lower.startsWith('${PayloadRouter.scheme}:')) {
          final route = PayloadRouter.resolveLink(value);
          return route != null && (route == _mapRoute || route.startsWith('$_mapRoute?'));
        }
        return !lower.contains(':') && !value.contains('/') && value.length <= 120;
      default:
        return false;
    }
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
    rows: [for (final r in (j['rows'] as List?) ?? const []) if (r is Map) InfoRow.fromJson(r.cast<String, Object?>())],
  );
}

/// `content/practical_info`: hero (date, venue, doors), sections of rows, footer
/// note.
///
/// Two payload shapes are accepted (2026-10-22). The bundled fixture nests the
/// hero: `{hero: {date, venue, doors}, sections, note}`. The server sends it
/// flat: `{date, dateLabel, venue, doorsOpenAt, programmeStartsAt, intro,
/// sections}` — `dateLabel` is the written-out date and `date` the ISO day,
/// `venue` a plain string, the two times raw `HH:MM` the UI composes into the
/// doors line, and `intro` what the fixture called `note`.
class PracticalInfo {
  const PracticalInfo({
    this.heroDate = const {},
    this.heroVenue = const {},
    this.heroDoors = const {},
    this.doorsOpenAt,
    this.programmeStartsAt,
    this.sections = const [],
    this.note = const {},
  });

  final LText heroDate;
  final LText heroVenue;

  /// The doors line as text, when the document carries one.
  final LText heroDoors;

  /// `HH:MM` in the event timezone; the hero composes the localised line from
  /// these when [heroDoors] is empty.
  final String? doorsOpenAt;
  final String? programmeStartsAt;

  final List<InfoSection> sections;
  final LText note;

  bool get isEmpty => sections.isEmpty && heroVenue.isBlank;

  factory PracticalInfo.fromJson(Map<String, Object?>? j) {
    if (j == null) return const PracticalInfo();
    final hero = j['hero'] is Map ? (j['hero']! as Map).cast<String, Object?>() : const <String, Object?>{};
    final date = hero['date'] ?? j['dateLabel'] ?? j['date'];
    return PracticalInfo(
      heroDate: ltext(date),
      heroVenue: ltext(hero['venue'] ?? j['venue']),
      heroDoors: ltext(hero['doors'] ?? j['doors']),
      doorsOpenAt: _time(j['doorsOpenAt']),
      programmeStartsAt: _time(j['programmeStartsAt']),
      sections: [for (final s in (j['sections'] as List?) ?? const []) if (s is Map) InfoSection.fromJson(s.cast<String, Object?>())],
      note: ltext(j['note'] ?? j['intro']),
    );
  }

  static String? _time(Object? v) {
    final s = v is String ? v.trim() : null;
    return s != null && RegExp(r'^\d{1,2}:\d{2}$').hasMatch(s) ? s : null;
  }
}
