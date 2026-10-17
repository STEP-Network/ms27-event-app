/// Whole-number percentages per option that always sum to 100 (largest
/// remainder), so the bars never read 33/33/33 = 99. Empty or zero totals
/// give zeros.
List<int> pollPercentages(List<int> counts) {
  final total = counts.fold<int>(0, (a, b) => a + b);
  if (total <= 0) return List<int>.filled(counts.length, 0);
  final exact = [for (final c in counts) c * 100 / total];
  final floors = [for (final e in exact) e.floor()];
  var remainder = 100 - floors.fold<int>(0, (a, b) => a + b);
  final order = List<int>.generate(counts.length, (i) => i)..sort((a, b) => (exact[b] - floors[b]).compareTo(exact[a] - floors[a]));
  for (final i in order) {
    if (remainder <= 0) break;
    floors[i]++;
    remainder--;
  }
  return floors;
}

/// Question text rule (`POST /sessions/:id/questions`): 1–200 characters.
const questionMaxLength = 200;

String? questionValidationError(String text) {
  final t = text.trim();
  if (t.isEmpty) return 'empty';
  if (t.length > questionMaxLength) return 'too_long';
  return null;
}

/// NPS rule (`PUT /me/nps`): a score 0–10 must be picked; comment ≤ 1000.
String? npsValidationError(int? score, {String comment = ''}) {
  if (score == null || score < 0 || score > 10) return 'score';
  if (comment.trim().length > 1000) return 'comment';
  return null;
}
