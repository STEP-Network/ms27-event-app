import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/clash.dart';

class _T implements Timed {
  _T(this.id, int start, int end)
    : startsAt = _base.add(Duration(minutes: start)),
      endsAt = _base.add(Duration(minutes: end));
  static final _base = DateTime.utc(2027, 1, 28);
  final String id;
  @override
  final DateTime startsAt;
  @override
  final DateTime endsAt;
}

DateTime m(int minutes) => DateTime.utc(2027, 1, 28).add(Duration(minutes: minutes));

void main() {
  group('overlaps (half-open)', () {
    test('back-to-back items do not clash', () {
      expect(overlaps(m(600), m(630), m(630), m(660)), isFalse);
      expect(overlaps(m(630), m(660), m(600), m(630)), isFalse);
    });

    test('partial overlap clashes both ways', () {
      expect(overlaps(m(600), m(660), m(630), m(690)), isTrue);
      expect(overlaps(m(630), m(690), m(600), m(660)), isTrue);
    });

    test('containment clashes', () {
      expect(overlaps(m(600), m(720), m(630), m(660)), isTrue);
      expect(overlaps(m(630), m(660), m(600), m(720)), isTrue);
    });

    test('identical ranges clash', () {
      expect(overlaps(m(600), m(660), m(600), m(660)), isTrue);
    });

    test('compares instants, not wall clocks: a local DateTime for the same moment clashes', () {
      final local = m(600).toLocal();
      expect(overlaps(local, m(660), m(630), m(690)), isTrue);
    });

    test('the minutes-of-day variant follows the same rule', () {
      expect(overlapsMinutes(600, 630, 630, 660), isFalse);
      expect(overlapsMinutes(600, 660, 630, 690), isTrue);
    });
  });

  test('overlapping() filters candidates and excludes self', () {
    final items = [_T('a', 600, 660), _T('b', 630, 690), _T('c', 700, 730)];
    final hits = overlapping(items, m(600), m(660), exceptId: 'a', idOf: (t) => t.id);
    expect(hits.map((t) => t.id), ['b']);
  });
}
