import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/logic/day_items.dart';
import 'package:ms27_app/core/logic/reminders.dart';
import 'package:ms27_app/core/logic/time.dart';

import '../support/pump_app.dart';

DayItem item(String id, String start, {String title = ''}) {
  ensureTimeZones();
  return DayItem(id: id, kind: DayItemKind.main, startsAt: EventDate.at(mins(start)), endsAt: EventDate.at(mins(start) + 30), title: title.isEmpty ? id : title, subtitle: 'Main Stage');
}

void main() {
  setUpAll(ensureTimeZones);
  const lead = Duration(minutes: 10);

  List<ReminderPlan> plan(List<DayItem> items, String now, {bool enabled = true}) => planReminders(
    items: items,
    now: EventDate.at(mins(now)),
    enabled: enabled,
    lead: lead,
    title: (i) => 'Starting soon: ${i.title}',
    body: (i) => i.subtitle,
    payload: (i) => 'ms27://more/map?loc=${i.subtitle}',
  );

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
    expect(plans.first.title, 'Starting soon: Attention');
    expect(plans.first.payload, 'ms27://more/map?loc=Main Stage');
    expect(plan(items, '09:28', enabled: false), isEmpty);
    expect(plan(items, '09:31').map((p) => p.itemId), ['b5']);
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
