import '../models/models.dart';

/// Local stand-in for `GET /recommendations/people`, scoring the same factors
/// as the server (`lib/app/domain/recommendations.ts`) so the offline list is
/// the online list's order, not a weaker guess.
///
/// Spec §4.12 originally ranked "(1) shared interests, (2) sessions both have
/// in My day, (3) complementary roles" as a PRIORITY order. Interests left
/// the app on 2026-12-22, so the order is now: shared sessions first, a
/// complementary role as the tiebreak. The 2 / 1 score below is still
/// computed and shown, but priority order decides, as it has since
/// 2026-10-27.
///
/// Dropped before scoring: myself, speakers (not meetable), profiles hidden
/// from the directory, saved contacts — anyone already met — and anyone with
/// an open meeting, all passed in [excludeIds]. Zero scores never surface, and
/// ties break on the person id, as on the server, so the order is stable
/// between polls and matches what the server would have sent.
const recommendationWeights = (session: 2, role: 1);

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
({int score, int sharedSessions, String? complementaryWorkType}) scorePerson(
  Person other, {
  Set<String> mySessionIds = const {},
  String? myWorkType,
}) {
  // Intersect even though the server already sent the overlap: the mock
  // fixtures carry a whole agenda, and a server that one day sent more than
  // the overlap must not be able to widen the score.
  final sharedSessions = {...other.sharedSessionIds}.where(mySessionIds.contains).length;
  final role = isComplementaryWorkType(myWorkType, other.group);
  return (
    score: sharedSessions * recommendationWeights.session + (role ? recommendationWeights.role : 0),
    sharedSessions: sharedSessions,
    complementaryWorkType: role ? other.group : null,
  );
}

/// "People you should meet": the top [max] by score, then by id.
List<Recommendation> rankPeople({
  required List<Person> people,
  Set<String> mySessionIds = const {},
  String? myWorkType,
  String myId = '',
  Set<String> excludeIds = const {},
  int max = 3,
}) {
  final scored = <Recommendation>[];
  for (final p in people) {
    if (p.id == myId || p.isSpeaker || !p.directoryVisible || excludeIds.contains(p.id)) continue;
    final s = scorePerson(p, mySessionIds: mySessionIds, myWorkType: myWorkType);
    if (s.score <= 0) continue;
    scored.add(
      Recommendation(
        personId: p.id,
        person: p,
        sharedSessions: s.sharedSessions,
        complementaryWorkType: s.complementaryWorkType,
        score: s.score,
      ),
    );
  }
  scored.sort(compareRecommendations);
  return scored.take(max).toList();
}

/// Spec §4.12's order since 2026-12-22, identical to the server's
/// `compareRecommendations`: shared sessions, then a complementary role, then
/// the id so two polls a minute apart agree.
int compareRecommendations(Recommendation a, Recommendation b) {
  if (a.sharedSessions != b.sharedSessions) return b.sharedSessions.compareTo(a.sharedSessions);
  final aRole = a.complementaryWorkType != null;
  final bRole = b.complementaryWorkType != null;
  if (aRole != bRole) return aRole ? -1 : 1;
  return a.personId.compareTo(b.personId);
}
