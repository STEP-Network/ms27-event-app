import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ms27_app/core/clock/event_clock.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/logic/event_format.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';

import '../support/pump_app.dart';

/// Sessions carry absolute instants; the mock fixtures' `HH:MM` strings are
/// anchored to `event_config.eventDate`, the API's ISO strings are taken as is.
void main() {
  setUpAll(() async {
    ensureTimeZones();
    await initializeDateFormatting('da');
  });

  const proto = {'id': 'm3', 't': '09:40', 'e': '10:10', 'k': 'main', 'title': 'Attention', 'who': 'Karen', 'loc': 'main'};

  test('fixture times become UTC instants on the event day (CET = UTC+1)', () {
    final s = Session.fromPrototypeJson(proto);
    expect(s.startsAt, DateTime.utc(2027, 1, 28, 8, 40));
    expect(s.startsAt.isUtc, isTrue);
    expect(s.endsAt, DateTime.utc(2027, 1, 28, 9, 10));
    expect(s.timeRange, '09:40–10:10');
    expect(s.isOnEventDay, isTrue);
  });

  test('fixtures follow event_config.eventDate when it names another day', () {
    final day = EventDate.dayFromIso('2027-02-04');
    final s = Session.fromPrototypeJson(proto, day: day);
    expect(s.startsAt, DateTime.utc(2027, 2, 4, 8, 40));
    expect(s.startLabel, '09:40');
    expect(s.isOnEventDay, isFalse);
    expect(EventDate.dayFromIso('garbage'), EventDate.midnight, reason: 'malformed → event day');
    expect(EventDate.dayFromIso(null), EventDate.midnight);
  });

  test('24:00 is midnight after the day', () {
    expect(EventDate.onDay(EventDate.midnight, '24:00'), EventDate.endOfDay.toUtc());
    expect(EventDate.at(minutesPerDay).isAtSameMomentAs(EventDate.endOfDay), isTrue);
  });

  test('API instants keep their offset semantics and render on the event clock', () {
    final s = Session.fromApiJson(
      {'id': 'x', 'kind': 'main', 'title': {'en': 'T'}, 'startsAt': '2027-01-29T08:00:00+01:00', 'endsAt': '2027-01-29T08:30:00.000Z'},
      stages: const {},
      speakers: const {},
    );
    expect(s.startsAt, DateTime.utc(2027, 1, 29, 7));
    expect(s.timeRange, '08:00–09:30');
    expect(s.isOnEventDay, isFalse);
    expect(EventFormat.weekdayDayMonth(s.startsAt, 'en'), 'Fri 29 Jan');
    expect(EventFormat.weekdayDayMonth(s.startsAt, 'da'), 'Fre. 29. jan.');
  });

  test('the dev clock is a full instant: chips pin the event day, any instant can be set', () {
    final clock = OverridableEventClock();
    addTearDown(clock.dispose);
    expect(clock.now(), EventDate.at(9 * 60 + 28));
    clock.setEventDayTime(mins('24:00'));
    expect(clock.now().isAtSameMomentAs(EventDate.endOfDay), isTrue);
    final nextDay = DateTime.utc(2027, 1, 29, 9);
    clock.setOverride(nextDay);
    expect(clock.now().isAtSameMomentAs(nextDay), isTrue);
    expect(EventDate.isOnEventDay(clock.now()), isFalse);
    clock.clear();
    expect(clock.isOverridden, isFalse);
  });

  test('ClockPreset.at is 2027-01-28 HH:MM Europe/Copenhagen', () {
    final p = ClockPreset.fromPrototypeJson(const ['13:50', '13:50 debate']);
    expect(p.at, DateTime.utc(2027, 1, 28, 12, 50));
    expect(p.at.isUtc, isTrue);
  });
}
