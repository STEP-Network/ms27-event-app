import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/clash.dart';

class _T implements Timed {
  _T(this.id, this.startMin, this.endMin);
  final String id;
  @override
  final int startMin;
  @override
  final int endMin;
}

void main() {
  group('overlaps (half-open)', () {
    test('back-to-back items do not clash', () {
      expect(overlaps(600, 630, 630, 660), isFalse);
      expect(overlaps(630, 660, 600, 630), isFalse);
    });

    test('partial overlap clashes both ways', () {
      expect(overlaps(600, 660, 630, 690), isTrue);
      expect(overlaps(630, 690, 600, 660), isTrue);
    });

    test('containment clashes', () {
      expect(overlaps(600, 720, 630, 660), isTrue);
      expect(overlaps(630, 660, 600, 720), isTrue);
    });

    test('identical ranges clash', () {
      expect(overlaps(600, 660, 600, 660), isTrue);
    });
  });

  test('overlapping() filters candidates and excludes self', () {
    final items = [_T('a', 600, 660), _T('b', 630, 690), _T('c', 700, 730)];
    final hits = overlapping(items, 600, 660, exceptId: 'a', idOf: (t) => t.id);
    expect(hits.map((t) => t.id), ['b']);
  });
}
