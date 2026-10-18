import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ms27_app/core/logic/event_format.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

/// Dates follow the active locale, times follow Europe/Copenhagen regardless of
/// the machine's zone (the instants below are UTC).
void main() {
  setUpAll(() async {
    tzdata.initializeTimeZones();
    await initializeDateFormatting('da');
    await initializeDateFormatting('en');
  });

  test('event date, English', () {
    expect(EventFormat.dateShort('en'), 'Thu 28 Jan 2027');
    expect(EventFormat.dateLong('en'), 'Thursday 28 January 2027');
  });

  test('event date, Danish conventions', () {
    expect(EventFormat.dateShort('da'), 'Tors. 28. jan. 2027');
    expect(EventFormat.dateLong('da'), 'Torsdag den 28. januar 2027');
  });

  test('times are 24-hour on the Copenhagen clock in both locales', () {
    final winter = DateTime.utc(2027, 1, 28, 8, 5); // CET = UTC+1
    expect(EventFormat.time(winter, 'en'), '09:05');
    expect(EventFormat.time(winter, 'da'), '09:05');
    final summer = DateTime.utc(2026, 7, 1, 15, 30); // CEST = UTC+2
    expect(EventFormat.time(summer, 'en'), '17:30');
    expect(EventFormat.time(summer, 'da'), '17:30');
    // Just before midnight UTC is already the next day in Copenhagen.
    expect(EventFormat.dayMonth(DateTime.utc(2027, 1, 27, 23, 30), 'en'), 'Jan 28');
    expect(EventFormat.dayMonth(DateTime.utc(2027, 1, 27, 23, 30), 'da'), '28. jan.');
  });
}
