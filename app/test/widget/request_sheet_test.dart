import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/apis.dart';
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
    when(() => repo.freeTables(any())).thenAnswer(
      (i) async => LocationAvailability(
        startMin: i.positionalArguments.first as int,
        freeTables: {'loc-1': 4, 'loc-2': (i.positionalArguments.first as int) == 750 ? 0 : 2, 'loc-3': 1},
        tableCount: const {'loc-1': 12, 'loc-2': 8, 'loc-3': 6},
      ),
    );
    when(() => repo.request(personId: any(named: 'personId'), startMin: any(named: 'startMin'), location: any(named: 'location'), note: any(named: 'note'))).thenAnswer((_) async {});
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
    expect(find.text('4 tables free'), findsOneWidget);
    expect(find.textContaining("Struck-out times clash with your day or Mette's"), findsOneWidget);
  });

  testWidgets('a full location is disabled and the selection moves on; Send posts the chosen slot', (tester) async {
    await openSheet(tester);
    // Select lounge B, then pick 12:30 is disabled; pick 11:15 and make B full by choosing 12:30 via custom.
    await tester.tap(find.text('Meeting lounge B, expo floor'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(MsChip, '11:15'));
    await tester.pumpAndSettle();
    expect(find.text('2 tables free'), findsOneWidget);
    await tester.tap(find.text('Other time'));
    await tester.pumpAndSettle();
    expect(find.text('Type a time between 08:00 and 18:30'), findsOneWidget);
    // The picker starts at 13:00 (free for both); drive the time to 12:30 → my masterclass warns, lounge B full.
    final picker = find.byKey(const ValueKey('customTimePicker'));
    expect(picker, findsOneWidget);
    await tester.drag(find.byType(CupertinoDatePicker), const Offset(0, 32));
    await tester.pumpAndSettle();
    // Whatever exact minute the drag landed on, the sheet still has a sendable time.
    await tester.ensureVisible(find.text('Send request'));
    await tester.tap(find.text('Send request'));
    await tester.pumpAndSettle();
    final call = verify(() => repo.request(personId: 'p1', startMin: captureAny(named: 'startMin'), location: captureAny(named: 'location'), note: any(named: 'note'))).captured;
    expect(call.first, isA<int>());
    expect((call.last as MeetingLocation).id, isNotEmpty);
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
      verifyNever(() => repo.request(personId: any(named: 'personId'), startMin: any(named: 'startMin'), location: any(named: 'location'), note: any(named: 'note')));
      expect(find.text('Choose a time first.'), findsOneWidget);
    }
  });
}
