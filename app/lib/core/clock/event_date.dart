import 'package:timezone/timezone.dart' as tz;

/// Thursday 28 January 2027, The Hangar, Copenhagen. Programme times are
/// absolute instants (UTC from the API); this is the event's calendar day and
/// zone, used to anchor the mock fixtures' `HH:MM` strings, the dev clock chips
/// and the meeting window (which is defined in minutes of the event day).
abstract final class EventDate {
  static const year = 2027;
  static const month = 1;
  static const day = 28;
  /// Copenhagen is a backward link to Europe/Berlin in current tzdata, so the app
  /// loads the `latest_all` database (the trimmed sets drop the alias).
  static const timezoneName = 'Europe/Copenhagen';
  static const doorsOpen = '08:00';

  /// `2027-01-28`, the shape `event_config.eventDate` uses.
  static const isoDate = '2027-01-28';

  static tz.Location get location => tz.getLocation(timezoneName);

  /// Midnight at the start of the event day.
  static tz.TZDateTime get midnight => tz.TZDateTime(location, year, month, day);

  /// Midnight after the event day: from here on the app is "after the event".
  static tz.TZDateTime get endOfDay => tz.TZDateTime(location, year, month, day + 1);

  /// Absolute instant for a minutes-of-day value on the event day.
  static tz.TZDateTime at(int minutesOfDay) => midnight.add(Duration(minutes: minutesOfDay));

  /// Minutes of the event day for an instant (negative before, > 1440 after).
  static int minutesOfDay(DateTime instant) =>
      tz.TZDateTime.from(instant, location).difference(midnight).inMinutes;

  /// Midnight (event zone) of the calendar day a `YYYY-MM-DD` string names;
  /// the event day when the string is missing or malformed.
  static tz.TZDateTime dayFromIso(String? iso) {
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch((iso ?? '').trim());
    if (m == null) return midnight;
    return tz.TZDateTime(location, int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
  }

  /// `HH:MM` on a given day (event zone) as a UTC instant. `24:00` is the
  /// following midnight.
  static DateTime onDay(tz.TZDateTime dayMidnight, String hhmm) {
    final parts = hhmm.split(':');
    if (parts.length != 2) throw FormatException('Expected HH:MM', hhmm);
    return dayMidnight.add(Duration(hours: int.parse(parts[0]), minutes: int.parse(parts[1]))).toUtc();
  }

  /// Midnight (event zone) of the calendar day [instant] falls on there.
  static tz.TZDateTime dayOf(DateTime instant) {
    final local = tz.TZDateTime.from(instant, location);
    return tz.TZDateTime(location, local.year, local.month, local.day);
  }

  /// True when [instant] falls on the event day in the event zone.
  static bool isOnEventDay(DateTime instant) {
    final local = tz.TZDateTime.from(instant, location);
    return local.year == year && local.month == month && local.day == day;
  }
}
