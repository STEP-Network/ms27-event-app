import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';

/// The payload `GET /content/venue_map` serves from the editable tables
/// (`lib/app/services/venue-map.ts#buildVenueMap`), sanitised: row-id `key`s,
/// `label`, `aspect`, `areas` and the `sub_en`/`sub_da` pair.
Map<String, Object?> _serverVenueMap() =>
    jsonDecode(File('test/fixtures/api/venue_map.json').readAsStringSync()) as Map<String, Object?>;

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

  group('server payload (key/label/aspect/areas)', () {
    final map = VenueMap.fromJson(_serverVenueMap());

    test('both floors and all their areas parse', () {
      expect(map.floors, hasLength(2));
      expect(map.floors.first.name.pick('da'), 'The Hangar');
      expect(map.floors.last.name.pick('da'), '1. sal');
      expect(map.floors.first.locations, hasLength(5));
      expect(map.floors.last.locations, hasLength(2));
      expect(map.floors.every((f) => f.id.isNotEmpty), isTrue);
      expect(map.floors.first.imageUrl, isNull);
      expect(map.floors.last.imageUrl, 'https://blob.example.test/app/venue/first-floor.png');
    });

    test('aspect becomes the floor ratio and rectangles still scale', () {
      expect(map.floors.first.aspectRatio, closeTo(350 / 440, 1e-6));
      expect(map.floors.last.aspectRatio, closeTo(350 / 330, 1e-6));
      final main = map.floors.first.locations.first;
      final r = main.rectIn(const Size(350, 440));
      expect(r.left, closeTo(18, .05));
      expect(r.width, closeTo(314, .05));
    });

    test('label, kind, sub_en/sub_da and the linked ids survive', () {
      final main = map.floors.first.locations.first;
      expect(main.name.pick('da'), 'Hovedscenen');
      expect(main.kind, 'stage');
      expect(main.sub.pick('en'), 'Hall A, LED wall');
      expect(main.sub.pick('da'), 'Hal A, LED-væg');
      final stand = map.floors.first.locations.firstWhere((l) => l.kind == 'stand');
      expect(stand.companyId, '0193f2c1-7a10-7c4e-9b31-dd0000000001');
      final viper = map.floors.last.locations.first;
      expect(viper.roomId, '0193f2c1-7a10-7c4e-9b31-ee0000000001');
      final expo = map.floors.first.locations.firstWhere((l) => l.kind == 'lounge');
      expect(expo.locationId, '0193f2c1-7a10-7c4e-9b31-cc0000000001');
      expect(map.note.isBlank, isTrue);
    });

    test('a loc deep link resolves by row id, label, label slug and linked id', () {
      final ground = map.floors.first.id;
      expect(map.floorFor('0193f2c1-7a10-7c4e-9b31-bb0000000001')?.id, ground);
      expect(map.floorFor('Main Stage')?.id, ground);
      expect(map.floorFor('main')?.id, ground); // programme `loc` slug
      expect(map.floorFor('expo')?.id, ground);
      expect(map.floorFor('viper')?.id, map.floors.last.id);
      expect(map.floorFor('0193f2c1-7a10-7c4e-9b31-ee0000000001')?.id, map.floors.last.id);
      expect(map.floors.first.locations.first.matches('hovedscenen'), isTrue);
      expect(map.floors.first.locations.first.matches('entry'), isFalse);
    });

    test('absent fields never throw', () {
      final sparse = VenueMap.fromJson({
        'floors': [
          {'key': 'f1', 'areas': [{'key': 'a1'}]},
        ],
      });
      final area = sparse.floors.single.locations.single;
      expect(sparse.floors.single.aspectRatio, 1);
      expect(area.name.isBlank, isTrue);
      expect(area.sub.isBlank, isTrue);
      expect(area.kind, 'room');
      expect(area.roomId, isNull);
      expect(area.rectIn(const Size(100, 100)), Rect.zero);
      expect(VenueMap.fromJson(const {}).floors, isEmpty);
      expect(VenueMap.fromJson(null).floors, isEmpty);
    });
  });
}
