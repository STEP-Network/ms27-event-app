import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/app_localizations.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/deeplinks/payload_router.dart';
import 'package:ms27_app/core/logic/day_items.dart';
import 'package:ms27_app/core/logic/reminders.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/notifications/reminder_copy.dart';
import 'package:ms27_app/features/program/presentation/session_labels.dart';

import '../support/pump_app.dart';

DayItem item(String id, String start, {String title = '', String loc = 'main'}) {
  ensureTimeZones();
  return DayItem(
    id: id,
    kind: DayItemKind.main,
    startsAt: EventDate.at(mins(start)),
    endsAt: EventDate.at(mins(start) + 30),
    title: title.isEmpty ? id : title,
    subtitle: 'Main Stage',
    loc: loc,
  );
}

void main() {
  setUpAll(ensureTimeZones);
  const lead = Duration(minutes: 10);

  /// The scheduler's own builders — `ReminderCopy` is what `_desired()` passes
  /// to `planReminders`, so the tests see the production copy and payload.
  List<ReminderPlan> plan(List<DayItem> items, String now, {bool enabled = true, String lang = 'en'}) {
    final l10n = lookupAppLocalizations(Locale(lang));
    return planReminders(
      items: items,
      now: EventDate.at(mins(now)),
      enabled: enabled,
      lead: lead,
      title: (i) => ReminderCopy.title(l10n, lead.inMinutes, i),
      body: ReminderCopy.body,
      payload: ReminderCopy.payload,
    );
  }

  test('ids are stable, positive 31-bit hashes of the item id', () {
    expect(reminderId('m3'), reminderId('m3'));
    expect(reminderId('m3'), isNot(reminderId('m4')));
    expect(reminderId('mt-p2'), inInclusiveRange(0, 0x7FFFFFFF));
  });

  test('plans one reminder per future item at start − 10 min, none when off or already due', () {
    final items = [item('m1', '09:00'), item('m3', '09:40', title: 'Attention'), item('b5', '14:30')];
    final plans = plan(items, '09:28');
    expect(plans.map((p) => p.itemId), ['m3', 'b5']);
    expect(plans.first.at, EventDate.at(mins('09:30')));
    expect(plan(items, '09:28', enabled: false), isEmpty);
    expect(plan(items, '09:31').map((p) => p.itemId), ['b5']);
  });

  group('production copy', () {
    test('the title names the item and the body the place, in the UI language', () {
      final p = plan([item('m3', '09:40', title: 'Attention')], '09:00').single;
      expect(p.title, 'Starting in 10 min: Attention');
      expect(p.body, 'Main Stage');
      final da = plan([item('m3', '09:40', title: 'Attention')], '09:00', lang: 'da').single;
      expect(da.title, 'Starter om 10 min: Attention');
    });

    test('the body falls back to the time range only when there is no subtitle', () {
      final bare = DayItem(
        id: 'x',
        kind: DayItemKind.main,
        startsAt: EventDate.at(mins('09:40')),
        endsAt: EventDate.at(mins('10:10')),
        title: 'Untitled',
        subtitle: '',
      );
      expect(ReminderCopy.body(bare), '09:40–10:10');
    });

    test('the payload carries the map location, not the title, and resolves', () {
      final p = plan([item('mc6', '13:00', title: 'Hands-on with retail media', loc: 'viper')], '09:00').single;
      expect(p.payload, 'ms27://more/map?loc=viper');
      expect(PayloadRouter.resolveLink(p.payload), '/more/map?loc=viper');
      // The title used to be the payload; `MapLocation.matches` cannot resolve it.
      expect(p.payload, isNot(contains('Hands-on')));
    });

    test('an item without a location still opens the map at its default floor', () {
      final p = plan([item('m1', '09:40', loc: '')], '09:00').single;
      expect(PayloadRouter.resolveLink(p.payload), '/more/map');
    });
  });

  group('buildDayItems labels and locations (what the providers pass)', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    const lists = EventLists(tracks: [LabelledId(id: 'pm', label: 'Insights, Growth & Innovation')]);

    List<DayItem> build({List<Session> sessions = const [], List<Meeting> meetings = const [], Map<String, Person> people = const {}}) =>
        buildDayItems(
          sessions: sessions,
          mineSessionIds: {for (final s in sessions) s.id},
          meetings: meetings,
          people: people,
          subtitleFor: (s) => s.placeLabel(l10n, lists),
          meetingSubtitle: (m) => l10n.meetingWith(m.shortLocation),
        );

    test('a masterclass reminder names the room and links to it', () {
      final session = makeSession('mc6', '13:00', '14:00', kind: SessionKind.masterclass, room: 'Viper', title: 'Retail media');
      final day = build(sessions: [session]).single;
      expect(day.subtitle, 'Viper, 1st floor');
      expect(day.loc, session.loc);
      expect(ReminderCopy.body(day), 'Viper, 1st floor');
    });

    test('a breakout reminder names its stage', () {
      final session = makeSession('b5', '14:30', '15:00', kind: SessionKind.breakout, track: 'pm', title: 'Incrementality');
      final day = build(sessions: [session]).single;
      expect(day.subtitle, 'Insights, Growth & Innovation stage');
    });

    test('a meeting reminder names the place and keeps it as the map location', () {
      const meeting = Meeting(
        id: 'mt-p2',
        personId: 'p2',
        direction: MeetingDirection.outgoing,
        status: MeetingStatus.accepted,
        startMin: 11 * 60,
        location: 'Meeting lounge A, expo floor',
      );
      const mette = Person(id: 'p2', name: 'Mette Holm', role: 'Head of Media', group: 'adv', colorHex: '#A069B4', company: 'Nordic Media');
      final day = build(meetings: const [meeting], people: const {'p2': mette}).single;
      expect(day.subtitle, 'Meeting, lounge A');
      expect(day.loc, 'Meeting lounge A, expo floor');
      expect(ReminderCopy.title(l10n, 10, day), startsWith('Starting in 10 min: Mette Holm'));
    });
  });

  test('diff cancels dropped or moved reminders and schedules new or moved ones only', () {
    final before = plan([item('m1', '10:00'), item('m3', '11:00'), item('b5', '14:30')], '08:00');
    final current = {for (final p in before) p.id: p.at};
    final after = plan([item('m3', '11:00'), item('b5', '15:00'), item('mc6', '15:15')], '08:00');
    final diff = diffReminders(current, after);
    expect(diff.cancel.toSet(), {reminderId('m1'), reminderId('b5')});
    expect(diff.schedule.map((p) => p.itemId), ['b5', 'mc6']);
    final nothing = diffReminders({for (final p in after) p.id: p.at}, after);
    expect(nothing.cancel, isEmpty);
    expect(nothing.schedule, isEmpty);
  });
}
