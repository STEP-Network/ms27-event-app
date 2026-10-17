import '../../../core/logic/next_up.dart';
import '../../../core/models/models.dart';

/// Who the feedback goes to (prototype `fbName` / `askName`): the named
/// speaker, "the panel", "the hosts", or "the speaker" when not announced.
enum FeedbackRecipient { speaker, panel, hosts, unannounced }

FeedbackRecipient feedbackRecipientOf(Session s) {
  if (RegExp('announced').hasMatch(s.who)) return FeedbackRecipient.unannounced;
  if (s.who.startsWith('Panel')) return FeedbackRecipient.panel;
  if (s.who.startsWith('Hosts')) return FeedbackRecipient.hosts;
  return FeedbackRecipient.speaker;
}

/// Prototype `canRate` + the API's rule: in my agenda (added/booked), not a
/// break, ended, and before `event_config.ratingWindowClosesAt`.
bool canRateSession(
  Session s, {
  required bool mine,
  required int nowMin,
  DateTime? now,
  DateTime? windowClosesAt,
}) {
  if (s.isBreak || !mine || !isPast(s, nowMin)) return false;
  if (windowClosesAt != null && now != null && now.isAfter(windowClosesAt)) return false;
  return true;
}

/// Prototype `toRate`: rateable sessions without a rating, latest first.
List<Session> rateableSessions(
  List<Session> sessions, {
  required Set<String> mine,
  required Set<String> rated,
  required int nowMin,
  DateTime? now,
  DateTime? windowClosesAt,
}) => [
  for (final s in sessions)
    if (!rated.contains(s.id) && canRateSession(s, mine: mine.contains(s.id), nowMin: nowMin, now: now, windowClosesAt: windowClosesAt)) s,
]..sort((a, b) => b.endMin.compareTo(a.endMin));

/// `ratingWindowClosesAt` from the event config document, if published.
DateTime? ratingWindowOf(Map<String, Object?>? eventConfig) => DateTime.tryParse((eventConfig?['ratingWindowClosesAt'] as String?) ?? '');

/// Star validation for the sheet: 1–5 required, up to 10 tags, comment ≤ 1000.
String? ratingValidationError(int stars, {int tagCount = 0, String comment = ''}) {
  if (stars < 1 || stars > 5) return 'stars';
  if (tagCount > 10) return 'tags';
  if (comment.trim().length > 1000) return 'comment';
  return null;
}
