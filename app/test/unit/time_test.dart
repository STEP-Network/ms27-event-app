import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/time.dart';

void main() {
  group('mins / hhmm', () {
    test('parses HH:MM to minutes of day', () {
      expect(mins('00:00'), 0);
      expect(mins('09:28'), 568);
      expect(mins('24:00'), 1440);
    });

    test('formats minutes back to HH:MM', () {
      expect(hhmm(568), '09:28');
      expect(hhmm(0), '00:00');
      expect(hhmm(1440), '24:00');
    });

    test('addM adds minutes with carry', () {
      expect(addM('12:30', 30), '13:00');
      expect(addM('10:45', 30), '11:15');
      expect(addM('23:50', 20), '24:10');
    });

    test('rejects malformed input', () {
      expect(() => mins('9'), throwsFormatException);
    });

    test('rangeLabel uses an en dash', () {
      expect(rangeLabel(mins('09:40'), mins('10:10')), '09:40–10:10');
    });
  });
}
