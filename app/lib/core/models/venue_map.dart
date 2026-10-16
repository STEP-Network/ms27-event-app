import 'dart:ui' show Rect, Size;

import 'localized.dart';

/// A stage, room, lounge or entry on a floor. Position and size are fractions of
/// the floor (0–1) so the same document fits a drawn placeholder and a real plan.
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
  });

  final String id;
  final LText name;
  final LText sub;
  final double x;
  final double y;
  final double w;
  final double h;

  /// `stage` | `track` | `room` | `lounge` | `entry` | `service`.
  final String kind;

  /// Other ids that resolve to this spot (e.g. a programme `loc` slug).
  final List<String> aliases;

  bool matches(String loc) {
    final l = loc.toLowerCase();
    return id.toLowerCase() == l || aliases.any((a) => a.toLowerCase() == l) || name.values.any((n) => n.toLowerCase() == l);
  }

  /// Pixel rectangle inside a canvas of [size].
  Rect rectIn(Size size) => Rect.fromLTWH(x * size.width, y * size.height, w * size.width, h * size.height);

  factory MapLocation.fromJson(Map<String, Object?> j) => MapLocation(
    id: '${j['id']}',
    name: ltext(j['name']),
    sub: ltext(j['sub']),
    x: _frac(j['x']),
    y: _frac(j['y']),
    w: _frac(j['w']),
    h: _frac(j['h']),
    kind: (j['kind'] as String?) ?? 'room',
    aliases: ((j['aliases'] as List?) ?? const []).cast<String>(),
  );

  static double _frac(Object? v) => ((v as num?) ?? 0).toDouble().clamp(0, 1);
}

class MapFloor {
  const MapFloor({required this.id, required this.name, this.imageUrl, required this.width, required this.height, required this.locations});

  final String id;
  final LText name;
  final String? imageUrl;

  /// Design size; only the ratio matters for the placeholder drawing.
  final double width;
  final double height;
  final List<MapLocation> locations;

  double get aspectRatio => height == 0 ? 1 : width / height;

  factory MapFloor.fromJson(Map<String, Object?> j) => MapFloor(
    id: '${j['id']}',
    name: ltext(j['name']),
    imageUrl: (j['imageUrl'] as String?)?.trim().isNotEmpty == true ? j['imageUrl'] as String? : null,
    width: ((j['width'] as num?) ?? 1).toDouble(),
    height: ((j['height'] as num?) ?? 1).toDouble(),
    locations: [for (final l in (j['locations'] as List?) ?? const []) MapLocation.fromJson((l! as Map).cast<String, Object?>())],
  );
}

/// `content/venue_map`: `{floors: [...], note: {en, da}}`.
class VenueMap {
  const VenueMap({this.floors = const [], this.note = const {}});

  final List<MapFloor> floors;
  final LText note;

  factory VenueMap.fromJson(Map<String, Object?>? j) => j == null
      ? const VenueMap()
      : VenueMap(
          floors: [for (final f in (j['floors'] as List?) ?? const []) MapFloor.fromJson((f! as Map).cast<String, Object?>())],
          note: ltext(j['note']),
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
