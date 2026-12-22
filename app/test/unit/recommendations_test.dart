import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/recommendations.dart';
import 'package:ms27_app/core/models/models.dart';

/// The same pool and expectations as the server's `recommendations.test.ts`, so
/// the offline list cannot drift away from the online one. Interests left the
/// scoring on 2026-12-22: shared sessions decide, a complementary role breaks
/// the tie.
Person person(
  String id, {
  String group = '',
  List<String> sharedSessionIds = const [],
  bool directoryVisible = true,
}) => Person(
  id: id,
  name: id,
  role: '',
  group: group,
  colorHex: '#000000',
  sharedSessionIds: sharedSessionIds,
  directoryVisible: directoryVisible,
);

void main() {
  const mySessions = {'s1', 's2'};
  const myWorkType = 'adv';

  List<Recommendation> rank(List<Person> pool, {Set<String> exclude = const {}, int max = 3}) => rankPeople(
    people: pool,
    mySessionIds: mySessions,
    myWorkType: myWorkType,
    myId: 'me',
    excludeIds: exclude,
    max: max,
  );

  group('scorePerson', () {
    test('weights shared sessions 2, complementary role 1 — with reasons', () {
      final s = scorePerson(
        person('a', group: 'agency', sharedSessionIds: ['s2', 's9']),
        mySessionIds: mySessions,
        myWorkType: myWorkType,
      );
      expect(s.score, 1 * 2 + 1);
      expect(s.sharedSessions, 1);
      expect(s.complementaryWorkType, 'agency');
    });

    test('counts duplicates once and gives no reason for nothing', () {
      final dupes = scorePerson(
        person('a', sharedSessionIds: ['s1', 's1']),
        mySessionIds: mySessions,
        myWorkType: myWorkType,
      );
      expect(dupes.score, 2);
      expect(dupes.sharedSessions, 1);
      expect(dupes.complementaryWorkType, isNull);

      final nothing = scorePerson(person('b'), mySessionIds: mySessions, myWorkType: myWorkType);
      expect(nothing.score, 0);
      expect(nothing.sharedSessions, 0);
      expect(nothing.complementaryWorkType, isNull);
    });
  });

  group('isComplementaryWorkType', () {
    test('advertiser ↔ agency / media, nothing else', () {
      expect(isComplementaryWorkType('adv', 'agency'), isTrue);
      expect(isComplementaryWorkType('adv', 'media'), isTrue);
      expect(isComplementaryWorkType('agency', 'adv'), isTrue);
      expect(isComplementaryWorkType('media', 'ADV'), isTrue);
      expect(isComplementaryWorkType('agency', 'media'), isFalse);
      expect(isComplementaryWorkType('tech', 'adv'), isFalse);
      expect(isComplementaryWorkType(null, 'adv'), isFalse);
      expect(isComplementaryWorkType('', 'adv'), isFalse);
    });
  });

  group('rankPeople', () {
    final pool = [
      person('best', sharedSessionIds: ['s1', 's2'], group: 'media'), // 5
      person('one-session', sharedSessionIds: ['s1']), //               2
      person('role-only', group: 'media'), //                           1
      person('hidden', sharedSessionIds: ['s1', 's2'], directoryVisible: false),
      person('speaker', group: 'speaker', sharedSessionIds: ['s1', 's2']),
      person('contact', sharedSessionIds: ['s1', 's2']),
      person('meeting', sharedSessionIds: ['s1', 's2']),
      person('me', sharedSessionIds: ['s1', 's2']),
      person('zero'),
    ];

    test('excludes self, speakers, hidden profiles, contacts and open-meeting partners; top 3 in the spec order', () {
      final out = rank(pool, exclude: {'contact', 'meeting'});
      expect(out.map((r) => r.personId).toList(), ['best', 'one-session', 'role-only']);
      expect(out.first.score, 5);
      expect(out.first.person?.id, 'best', reason: 'the card needs the person attached');
    });

    test('never returns zero-score people and respects the limit', () {
      expect(
        rank(pool, exclude: {'contact', 'meeting'}, max: 10).map((r) => r.personId).toList(),
        ['best', 'one-session', 'role-only'],
      );
      expect(rankPeople(people: [person('zero')], myId: 'me'), isEmpty, reason: 'nothing in common at all');
    });

    test('is deterministic across calls (stable ties)', () {
      final a = rank(pool, exclude: {'contact', 'meeting'});
      final b = rank(pool.reversed.toList(), exclude: {'contact', 'meeting'});
      expect(a.map((r) => r.personId), b.map((r) => r.personId));
    });

    /// Mirrors `recommendations.test.ts` → "the spec's priority order". Both
    /// sides rank by shared sessions first; if these two files ever disagree,
    /// the offline list stops matching what the server would have sent.
    test('one shared session beats a complementary role, and ties break on the role then the id', () {
      final out = rank([
        person('role', group: 'media'), //                  score 1
        person('session', sharedSessionIds: ['s1']), //     score 2
        person('tie-b', sharedSessionIds: ['s1']), //       score 2
        person('tie-role', sharedSessionIds: ['s1'], group: 'agency'), // 3
      ], max: 10);
      expect(out.map((r) => r.personId).toList(), ['tie-role', 'session', 'tie-b', 'role']);
    });
  });
}
