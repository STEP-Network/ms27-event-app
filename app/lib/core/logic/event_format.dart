import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

import '../clock/event_date.dart';

/// Dates and times shown to attendees: always on the event's clock
/// (Europe/Copenhagen, whatever the phone's zone) and in the active UI locale,
/// 24-hour. Danish follows the national conventions ("torsdag den 28. januar
/// 2027", "28. jan.").
abstract final class EventFormat {
  static tz.TZDateTime inEventZone(DateTime instant) => tz.TZDateTime.from(instant, EventDate.location);

  static bool _da(String locale) => locale.toLowerCase().startsWith('da');

  static String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  static String _two(int n) => n.toString().padLeft(2, '0');

  /// Pass card: "Thu 28 Jan 2027" / "Tor. 28. jan. 2027".
  static String dateShort(String locale) =>
      _cap(DateFormat(_da(locale) ? 'EEE d. MMM yyyy' : 'EEE d MMM yyyy', locale).format(EventDate.midnight));

  /// Hero lines: "Thursday 28 January 2027" / "Torsdag den 28. januar 2027".
  static String dateLong(String locale) =>
      _cap(DateFormat(_da(locale) ? "EEEE 'den' d. MMMM yyyy" : 'EEEE d MMMM yyyy', locale).format(EventDate.midnight));

  /// "28 Jan 2027" / "28. jan. 2027" for an instant that is not necessarily on
  /// the event day — a block made last week, say. Everything else in the app
  /// is about one day and formats from [EventDate.midnight]; this one takes
  /// the instant it is given.
  static String dateOf(DateTime instant, String locale) =>
      DateFormat(_da(locale) ? 'd. MMM yyyy' : 'd MMM yyyy', locale).format(inEventZone(instant));

  /// "09:28" on the event clock. Always `HH:mm`: the programme's own times are
  /// written that way, so the Danish CLDR "09.28" would look inconsistent.
  static String time(DateTime instant, String locale) => DateFormat('HH:mm', locale).format(inEventZone(instant));

  /// Locale-free `HH:mm` on the event clock (programme rows, My day gutter,
  /// share-kit `{sessWhere}`). Digits are the same in every supported locale.
  static String hhmm(DateTime instant) {
    final t = inEventZone(instant);
    return '${_two(t.hour)}:${_two(t.minute)}';
  }

  /// `"09:40–10:10"` on the event clock.
  static String range(DateTime start, DateTime end) => '${hhmm(start)}–${hhmm(end)}';

  /// "28 Jan" / "28. jan." for inbox rows older than yesterday.
  static String dayMonth(DateTime instant, String locale) => DateFormat.MMMd(locale).format(inEventZone(instant));

  /// "Fri 29 Jan" / "Fre. 29. jan.": programme group headers for sessions that
  /// are not on the event day.
  static String weekdayDayMonth(DateTime instant, String locale) =>
      _cap(DateFormat(_da(locale) ? 'EEE d. MMM' : 'EEE d MMM', locale).format(inEventZone(instant)));
}
