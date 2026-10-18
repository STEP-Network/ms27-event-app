/// Half-open interval overlap: `[aStart, aEnd)` and `[bStart, bEnd)` clash when
/// `aStart < bEnd && bStart < aEnd`. Back-to-back items (10:00–10:30, 10:30–11:00) do
/// not clash.
bool overlaps(DateTime aStart, DateTime aEnd, DateTime bStart, DateTime bEnd) =>
    aStart.isBefore(bEnd) && bStart.isBefore(aEnd);

/// The same rule for minutes-of-day intervals (meeting slots and busy blocks,
/// which the meeting window defines in minutes of the event day).
bool overlapsMinutes(int aStart, int aEnd, int bStart, int bEnd) => aStart < bEnd && bStart < aEnd;

/// Anything with an absolute start and end.
abstract interface class Timed {
  DateTime get startsAt;
  DateTime get endsAt;
}

/// Items from [candidates] that overlap `[start, end)`, excluding [exceptId].
List<T> overlapping<T extends Timed>(
  Iterable<T> candidates,
  DateTime start,
  DateTime end, {
  String? exceptId,
  String Function(T)? idOf,
}) => [
  for (final c in candidates)
    if ((exceptId == null || idOf == null || idOf(c) != exceptId) &&
        overlaps(start, end, c.startsAt, c.endsAt))
      c,
];
