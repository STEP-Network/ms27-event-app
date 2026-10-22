import 'package:timezone/timezone.dart' as tz;

import 'event_config.dart';

/// The event's calendar day and zone — Thursday 28 January 2027, The Hangar,
/// Copenhagen by default, but editable: every member here reads the live
/// `content/event_config` document through [EventConfigScope], which
/// `bootstrap()` seeds from the cache before the first frame and
/// `eventConfigProvider` keeps in step afterwards.
///
/// Programme times are absolute instants (UTC from the API); this is the day
/// and zone used to anchor the mock fixtures' `HH:MM` strings, the dev clock
/// chips and the meeting window (which is defined in minutes of the event day).
///
/// Prefer `ref.watch(eventConfigProvider)` in widgets and providers so they
/// rebuild when the document changes; this static facade is for model
/// `fromJson`, pure logic and the mock server, which cannot watch anything.
abstract final class EventDate {
  static EventConfig get config => EventConfigScope.current;

  static int get year => config.year;
  static int get month => config.month;
  static int get day => config.day;

  /// Copenhagen is a backward link to Europe/Berlin in current tzdata, so the app
  /// loads the `latest_all` database (the trimmed sets drop the alias).
  static String get timezoneName => config.timezoneName;
  static String get doorsOpen => config.doorsOpenAt;

  /// `2027-01-28`, the shape `event_config.eventDate` uses.
  static String get isoDate => config.isoDate;

  static tz.Location get location => config.location;

  /// Midnight at the start of the event day.
  static tz.TZDateTime get midnight => config.midnight;

  /// Midnight after the event day: from here on the app is "after the event".
  static tz.TZDateTime get endOfDay => config.endOfDay;

  /// Absolute instant for a minutes-of-day value on the event day.
  static tz.TZDateTime at(int minutesOfDay) => config.at(minutesOfDay);

  /// Minutes of the event day for an instant (negative before, > 1440 after).
  static int minutesOfDay(DateTime instant) => config.minutesOfDay(instant);

  /// Midnight (event zone) of the calendar day a `YYYY-MM-DD` string names;
  /// the event day when the string is missing or malformed.
  static tz.TZDateTime dayFromIso(String? iso) => config.dayFromIso(iso);

  /// `HH:MM` on a given day (event zone) as a UTC instant. `24:00` is the
  /// following midnight.
  static DateTime onDay(tz.TZDateTime dayMidnight, String hhmm) => config.onDay(dayMidnight, hhmm);

  /// Midnight (event zone) of the calendar day [instant] falls on there.
  static tz.TZDateTime dayOf(DateTime instant) => config.dayOf(instant);

  /// True when [instant] falls on the event day in the event zone.
  static bool isOnEventDay(DateTime instant) => config.isOnEventDay(instant);
}
