import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/recommendations.dart';
import 'package:ms27_app/core/models/models.dart';

Person p(String id, String group, List<String> interests) => Person(id: id, name: id, role: '', group: group, colorHex: '#000000', interests: interests);

void main() {
  final people = [
    p('p1', 'agency', ['prog', 'data']),
    p('p2', 'adv', ['retail', 'eff']),
    p('p3', 'speaker', ['data', 'eff', 'retail']),
    p('p4', 'media', ['data']),
    p('p5', 'adv', ['retail', 'data']),
    p('p6', 'media', ['tv']),
  ];

  test('ranks by shared interests ×3, drops zero scores, keeps directory order on ties, max 3', () {
    final out = rankPeople(people: people, myInterests: {'data', 'retail'});
    expect(out.map((r) => r.personId).toList(), ['p5', 'p1', 'p2']);
    expect(out.first.score, 6);
    expect(out.first.sharedInterests, ['retail', 'data']);
  });

  test('never speakers, never excluded ids (contacts / open meetings); empty without interests', () {
    final out = rankPeople(people: people, myInterests: {'data', 'retail'}, excludeIds: {'p5', 'p1'});
    expect(out.map((r) => r.personId).toList(), ['p2', 'p4']);
    expect(out.any((r) => r.personId == 'p3'), isFalse);
    expect(rankPeople(people: people, myInterests: const {}), isEmpty);
  });
}
