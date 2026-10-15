import '../models/models.dart';

/// The attendee's next session that has not started yet (prototype `next`): the
/// earliest of their sessions with `start >= now`.
Session? nextUp(List<Session> sessions, Set<String> mineIds, int nowMin) {
  Session? best;
  for (final s in sessions) {
    if (!mineIds.contains(s.id) || s.startMin < nowMin) continue;
    if (best == null || s.startMin < best.startMin) best = s;
  }
  return best;
}

bool isLive(Session s, int nowMin) => s.startMin <= nowMin && nowMin < s.endMin;

bool isPast(Session s, int nowMin) => s.endMin <= nowMin;

/// Live rows shown on the programme: Main Stage sessions and anything the attendee
/// added, never breaks.
List<Session> liveNow(List<Session> sessions, Set<String> mineIds, int nowMin) => [
  for (final s in sessions)
    if (s.kind != SessionKind.info && isLive(s, nowMin) && (s.kind == SessionKind.main || mineIds.contains(s.id))) s,
];
