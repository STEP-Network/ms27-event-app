import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/for_you.dart';
import 'package:ms27_app/core/logic/next_up.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';

Session s(String id, String t, String e, {SessionKind kind = SessionKind.main, List<String> interests = const []}) =>
    Session(id: id, kind: kind, title: id, who: 'x', startMin: mins(t), endMin: mins(e), loc: 'main', interests: interests);

void main() {
  final sessions = [
    s('m1', '09:00', '09:20'),
    s('m3', '09:40', '10:10', interests: ['data', 'eff']),
    s('b1', '10:30', '11:00', kind: SessionKind.breakout, interests: ['prog']),
    s('l1', '12:30', '13:30', kind: SessionKind.info),
    s('m6', '13:30', '14:30', interests: ['pub', 'ai']),
  ];

  group('nextUp', () {
    test('earliest of my sessions starting at or after now (09:28 → m3)', () {
      expect(nextUp(sessions, {'m1', 'm3', 'm6'}, mins('09:28'))?.id, 'm3');
    });

    test('a session starting exactly now counts', () {
      expect(nextUp(sessions, {'m3'}, mins('09:40'))?.id, 'm3');
    });

    test('nothing left after the event', () {
      expect(nextUp(sessions, {'m1', 'm3', 'm6'}, mins('24:00')), isNull);
    });

    test('ignores sessions that are not mine', () {
      expect(nextUp(sessions, {'m6'}, mins('09:28'))?.id, 'm6');
    });
  });

  group('isLive / isPast', () {
    test('live within [start, end)', () {
      final m3 = sessions[1];
      expect(isLive(m3, mins('09:40')), isTrue);
      expect(isLive(m3, mins('10:09')), isTrue);
      expect(isLive(m3, mins('10:10')), isFalse);
      expect(isPast(m3, mins('10:10')), isTrue);
    });
  });

  group('liveNow', () {
    test('Main Stage always, breakouts only when mine, never breaks', () {
      expect(liveNow(sessions, {}, mins('10:45')), isEmpty);
      expect(liveNow(sessions, {'b1'}, mins('10:45')).map((x) => x.id), ['b1']);
      expect(liveNow(sessions, {}, mins('09:50')).map((x) => x.id), ['m3']);
      expect(liveNow(sessions, {'l1'}, mins('13:00')), isEmpty);
    });
  });

  group('isForYou', () {
    test('no interests → nothing is for you (falls back to the whole programme)', () {
      expect(isForYou(['data'], {}), isFalse);
    });

    test('any shared interest matches', () {
      expect(isForYou(['data', 'eff'], {'eff'}), isTrue);
      expect(isForYou(['prog'], {'eff', 'data'}), isFalse);
    });
  });
}
