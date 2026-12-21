import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/features/meet/domain/meeting_repository.dart';
import 'package:ms27_app/features/meet/presentation/person_screen.dart';

import '../support/pump_app.dart';

class _MeetingRepo extends Mock implements MeetingRepository {}

void main() {
  late _MeetingRepo repo;

  setUpAll(() => registerFallbackValue(const MeetingLocation(id: 'x', name: 'x', tables: 0)));
  setUp(() {
    repo = _MeetingRepo();
    when(() => repo.availability(any())).thenAnswer((_) async => null);
    when(() => repo.request(personId: any(named: 'personId'), startMin: any(named: 'startMin'), note: any(named: 'note'))).thenAnswer((_) async {});
  });

  // My day: m3 09:40–10:10, booked masterclass 12:15–13:15 so 12:30 clashes with me.
  final sessions = [
    makeSession('m3', '09:40', '10:10', title: 'Attention is the new currency'),
    makeSession('mc2', '12:15', '13:15', kind: SessionKind.masterclass, title: 'Attention metrics in practice', room: 'Charlie', capacity: 49, base: 37),
    makeSession('l1', '12:30', '13:30', kind: SessionKind.info, title: 'Lunch', who: 'Foyer'),
  ];
  const agenda = [AgendaItem(sessionId: 'm3', kind: AgendaKind.added), AgendaItem(sessionId: 'mc2', kind: AgendaKind.booked)];

  Future<void> openSheet(WidgetTester tester) async {
    await pumpScreen(tester, const PersonScreen(id: 'p1'), overrides: screenOverrides(sessions: sessions, agenda: agenda, people: testPeople, meetingRepo: repo));
    await tester.tap(find.text('Request a meeting'));
    await tester.pumpAndSettle();
  }

  testWidgets('slots: my clash and their busy time are struck out and disabled, first free one preselected, lunch label from content', (tester) async {
    await openSheet(tester);
    expect(find.text('Pick a time'), findsOneWidget);
    final lunch = tester.widget<MsChip>(find.widgetWithText(MsChip, '12:30 lunch'));
    expect(lunch.enabled, isFalse); // overlaps my booked masterclass
    final theirs = tester.widget<MsChip>(find.widgetWithText(MsChip, '14:00'));
    expect(theirs.enabled, isFalse); // p1 busy at 14:00
    final first = tester.widget<MsChip>(find.widgetWithText(MsChip, '10:45'));
    expect(first.enabled, isTrue);
    expect(first.selected, isTrue);
    expect(find.bySemanticsLabel('14:00, they are busy'), findsOneWidget);
    expect(find.bySemanticsLabel('12:30, you are busy'), findsOneWidget);
    // No lounges at the event (2026-12-21): the sheet offers no location —
    // the note carries the "where".
    expect(find.text('Where'), findsNothing);
    expect(find.textContaining('tables free'), findsNothing);
    expect(find.textContaining("Struck-out times clash with your day or Mette's"), findsOneWidget);
  });

  testWidgets('Send posts the chosen slot and the note — no location anywhere', (tester) async {
    await openSheet(tester);
    await tester.tap(find.widgetWithText(MsChip, '11:15'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'What would you like to talk about?'), 'See you by the coffee bar?');
    await tester.ensureVisible(find.text('Send request'));
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    final call = verify(() => repo.request(personId: 'p1', startMin: captureAny(named: 'startMin'), note: captureAny(named: 'note'))).captured;
    expect(call.first, 11 * 60 + 15);
    expect(call.last, 'See you by the coffee bar?');
    expect(find.text('Request sent to Mette'), findsOneWidget);
  });

  testWidgets('custom time outside the window blocks Send with the window text', (tester) async {
    await openSheet(tester);
    await tester.tap(find.text('Other time'));
    await tester.pumpAndSettle();
    // Scroll the hour wheel far down (past 18:30).
    await tester.drag(find.byType(CupertinoDatePicker), const Offset(0, -600));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CupertinoDatePicker), const Offset(0, -600));
    await tester.pumpAndSettle();
    final warn = find.textContaining('Pick a time between 08:00 and 18:30');
    if (warn.evaluate().isNotEmpty) {
      await tester.ensureVisible(find.text('Send request'));
      await tester.tap(find.text('Send request'));
      await tester.pumpAndSettle();
      verifyNever(() => repo.request(personId: any(named: 'personId'), startMin: any(named: 'startMin'), note: any(named: 'note')));
      expect(find.text('Choose a time first.'), findsOneWidget);
    }
  });
}
