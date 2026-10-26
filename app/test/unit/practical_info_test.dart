import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';

/// `GET /content/practical_info` serves the document flat (`date`, `dateLabel`,
/// `venue`, `doorsOpenAt`, `programmeStartsAt`, `intro`, `sections`) while the
/// bundled fixture nests the hero. Both must parse, and a row's optional
/// `action` must only survive when its value is safe.
Map<String, Object?> _server() =>
    jsonDecode(File('test/fixtures/api/practical_info.json').readAsStringSync()) as Map<String, Object?>;

void main() {
  group('server payload (flat)', () {
    final info = PracticalInfo.fromJson(_server());

    test('the hero reads dateLabel, venue and the raw door times', () {
      expect(info.isEmpty, isFalse);
      expect(info.heroDate.pick('en'), 'Thursday 28 January 2027');
      expect(info.heroDate.pick('da'), 'Torsdag den 28. januar 2027');
      expect(info.heroVenue.pick('da'), 'The Hangar, Comfort Hotel Copenhagen Airport');
      expect(info.doorsOpenAt, '08:00');
      expect(info.programmeStartsAt, '09:00');
      expect(info.heroDoors.isBlank, isTrue);
    });

    test('intro lands where the fixture put note', () {
      expect(info.note.pick('en'), 'Doors open 08:00. Programme starts 09:00.');
      expect(info.note.pick('da'), startsWith('Dørene åbner'));
    });

    test('sections and rows parse', () {
      expect(info.sections, hasLength(2));
      expect(info.sections.first.title.pick('da'), 'Sådan kommer du frem');
      expect(info.sections.last.rows, hasLength(4));
      expect(info.sections.first.rows.first.body.pick('en'), contains('M2 metro'));
    });

    test('row actions survive with the right href, the map one stays in-app', () {
      final rows = [for (final s in info.sections) ...s.rows];
      final url = rows.firstWhere((r) => r.title.pick('en') == 'Metro and train').action!;
      expect(url.externalUrl, 'https://www.mediasummit.io/practical');
      expect(url.appRoute, isNull);
      final map = rows.firstWhere((r) => r.title.pick('en') == 'Wardrobe').action!;
      expect(map.type, 'map');
      expect(map.mapLoc, 'entry', reason: 'the server writes the ms27://more/map?loc= form its validator requires');
      expect(map.externalUrl, isNull);
      expect(map.appRoute, isNull, reason: 'the screen builds the map route for its own tab branch');
      final tel = rows.firstWhere((r) => r.title.pick('en') == 'Need help?').action!;
      expect(tel.externalUrl, 'tel:+4570203040');
      final mail = rows.firstWhere((r) => r.title.pick('en') == 'Food and allergies').action!;
      expect(mail.externalUrl, 'mailto:info@mediasummit.io');
      final deep = rows.firstWhere((r) => r.title.pick('en') == 'Your pass').action!;
      expect(deep.appRoute, '/ticket');
      expect(deep.externalUrl, isNull);
      expect(rows.firstWhere((r) => r.title.pick('en') == 'By car').action, isNull);
    });
  });

  test('the nested hero shape still parses', () {
    final info = PracticalInfo.fromJson({
      'hero': {
        'date': {'en': 'Thursday 28 January 2027'},
        'venue': {'en': 'The Hangar'},
        'doors': {'en': 'Doors open 08:00.'},
      },
      'sections': [
        {'title': 'Getting there', 'rows': [{'icon': 'map', 'title': 'Metro', 'body': 'M2'}]},
      ],
      'note': {'en': 'See you there.'},
    });
    expect(info.heroDate.pick('en'), 'Thursday 28 January 2027');
    expect(info.heroVenue.pick('en'), 'The Hangar');
    expect(info.heroDoors.pick('en'), 'Doors open 08:00.');
    expect(info.doorsOpenAt, isNull);
    expect(info.note.pick('en'), 'See you there.');
    expect(info.sections.single.rows.single.icon, 'map');
  });

  test('an absent or partial document never throws', () {
    expect(PracticalInfo.fromJson(null).isEmpty, isTrue);
    expect(PracticalInfo.fromJson(const {}).isEmpty, isTrue);
    final partial = PracticalInfo.fromJson({'venue': 'The Hangar', 'doorsOpenAt': '08:00'});
    expect(partial.heroVenue.pick('en'), 'The Hangar');
    expect(partial.programmeStartsAt, isNull);
    expect(partial.sections, isEmpty);
    expect(PracticalInfo.fromJson({'doorsOpenAt': 'soon'}).doorsOpenAt, isNull);
  });

  group('InfoAction rejects anything that is not tel / mailto / https / ms27', () {
    InfoAction? action(String type, String value) => InfoAction.fromJson({'type': type, 'value': value});

    test('unsafe schemes and unknown types are dropped', () {
      expect(action('url', 'javascript:alert(1)'), isNull);
      expect(action('url', 'data:text/html,<script>'), isNull);
      expect(action('url', 'file:///etc/passwd'), isNull);
      expect(action('url', 'http://plain.example.com'), isNull);
      expect(action('url', 'https://'), isNull);
      expect(action('url', 'ms27://nowhere/deep'), isNull);
      expect(action('script', 'https://example.com'), isNull);
      expect(InfoAction.fromJson({'type': 'url'}), isNull);
      expect(InfoAction.fromJson('https://example.com'), isNull);
    });

    test('a scheme cannot be smuggled through tel, mail or map', () {
      expect(action('tel', 'javascript:alert(1)'), isNull);
      expect(action('mail', 'mailto:javascript:alert(1)'), isNull);
      expect(action('map', 'https://example.com'), isNull);
      expect(action('map', '../../etc'), isNull);
      expect(action('tel', '+45 70 20 30 40')!.externalUrl, 'tel:+4570203040');
      expect(action('map', 'Main Stage')!.value, 'Main Stage');
      expect(action('url', 'ms27://more/map?loc=main')!.appRoute, '/more/map?loc=main');
    });

    test('a map row takes the venue-map link the admin writes, or a bare location', () {
      expect(action('map', 'ms27://more/map?loc=entry')!.mapLoc, 'entry');
      expect(action('map', 'ms27://more/map?loc=Main%20Stage')!.mapLoc, 'Main Stage');
      expect(action('map', 'ms27://more/map')!.mapLoc, isNull, reason: 'no loc: the map as a whole');
      expect(action('map', 'ms27:///more/map?loc=expo')!.mapLoc, 'expo', reason: 'empty host parses as a path');
      expect(action('map', 'entry')!.mapLoc, 'entry', reason: 'the bundled fixture writes a bare location id');
      expect(action('map', 'Main Stage')!.mapLoc, 'Main Stage');
      // A loc the router will not pass through is dropped, not forwarded: the
      // row still opens the map, just without a highlight.
      expect(action('map', 'ms27://more/map?loc=%3Cscript%3E')!.mapLoc, isNull);
    });

    test('a map row rejects every link that is not the venue map', () {
      for (final value in const [
        'ms27://more/settings',
        'ms27://meet/person/abc',
        'ms27://evil.example/more/map',
        'ms27://more/map/extra',
        'ms27://c/MSULRIK',
        'https://mediasummit.io/map',
        'http://mediasummit.io/map',
        'javascript:alert(1)',
        'data:text/html,<script>',
        'file:///etc/passwd',
        '../../etc',
        'more/map',
      ]) {
        expect(action('map', value), isNull, reason: value);
      }
    });
  });
}
