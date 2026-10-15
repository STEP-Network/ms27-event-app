import 'package:timezone/timezone.dart' as tz;

/// Thursday 28 January 2027, The Hangar, Copenhagen. All programme times are minutes
/// of that day in Europe/Copenhagen.
abstract final class EventDate {
  static const year = 2027;
  static const month = 1;
  static const day = 28;
  /// Copenhagen is a backward link to Europe/Berlin in current tzdata, so the app
  /// loads the `latest_all` database (the trimmed sets drop the alias).
  static const timezoneName = 'Europe/Copenhagen';
  static const doorsOpen = '08:00';

  static tz.Location get location => tz.getLocation(timezoneName);

  /// Midnight at the start of the event day.
  static tz.TZDateTime get midnight => tz.TZDateTime(location, year, month, day);

  /// Absolute instant for a minutes-of-day value on the event day.
  static tz.TZDateTime at(int minutesOfDay) => midnight.add(Duration(minutes: minutesOfDay));

  /// Minutes of the event day for an instant (negative before, > 1440 after).
  static int minutesOfDay(DateTime instant) =>
      tz.TZDateTime.from(instant, location).difference(midnight).inMinutes;
}
