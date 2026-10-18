import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/logic/day_items.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';

import '../support/pump_app.dart';

Session s(String id, String t, String e, {SessionKind kind = SessionKind.main, String? room}) =>
    makeSession(id, t, e, kind: kind, who: 'x', room: room);

void main() {
  setUpAll(ensureTimeZones);
  final sessions = [
    s('m1', '09:00', '09:20'),
    s('m3', '09:40', '10:10'),
    s('b5', '13:30', '14:00', kind: SessionKind.breakout),
    s('m6', '13:30', '14:30'),
    s('mc6', '15:15', '16:15', kind: SessionKind.masterclass, room: 'Charlie'),
  ];
  const jonas = Person(id: 'p2', name: 'Jonas Sørensen', role: 'CMO, Nordic Retail Group', group: 'adv', colorHex: '#A069B4');
  final people = {jonas.id: jonas};

  List<DayItem> build({List<Meeting> meetings = const [], Set<String>? mine}) => buildDayItems(
    sessions: sessions,
    mineSessionIds: mine ?? {'m1', 'm3', 'm6', 'b5', 'mc6'},
    meetings: meetings,
    people: people,
    subtitleFor: (x) => x.kind.name,
    meetingSubtitle: (m) => 'Meeting, ${m.shortLocation}',
  );

  test('sorts by start and flags the prototype clash (m6 vs b5)', () {
    final items = build();
    expect(items.map((i) => i.id), ['m1', 'm3', 'b5', 'm6', 'mc6']);
    expect(items.firstWhere((i) => i.id == 'b5').clash, isTrue);
    expect(items.firstWhere((i) => i.id == 'm6').clash, isTrue);
    expect(items.firstWhere((i) => i.id == 'm1').clash, isFalse);
    expect(items.firstWhere((i) => i.id == 'mc6').clash, isFalse);
  });

  test('only accepted meetings join, as 30-minute items with the person label', () {
    const pending = Meeting(id: 'mt-p2', personId: 'p2', direction: MeetingDirection.incoming, status: MeetingStatus.pending, startMin: 750, location: 'Coffee bar by the Main Stage');
    expect(build(meetings: [pending]).where((i) => i.kind == DayItemKind.meeting), isEmpty);

    final accepted = pending.copyWith(status: MeetingStatus.accepted);
    final items = build(meetings: [accepted]);
    final mt = items.singleWhere((i) => i.kind == DayItemKind.meeting);
    expect(mt.id, 'mt-p2');
    expect(mt.startsAt, EventDate.at(mins('12:30')));
    expect(mt.endsAt, EventDate.at(mins('13:00')));
    expect(mt.timeRange, '12:30–13:00');
    expect(mt.title, 'Jonas Sørensen, Nordic Retail Group');
    expect(mt.subtitle, 'Meeting, Coffee bar by the Main Stage');
    expect(mt.clash, isFalse);
  });

  test('a meeting overlapping a session clashes both', () {
    const m = Meeting(id: 'mt-p2', personId: 'p2', direction: MeetingDirection.outgoing, status: MeetingStatus.accepted, startMin: 9 * 60 + 50, location: 'Meeting lounge A, expo floor');
    final items = build(meetings: [m], mine: {'m3'});
    expect(items.every((i) => i.clash), isTrue);
    expect(items.first.subtitle, 'main');
  });

  test('items on another day sort after the event day and never clash with it', () {
    final tomorrow = EventDate.endOfDay;
    final late = makeSession('x1', '09:00', '09:20', day: tomorrow);
    final items = buildDayItems(
      sessions: [...sessions, late],
      mineSessionIds: {'m1', 'x1'},
      meetings: const [],
      people: people,
      subtitleFor: (_) => '',
      meetingSubtitle: (_) => '',
    );
    expect(items.map((i) => i.id), ['m1', 'x1']);
    expect(items.every((i) => !i.clash), isTrue);
    expect(items.last.startLabel, '09:00');
  });

  test('dayOverlaps excludes the session itself', () {
    final items = build();
    final hits = dayOverlaps(items, EventDate.at(mins('13:30')), EventDate.at(mins('14:00')), exceptId: 'b5');
    expect(hits.map((i) => i.id), ['m6']);
    expect(dayOverlaps(items, EventDate.at(mins('09:20')), EventDate.at(mins('09:40'))), isEmpty);
  });
}
