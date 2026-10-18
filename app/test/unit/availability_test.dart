import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/logic/availability.dart';
import 'package:ms27_app/core/logic/day_items.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';

import '../support/pump_app.dart';

DayItem item(String id, String t, String e, {DayItemKind kind = DayItemKind.main}) {
  ensureTimeZones();
  return DayItem(id: id, kind: kind, startsAt: EventDate.at(mins(t)), endsAt: EventDate.at(mins(e)), title: id, subtitle: '');
}

void main() {
  setUpAll(ensureTimeZones);
  final day = [item('m3', '09:40', '10:10'), item('mc6', '15:15', '16:15', kind: DayItemKind.masterclass), item('mt-p9', '11:15', '11:45', kind: DayItemKind.meeting)];
  final suggested = ['10:45', '11:15', '12:30', '14:00', '15:00', '16:15'].map(mins).toList();

  group('slot states', () {
    test('your day wins over their busy list; their 30-minute block strikes the slot', () {
      expect(slotStateFor(startMin: mins('11:15'), dayItems: day, theirBusy: [mins('11:15')]), SlotState.busyForMe);
      expect(slotStateFor(startMin: mins('14:00'), dayItems: day, theirBusy: [mins('14:00')]), SlotState.busyForThem);
      expect(slotStateFor(startMin: mins('15:00'), dayItems: day, theirBusy: const []), SlotState.busyForMe);
      expect(slotStateFor(startMin: mins('10:45'), dayItems: day, theirBusy: [mins('14:00')]), SlotState.free);
    });

    test('re-proposing excludes the meeting itself', () {
      expect(slotStateFor(startMin: mins('11:15'), dayItems: day, theirBusy: const [], exceptId: 'mt-p9'), SlotState.free);
    });

    test('slotsFor prefers the server list and falls back to the content slots', () {
      final local = slotsFor(suggested: suggested, dayItems: day, theirBusy: [mins('12:30')]);
      expect(local.map((s) => s.free).toList(), [true, false, false, true, false, true]);
      const server = MeetingAvailability(fromMin: 480, toMin: 1110, stepMin: 5, durationMin: 30, slots: [SlotAvailability(startMin: 600, busyForMe: false, busyForThem: true)]);
      expect(slotsFor(suggested: suggested, dayItems: day, theirBusy: const [], server: server).single.busyForThem, isTrue);
    });
  });

  group('custom time', () {
    test('outside the window is a hard error, off-step too when a step is given', () {
      expect(checkCustomTime(startMin: mins('07:30'), fromMin: 480, toMin: 1110, dayItems: day, theirBusy: const []).error, CustomTimeIssue.outsideWindow);
      expect(checkCustomTime(startMin: mins('18:35'), fromMin: 480, toMin: 1110, dayItems: day, theirBusy: const []).canSend, isFalse);
      expect(checkCustomTime(startMin: mins('13:02'), fromMin: 480, toMin: 1110, stepMin: 5, dayItems: day, theirBusy: const []).error, CustomTimeIssue.offStep);
    });

    test('overlap with your day is a soft warning naming the item; else their ±30 min block', () {
      final mine = checkCustomTime(startMin: mins('09:50'), fromMin: 480, toMin: 1110, dayItems: day, theirBusy: const []);
      expect(mine.canSend, isTrue);
      expect(mine.warning, CustomTimeIssue.overlapsMyDay);
      expect(mine.hit!.id, 'm3');
      final theirs = checkCustomTime(startMin: mins('13:45'), fromMin: 480, toMin: 1110, dayItems: day, theirBusy: [mins('14:00')]);
      expect(theirs.warning, CustomTimeIssue.theyLookBusy);
      expect(checkCustomTime(startMin: mins('13:00'), fromMin: 480, toMin: 1110, dayItems: day, theirBusy: [mins('14:00')]).warning, isNull);
    });
  });

  group('free tables', () {
    const locs = [MeetingLocation(id: 'a', name: 'Lounge A', tables: 12), MeetingLocation(id: 'b', name: 'Lounge B', tables: 8), MeetingLocation(id: 'c', name: 'Coffee bar', tables: 6)];

    test('keeps the current location while it has a table, else the first free one, null when all full', () {
      expect(pickLocation(locs, {'a': 3, 'b': 0, 'c': 2}, 'a'), 'a');
      expect(pickLocation(locs, {'a': 0, 'b': 0, 'c': 2}, 'a'), 'c');
      expect(pickLocation(locs, {'a': 0, 'b': 0, 'c': 0}, 'a'), isNull);
      expect(pickLocation(locs, null, 'zzz'), 'a');
    });
  });
}
