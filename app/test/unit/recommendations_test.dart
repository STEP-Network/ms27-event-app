import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/recommendations.dart';
import 'package:ms27_app/core/models/models.dart';

/// The same pool and expectations as the server's `recommendations.test.ts`, so
/// the offline list cannot drift away from the online one.
Person person(
  String id, {
  String group = '',
  List<String> interests = const [],
  List<String> sharedSessionIds = const [],
  bool directoryVisible = true,
}) => Person(
  id: id,
  name: id,
  role: '',
  group: group,
  colorHex: '#000000',
  interests: interests,
  sharedSessionIds: sharedSessionIds,
  directoryVisible: directoryVisible,
);

void main() {
  const myInterests = {'prog', 'data', 'retail'};
  const mySessions = {'s1', 's2'};
  const myWorkType = 'adv';

  List<Recommendation> rank(List<Person> pool, {Set<String> exclude = const {}, int max = 3}) => rankPeople(
    people: pool,
    myInterests: myInterests,
    mySessionIds: mySessions,
    myWorkType: myWorkType,
    myId: 'me',
    excludeIds: exclude,
    max: max,
  );

  group('scorePerson', () {
    test('weights shared interests 3, shared sessions 2, complementary role 1 — with reasons', () {
      final s = scorePerson(
        person('a', group: 'agency', interests: ['data', 'prog', 'other'], sharedSessionIds: ['s2', 's9']),
        myInterests: myInterests,
        mySessionIds: mySessions,
        myWorkType: myWorkType,
      );
      expect(s.score, 2 * 3 + 1 * 2 + 1);
      expect(s.sharedInterests, ['data', 'prog'], reason: 'alphabetical, as the server sends them');
      expect(s.sharedSessions, 1);
      expect(s.complementaryWorkType, 'agency');
    });

    test('counts duplicates once and gives no reason for nothing', () {
      final dupes = scorePerson(
        person('a', interests: ['data', 'data'], sharedSessionIds: ['s1', 's1']),
        myInterests: myInterests,
        mySessionIds: mySessions,
        myWorkType: myWorkType,
      );
      expect(dupes.score, 5);
      expect(dupes.sharedInterests, ['data']);
      expect(dupes.sharedSessions, 1);
      expect(dupes.complementaryWorkType, isNull);

      final nothing = scorePerson(person('b'), myInterests: myInterests, mySessionIds: mySessions, myWorkType: myWorkType);
      expect(nothing.score, 0);
      expect(nothing.sharedInterests, isEmpty);
      expect(nothing.sharedSessions, 0);
      expect(nothing.complementaryWorkType, isNull);
    });

    test('an attendee with no interests still gets the other two factors', () {
      final s = scorePerson(
        person('a', group: 'media', sharedSessionIds: ['s1']),
        myInterests: const {},
        mySessionIds: mySessions,
        myWorkType: myWorkType,
      );
      expect(s.score, 3, reason: 'one shared session + a complementary role');
      expect(rank([person('a', group: 'media', sharedSessionIds: ['s1'])]), hasLength(1));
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
      person('tie-b', interests: ['prog']), // 3
      person('tie-a', interests: ['data']), // 3
      person('best', interests: ['prog', 'data'], sharedSessionIds: ['s1']), // 8
      person('role-only', group: 'media'), // 1
      person('hidden', interests: ['prog', 'data', 'retail'], directoryVisible: false),
      person('speaker', group: 'speaker', interests: ['prog', 'data', 'retail']),
      person('contact', interests: ['prog', 'data', 'retail']),
      person('meeting', interests: ['prog', 'data', 'retail']),
      person('me', interests: ['prog', 'data', 'retail']),
      person('zero'),
    ];

    test('excludes self, speakers, hidden profiles, contacts and open-meeting partners; top 3 in the spec order', () {
      final out = rank(pool, exclude: {'contact', 'meeting'});
      expect(out.map((r) => r.personId).toList(), ['best', 'tie-a', 'tie-b']);
      expect(out.first.score, 8);
      expect(out.first.person?.id, 'best', reason: 'the card needs the person attached');
    });

    test('never returns zero-score people and respects the limit', () {
      expect(
        rank(pool, exclude: {'contact', 'meeting'}, max: 10).map((r) => r.personId).toList(),
        ['best', 'tie-a', 'tie-b', 'role-only'],
      );
      expect(rankPeople(people: pool, myInterests: const {}, myId: 'me'), isEmpty, reason: 'nothing in common at all');
    });

    test('is deterministic across calls (stable ties)', () {
      final a = rank(pool, exclude: {'contact', 'meeting'});
      final b = rank(pool.reversed.toList(), exclude: {'contact', 'meeting'});
      expect(a.map((r) => r.personId), b.map((r) => r.personId));
    });

    /// Mirrors `recommendations.test.ts` → "the spec's priority order". Both
    /// sides rank by shared interests first, so the weighted score no longer
    /// decides anything; if these two files ever disagree, the offline list
    /// stops matching what the server would have sent.
    test('one shared interest beats two shared sessions, as the spec orders it', () {
      final out = rank([
        person('sessions', sharedSessionIds: ['s1', 's2']), // score 4
        person('interest', interests: ['data']), //            score 3
      ], max: 10);
      expect(out.map((r) => r.personId).toList(), ['interest', 'sessions']);
      expect(out.first.score, lessThan(out.last.score), reason: 'the sum would have ordered these the other way');
    });

    test('sessions break a tie on interests, then a complementary role', () {
      final out = rank([
        person('c', interests: ['data'], group: 'tech'),
        person('b', interests: ['data'], group: 'media'),
        person('a', interests: ['data'], sharedSessionIds: ['s1'], group: 'tech'),
      ], max: 10);
      expect(out.map((r) => r.personId).toList(), ['a', 'b', 'c']);
    });

    test('the session factor is simply inert while the server omits sharedSessionIds', () {
      final noSessions = [for (final p in pool) p.copyWith(sharedSessionIds: const [])];
      expect(rank(noSessions, exclude: {'contact', 'meeting'}).map((r) => r.personId).toList(), ['best', 'tie-a', 'tie-b']);
      expect(rank(noSessions, exclude: {'contact', 'meeting'}).first.score, 6, reason: 'interests only');
    });
  });
}
