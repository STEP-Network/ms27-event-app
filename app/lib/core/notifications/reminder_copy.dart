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

  /// `ms27://more/map?loc=<loc>` built from the entry's map location — the
  /// session title could never be resolved by `MapLocation.matches`. Without a
  /// location the reminder opens the map at its default floor.
  static String payload(DayItem item) => PayloadRouter.mapLink(item.loc);
}
