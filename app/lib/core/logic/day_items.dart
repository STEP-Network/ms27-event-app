import '../models/models.dart';
import 'clash.dart';
import 'event_format.dart';

/// Kind of entry in My day: a session kind or a confirmed meeting.
enum DayItemKind { main, breakout, masterclass, info, meeting }

/// One row of the My day timeline (prototype `dayItems()`). Times are absolute
/// instants; labels are rendered on the event clock.
class DayItem implements Timed {
  const DayItem({
    required this.id,
    required this.kind,
    required this.startsAt,
    required this.endsAt,
    required this.title,
    required this.subtitle,
    this.loc = '',
    this.sessionId,
    this.personId,
    this.clash = false,
  });

  final String id;
  final DayItemKind kind;
  @override
  final DateTime startsAt;
  @override
  final DateTime endsAt;
  final String title;
  final String subtitle;

  /// Where the entry happens, as the venue map knows it (`Session.loc`, or a
  /// meeting's location name). Feeds the `ms27://more/map?loc=` reminder
  /// payload; the session title never would have resolved.
  final String loc;

  final String? sessionId;
  final String? personId;
  final bool clash;

  String get startLabel => EventFormat.hhmm(startsAt);
  String get endLabel => EventFormat.hhmm(endsAt);
  String get timeRange => EventFormat.range(startsAt, endsAt);

  DayItem withClash(bool value) => DayItem(
    id: id,
    kind: kind,
    startsAt: startsAt,
    endsAt: endsAt,
    title: title,
    subtitle: subtitle,
    loc: loc,
    sessionId: sessionId,
    personId: personId,
    clash: value,
  );
}

const int meetingLengthMinutes = 30;

/// Builds the sorted My day list from the attendee's sessions and accepted meetings,
/// flags clashes. [subtitleFor] and [meetingSubtitle] let the UI localise labels.
List<DayItem> buildDayItems({
  required List<Session> sessions,
  required Set<String> mineSessionIds,
  required List<Meeting> meetings,
  required Map<String, Person> people,
  required String Function(Session) subtitleFor,
  required String Function(Meeting) meetingSubtitle,
}) {
  final items = <DayItem>[
    for (final s in sessions)
      if (mineSessionIds.contains(s.id))
        DayItem(
          id: s.id,
          sessionId: s.id,
          kind: switch (s.kind) {
            SessionKind.main => DayItemKind.main,
            SessionKind.breakout => DayItemKind.breakout,
            SessionKind.masterclass => DayItemKind.masterclass,
            SessionKind.info => DayItemKind.info,
          },
          startsAt: s.startsAt,
          endsAt: s.endsAt,
          title: s.title,
          subtitle: subtitleFor(s),
          loc: s.loc,
        ),
    for (final m in meetings)
      if (m.status == MeetingStatus.accepted && people[m.personId] != null)
        DayItem(
          id: 'mt-${m.personId}',
          personId: m.personId,
          kind: DayItemKind.meeting,
          startsAt: m.startsAt,
          endsAt: m.startsAt.add(const Duration(minutes: meetingLengthMinutes)),
          title: '${people[m.personId]!.name}, ${people[m.personId]!.companyLabel}',
          subtitle: meetingSubtitle(m),
          loc: m.location,
        ),
  ]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
  return [
    for (final a in items)
      a.withClash(items.any((b) => !identical(a, b) && overlaps(a.startsAt, a.endsAt, b.startsAt, b.endsAt))),
  ];
}

/// Day items overlapping a time range, excluding [exceptId] (prototype `overlaps`).
List<DayItem> dayOverlaps(List<DayItem> items, DateTime start, DateTime end, {String? exceptId}) =>
    overlapping(items, start, end, exceptId: exceptId, idOf: (i) => i.id);
