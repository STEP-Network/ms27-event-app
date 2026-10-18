import '../models/models.dart';

/// The attendee's next session that has not started yet (prototype `next`): the
/// earliest of their sessions with `start >= now`.
Session? nextUp(List<Session> sessions, Set<String> mineIds, DateTime now) {
  Session? best;
  for (final s in sessions) {
    if (!mineIds.contains(s.id) || s.startsAt.isBefore(now)) continue;
    if (best == null || s.startsAt.isBefore(best.startsAt)) best = s;
  }
  return best;
}

/// Live within `[start, end)`.
bool isLive(Session s, DateTime now) => !s.startsAt.isAfter(now) && now.isBefore(s.endsAt);

/// Ended: `end <= now`.
bool isPast(Session s, DateTime now) => !s.endsAt.isAfter(now);

/// Live rows shown on the programme: Main Stage sessions and anything the attendee
/// added, never breaks.
List<Session> liveNow(List<Session> sessions, Set<String> mineIds, DateTime now) => [
  for (final s in sessions)
    if (s.kind != SessionKind.info && isLive(s, now) && (s.kind == SessionKind.main || mineIds.contains(s.id))) s,
];
