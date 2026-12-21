import '../../app/l10n/app_localizations.dart';
import '../deeplinks/payload_router.dart';
import '../logic/day_items.dart';

/// What a reminder says and where it goes. Kept apart from
/// `ReminderScheduler` so the unit tests exercise the production builders
/// rather than stand-ins (audit item 6, 2026-10-22).
abstract final class ReminderCopy {
  /// "Starting in 10 min: <title>".
  static String title(AppLocalizations l10n, int leadMinutes, DayItem item) => l10n.reminderTitle(leadMinutes, item.title);

  /// The room / stage / meeting place, falling back to the time range only
  /// when the entry has no subtitle at all.
  static String body(DayItem item) => item.subtitle.isNotEmpty ? item.subtitle : item.timeRange;

  /// Opens the entry itself: the session, the person behind a meeting, or —
  /// when the entry is neither — My day. The venue map, the old target, left
  /// the app on 2026-12-21.
  static String payload(DayItem item) => item.sessionId != null
      ? '${PayloadRouter.scheme}://day/session/${item.sessionId}'
      : item.personId != null
          ? '${PayloadRouter.scheme}://day/person/${item.personId}'
          : '${PayloadRouter.scheme}://day';
}
