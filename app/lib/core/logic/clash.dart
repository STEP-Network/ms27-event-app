/// Half-open interval overlap: `[aStart, aEnd)` and `[bStart, bEnd)` clash when
/// `aStart < bEnd && bStart < aEnd`. Back-to-back items (10:00–10:30, 10:30–11:00) do
/// not clash.
bool overlaps(int aStart, int aEnd, int bStart, int bEnd) => aStart < bEnd && bStart < aEnd;

/// Anything with a start and end in minutes of day.
abstract interface class Timed {
  int get startMin;
  int get endMin;
}

/// Items from [candidates] that overlap `[startMin, endMin)`, excluding [exceptId].
List<T> overlapping<T extends Timed>(
  Iterable<T> candidates,
  int startMin,
  int endMin, {
  String? exceptId,
  String Function(T)? idOf,
}) => [
  for (final c in candidates)
    if ((exceptId == null || idOf == null || idOf(c) != exceptId) &&
        overlaps(startMin, endMin, c.startMin, c.endMin))
      c,
];
