import 'dart:ui' show Rect, Size;

import 'localized.dart';

/// A stage, room, stand, lounge or entry on a floor. Position and size are
/// fractions of the floor (0–1) so the same document fits a drawn placeholder
/// and a real plan.
///
/// Two payload shapes are accepted (2026-10-22). The published `venue_map`
/// content doc uses `{id, name, sub, kind, x, y, w, h, aliases}`; the editable
/// tables (`app.map_areas`, served by `buildVenueMap`) use `{key, label, kind,
/// x, y, w, h, roomId, companyId, locationId}` with `sub_en`/`sub_da`. Every
/// field is optional: a missing one falls back, never throws.
class MapLocation {
  const MapLocation({
    required this.id,
    required this.name,
    this.sub = const {},
    required this.x,
    required this.y,
    required this.w,
    required this.h,
    this.kind = 'room',
    this.aliases = const [],
    this.roomId,
    this.companyId,
    this.locationId,
  });

  final String id;
  final LText name;
  final LText sub;
  final double x;
  final double y;
  final double w;
  final double h;

  /// `stage` | `track` | `room` | `stand` | `lounge` | `entry` | `service`.
  /// Drives the colour mapping in `FloorPainter`.
  final String kind;

  /// Other ids that resolve to this spot (e.g. a programme `loc` slug).
  final List<String> aliases;

  /// `public.masterclass_rooms.id` when the area is a bookable room.
  final String? roomId;

  /// `public.companies.id` when the area is a partner stand — lets a stand
  /// link to its partner sheet later.
  final String? companyId;

  /// `app.meeting_locations.id` when the area holds meeting tables.
  final String? locationId;

  /// Every value a `loc` deep link may name this area by.
  Iterable<String> get _keys => [
    id,
    ...aliases,
    ...name.values,
    ...name.values.map(_slug),
    ?roomId,
    ?companyId,
    ?locationId,
  ].where((k) => k.trim().isNotEmpty);

  /// True when `loc` names this area: an id, an alias, a linked row id, the
  /// label, or the label's slug — the last one also matching at a word
  /// boundary, so `main` still finds `Main Stage` once an admin has drawn the
  /// floor and the keys are row ids instead of slugs.
  bool matches(String loc) {
    final l = loc.trim().toLowerCase();
    if (l.isEmpty) return false;
    final s = _slug(l);
    for (final key in _keys) {
      final k = key.toLowerCase();
      if (k == l || k == s) return true;
      if (s.isNotEmpty && _slug(k).startsWith('$s-')) return true;
    }
    return false;
  }

  /// Pixel rectangle inside a canvas of [size].
  Rect rectIn(Size size) => Rect.fromLTWH(x * size.width, y * size.height, w * size.width, h * size.height);

  factory MapLocation.fromJson(Map<String, Object?> j) => MapLocation(
    id: _id(j),
    name: ltext(j['name'] ?? j['label']),
    sub: ltext(j['sub'] ?? _pair(j, 'sub')),
    x: _frac(j['x']),
    y: _frac(j['y']),
    w: _frac(j['w']),
    h: _frac(j['h']),
    kind: _text(j['kind']) ?? 'room',
    aliases: [for (final a in (j['aliases'] as List?) ?? const []) if (a != null) '$a'],
    roomId: _text(j['roomId']),
    companyId: _text(j['companyId']),
    locationId: _text(j['locationId']),
  );

  static double _frac(Object? v) => ((v as num?) ?? 0).toDouble().clamp(0, 1);

  static String _slug(String s) => s.toLowerCase().replaceAll(RegExp('[^a-z0-9]+'), '-').replaceAll(RegExp('^-|-\$'), '');
}

/// `id` from either shape; `key` is what the table-built document sends.
String _id(Map<String, Object?> j) => _text(j['id']) ?? _text(j['key']) ?? '';

/// A non-empty trimmed string, else null.
String? _text(Object? v) {
  final s = v is String ? v.trim() : null;
  return s == null || s.isEmpty ? null : s;
}

/// `{<field>_en, <field>_da}` → an `{en, da}` map, or null when neither is set.
LText? _pair(Map<String, Object?> j, String field) {
  final pair = {
    for (final lang in const ['en', 'da'])
      if (_text(j['${field}_$lang']) != null) lang: _text(j['${field}_$lang'])!,
  };
  return pair.isEmpty ? null : pair;
}

class MapFloor {
  const MapFloor({required this.id, required this.name, this.imageUrl, required this.width, required this.height, required this.locations});

  final String id;
  final LText name;
  final String? imageUrl;

  /// Design size; only the ratio matters for the placeholder drawing. A payload
  /// that sends `aspect` (width / height) instead arrives as `aspect` × 1.
  final double width;
  final double height;
  final List<MapLocation> locations;

  double get aspectRatio => height == 0 ? 1 : width / height;

  factory MapFloor.fromJson(Map<String, Object?> j) {
    final aspect = (j['aspect'] as num?)?.toDouble();
    final width = (j['width'] as num?)?.toDouble();
    final height = (j['height'] as num?)?.toDouble();
    final areas = (j['areas'] ?? j['locations']) as List?;
    return MapFloor(
      id: _id(j),
      name: ltext(j['name'] ?? j['label']),
      imageUrl: _text(j['imageUrl']),
      width: width ?? (aspect != null && aspect > 0 ? aspect : 1),
      height: height ?? 1,
      locations: [for (final l in areas ?? const []) if (l is Map) MapLocation.fromJson(l.cast<String, Object?>())],
    );
  }
}

/// `content/venue_map`: `{floors: [...], note: {en, da}}`. The table-built
/// document sends only `floors`; the note then stays empty and is not rendered.
class VenueMap {
  const VenueMap({this.floors = const [], this.note = const {}});

  final List<MapFloor> floors;
  final LText note;

  factory VenueMap.fromJson(Map<String, Object?>? j) => j == null
      ? const VenueMap()
      : VenueMap(
          floors: [for (final f in (j['floors'] as List?) ?? const []) if (f is Map) MapFloor.fromJson(f.cast<String, Object?>())],
          note: ltext(j['note'] ?? _pair(j, 'note')),
        );

  /// The floor to open for a `loc` query (a location id/alias or a floor id).
  MapFloor? floorFor(String? loc) {
    if (floors.isEmpty) return null;
    if (loc == null || loc.isEmpty) return floors.first;
    for (final f in floors) {
      if (f.locations.any((l) => l.matches(loc))) return f;
    }
    for (final f in floors) {
      if (f.id.toLowerCase() == loc.toLowerCase()) return f;
    }
    return floors.first;
  }
}
