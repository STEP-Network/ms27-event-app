import '../models/models.dart';

/// Local stand-in for `GET /recommendations/people`, scoring the same three
/// factors as the server (`lib/app/domain/recommendations.ts`) so the offline
/// list is the online list's order, not a weaker guess:
///
///   shared interest           3 points each
///   shared My-day session     2 points each
///   complementary work type   1 point (advertiser ↔ agency / media)
///
/// Dropped before scoring: myself, speakers (not meetable), profiles hidden
/// from the directory, saved contacts — anyone already met — and anyone with
/// an open meeting, all passed in [excludeIds]. Zero scores never surface, and
/// ties break on the person id, as on the server, so the order is stable
/// between polls and matches what the server would have sent.
const recommendationWeights = (interest: 3, session: 2, role: 1);

/// Work-type slugs come from `list_items` `company_types` (seed: adv, agency,
/// media, tech, other). The advertiser spellings differ between fixtures, so
/// both are accepted.
const complementaryWorkTypes = <String, List<String>>{
  'adv': ['agency', 'media'],
  'advertiser': ['agency', 'media'],
  'agency': ['adv', 'advertiser'],
  'media': ['adv', 'advertiser'],
};

/// True when the two work types sit on opposite sides of the table.
bool isComplementaryWorkType(String? mine, String? theirs) {
  if (mine == null || theirs == null || mine.isEmpty || theirs.isEmpty) return false;
  return (complementaryWorkTypes[mine.toLowerCase()] ?? const []).contains(theirs.toLowerCase());
}

/// One candidate's score and the reasons behind it.
({int score, List<String> sharedInterests, int sharedSessions, String? complementaryWorkType}) scorePerson(
  Person other, {
  required Set<String> myInterests,
  Set<String> mySessionIds = const {},
  String? myWorkType,
}) {
  final sharedInterests = {...other.interests}.where(myInterests.contains).toList()..sort();
  final sharedSessions = {...other.sessionIds}.where(mySessionIds.contains).length;
  final role = isComplementaryWorkType(myWorkType, other.group);
  return (
    score:
        sharedInterests.length * recommendationWeights.interest +
        sharedSessions * recommendationWeights.session +
        (role ? recommendationWeights.role : 0),
    sharedInterests: sharedInterests,
    sharedSessions: sharedSessions,
    complementaryWorkType: role ? other.group : null,
  );
}

/// "People you should meet": the top [max] by score, then by id.
List<Recommendation> rankPeople({
  required List<Person> people,
  required Set<String> myInterests,
  Set<String> mySessionIds = const {},
  String? myWorkType,
  String myId = '',
  Set<String> excludeIds = const {},
  int max = 3,
}) {
  final scored = <Recommendation>[];
  for (final p in people) {
    if (p.id == myId || p.isSpeaker || !p.directoryVisible || excludeIds.contains(p.id)) continue;
    final s = scorePerson(p, myInterests: myInterests, mySessionIds: mySessionIds, myWorkType: myWorkType);
    if (s.score <= 0) continue;
    scored.add(
      Recommendation(
        personId: p.id,
        person: p,
        sharedInterests: s.sharedInterests,
        sharedSessions: s.sharedSessions,
        complementaryWorkType: s.complementaryWorkType,
        score: s.score,
      ),
    );
  }
  scored.sort((a, b) => b.score != a.score ? b.score.compareTo(a.score) : a.personId.compareTo(b.personId));
  return scored.take(max).toList();
}
