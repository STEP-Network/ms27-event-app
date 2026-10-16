import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/ics.dart';

void main() {
  final stamp = DateTime.utc(2027, 1, 20, 12);

  test('writes a calendar with UTC times, escaped text and CRLF line ends', () {
    final ics = buildIcs(
      calendarName: "Media Summit '27",
      stamp: stamp,
      events: [
        IcsEvent(
          uid: 'ms27-m3@mediasummit.io',
          start: DateTime.utc(2027, 1, 28, 8, 40),
          end: DateTime.utc(2027, 1, 28, 9, 10),
          summary: 'Attention is the new currency; a talk, really',
          location: 'Main Stage, Hall A',
        ),
      ],
    );
    expect(ics, startsWith('BEGIN:VCALENDAR\r\nVERSION:2.0\r\n'));
    expect(ics, contains('X-WR-CALNAME:Media Summit \'27\r\n'));
    expect(ics, contains('DTSTAMP:20270120T120000Z\r\n'));
    expect(ics, contains('DTSTART:20270128T084000Z\r\nDTEND:20270128T091000Z\r\n'));
    expect(ics, contains(r'SUMMARY:Attention is the new currency\; a talk\, really'));
    expect(ics, contains(r'LOCATION:Main Stage\, Hall A'));
    expect(ics, endsWith('END:VEVENT\r\nEND:VCALENDAR\r\n'));
    expect(ics.split('\r\n').where((l) => l.isNotEmpty).every((l) => l.length <= 75), isTrue);
  });

  test('folds long lines at 75 octets with a leading space on continuations', () {
    final long = 'SUMMARY:${'x' * 150}';
    final folded = icsFold(long);
    final parts = folded.split('\r\n');
    expect(parts.first.length, 75);
    expect(parts[1], startsWith(' '));
    expect(parts[1].length, 75);
    expect(parts.join().replaceAll(' x', 'x'), long);
    expect(icsFold('short'), 'short');
  });

  test('escapes newlines in descriptions and converts local times to UTC', () {
    expect(icsEscape('a\nb\r\nc\\d'), r'a\nb\nc\\d');
    expect(icsUtc(DateTime(2027, 1, 28, 9, 30).toUtc()), icsUtc(DateTime(2027, 1, 28, 9, 30)));
    final ics = buildIcs(calendarName: 'c', stamp: stamp, events: const []);
    expect(ics, isNot(contains('VEVENT')));
  });
}
