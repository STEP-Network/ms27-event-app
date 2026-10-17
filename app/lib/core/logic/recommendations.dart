import '../models/models.dart';

/// Local stand-in for `GET /recommendations/people` (plan: shared interests ×3,
/// never speakers, hidden profiles, saved contacts or anyone with an open
/// meeting; top 3, zero scores dropped, ties keep directory order).
List<Recommendation> rankPeople({
  required List<Person> people,
  required Set<String> myInterests,
  Set<String> excludeIds = const {},
  int max = 3,
}) {
  if (myInterests.isEmpty) return const [];
  final scored = <Recommendation>[
    for (final p in people)
      if (!p.isSpeaker && !excludeIds.contains(p.id))
        Recommendation(
          personId: p.id,
          person: p,
          sharedInterests: [for (final i in p.interests) if (myInterests.contains(i)) i],
          score: 3 * p.interests.where(myInterests.contains).length,
        ),
  ]..removeWhere((r) => r.score == 0);
  // Stable sort: equal scores keep the directory order.
  final indexed = scored.indexed.toList()..sort((a, b) => b.$2.score != a.$2.score ? b.$2.score.compareTo(a.$2.score) : a.$1.compareTo(b.$1));
  return [for (final (_, r) in indexed.take(max)) r];
}
