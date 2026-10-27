import '../models/models.dart';

/// Local stand-in for `GET /recommendations/people`, scoring the same three
/// factors as the server (`lib/app/domain/recommendations.ts`) so the offline
/// list is the online list's order, not a weaker guess.
///
/// Spec §4.12 ranks "by (1) shared interests, (2) sessions both have in My
/// day, and (3) complementary roles", and both sides now read that as a
/// PRIORITY order: more shared interests always wins, shared sessions break
/// that tie, a complementary role breaks the next. The 3 / 2 / 1 score below
/// is still computed and shown, but it stopped deciding the order on
/// 2026-10-27 — as a sum it put two shared sessions above one shared
/// interest, which the spec does not.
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
  // Intersect even though the server already sent the overlap: the mock
  // fixtures carry a whole agenda, and a server that one day sent more than
  // the overlap must not be able to widen the score.
  final sharedSessions = {...other.sharedSessionIds}.where(mySessionIds.contains).length;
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
  scored.sort(compareRecommendations);
  return scored.take(max).toList();
}

/// Spec §4.12's order, identical to the server's `compareRecommendations`:
/// shared interests, then shared sessions, then a complementary role, then the
/// id so two polls a minute apart agree.
int compareRecommendations(Recommendation a, Recommendation b) {
  if (a.sharedInterests.length != b.sharedInterests.length) return b.sharedInterests.length.compareTo(a.sharedInterests.length);
  if (a.sharedSessions != b.sharedSessions) return b.sharedSessions.compareTo(a.sharedSessions);
  final aRole = a.complementaryWorkType != null;
  final bRole = b.complementaryWorkType != null;
  if (aRole != bRole) return aRole ? -1 : 1;
  return a.personId.compareTo(b.personId);
}
