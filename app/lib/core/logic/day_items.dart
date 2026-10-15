import '../models/models.dart';
import 'clash.dart';

/// Kind of entry in My day: a session kind or a confirmed meeting.
enum DayItemKind { main, breakout, masterclass, info, meeting }

/// One row of the My day timeline (prototype `dayItems()`).
class DayItem implements Timed {
  const DayItem({
    required this.id,
    required this.kind,
    required this.startMin,
    required this.endMin,
    required this.title,
    required this.subtitle,
    this.sessionId,
    this.personId,
    this.clash = false,
  });

  final String id;
  final DayItemKind kind;
  @override
  final int startMin;
  @override
  final int endMin;
  final String title;
  final String subtitle;
  final String? sessionId;
  final String? personId;
  final bool clash;

  DayItem withClash(bool value) => DayItem(
    id: id,
    kind: kind,
    startMin: startMin,
    endMin: endMin,
    title: title,
    subtitle: subtitle,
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
          startMin: s.startMin,
          endMin: s.endMin,
          title: s.title,
          subtitle: subtitleFor(s),
        ),
    for (final m in meetings)
      if (m.status == MeetingStatus.accepted && people[m.personId] != null)
        DayItem(
          id: 'mt-${m.personId}',
          personId: m.personId,
          kind: DayItemKind.meeting,
          startMin: m.startMin,
          endMin: m.startMin + meetingLengthMinutes,
          title: '${people[m.personId]!.name}, ${people[m.personId]!.companyLabel}',
          subtitle: meetingSubtitle(m),
        ),
  ]..sort((a, b) => a.startMin.compareTo(b.startMin));
  return [
    for (final a in items)
      a.withClash(items.any((b) => !identical(a, b) && overlaps(a.startMin, a.endMin, b.startMin, b.endMin))),
  ];
}

/// Day items overlapping a time range, excluding [exceptId] (prototype `overlaps`).
List<DayItem> dayOverlaps(List<DayItem> items, int startMin, int endMin, {String? exceptId}) =>
    overlapping(items, startMin, endMin, exceptId: exceptId, idOf: (i) => i.id);
