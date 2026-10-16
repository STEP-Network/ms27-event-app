import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';

void main() {
  final map = VenueMap.fromJson({
    'floors': [
      {
        'id': 'ground',
        'name': {'en': 'The Hangar'},
        'width': 350,
        'height': 440,
        'locations': [
          {'id': 'main', 'name': {'en': 'Main Stage'}, 'kind': 'stage', 'x': 0.0514, 'y': 0.0409, 'w': 0.8971, 'h': 0.3409},
          {'id': 'expo', 'name': {'en': 'Expo'}, 'kind': 'lounge', 'x': 0.05, 'y': 0.78, 'w': 0.66, 'h': 0.18, 'aliases': ['lounge-a']},
        ],
      },
      {
        'id': 'mc',
        'name': {'en': '1st floor'},
        'width': 350,
        'height': 330,
        'locations': [
          {'id': 'charlie', 'name': {'en': 'Charlie'}, 'kind': 'room', 'x': 0.05, 'y': 0.05, 'w': 0.46, 'h': 0.36},
        ],
      },
    ],
    'note': {'en': 'Placeholder layout.'},
  });

  test('fractions map to pixel rectangles for any canvas size', () {
    final main = map.floors.first.locations.first;
    final r = main.rectIn(const Size(350, 440));
    expect(r.left, closeTo(18, .05));
    expect(r.top, closeTo(18, .05));
    expect(r.width, closeTo(314, .05));
    expect(r.height, closeTo(150, .05));
    final big = main.rectIn(const Size(700, 880));
    expect(big.width, closeTo(628, .1));
    expect(map.floors.first.aspectRatio, closeTo(350 / 440, 1e-9));
  });

  test('floorFor resolves ids, aliases, room names and floor ids', () {
    expect(map.floorFor(null)?.id, 'ground');
    expect(map.floorFor('main')?.id, 'ground');
    expect(map.floorFor('lounge-a')?.id, 'ground');
    expect(map.floorFor('Charlie')?.id, 'mc');
    expect(map.floorFor('mc')?.id, 'mc');
    expect(map.floorFor('nowhere')?.id, 'ground');
    expect(map.note.pick('da'), 'Placeholder layout.');
  });

  test('out-of-range fractions are clamped', () {
    final l = MapLocation.fromJson({'id': 'x', 'name': 'X', 'x': -1, 'y': 2, 'w': 0.5, 'h': 0.5});
    expect(l.x, 0);
    expect(l.y, 1);
  });
}
