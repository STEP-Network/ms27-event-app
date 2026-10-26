import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/features/content/presentation/app_text.dart';
import 'package:ms27_app/features/program/presentation/program_providers.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';

import '../support/pump_app.dart';

void main() {
  final sessions = [
    makeSession('m1', '09:00', '09:20', title: "Welcome to Media Summit '27"),
    makeSession('m3', '09:40', '10:10', title: 'Attention is the new currency', interests: ['data']),
    makeSession('b2', '10:30', '11:00', kind: SessionKind.breakout, title: 'Measurement that survives the cookie', track: 'dt', interests: ['data', 'prog']),
    makeSession('b1', '10:30', '11:00', kind: SessionKind.breakout, title: 'Main sponsor session', track: 'pm', interests: ['prog']),
    makeSession('mc2', '11:15', '12:15', kind: SessionKind.masterclass, title: 'Attention metrics in practice', room: 'Charlie', capacity: 49, base: 37),
    makeSession('l1', '12:30', '13:30', kind: SessionKind.info, title: 'Lunch', who: 'Foyer and expo'),
  ];

  testWidgets('shows all sessions grouped by time with sticky headers', (tester) async {
    await pumpScreen(tester, const ProgramScreen(), overrides: screenOverrides(sessions: sessions));
    expect(find.text('09:00'), findsOneWidget);
    expect(find.text('10:30'), findsOneWidget);
    expect(find.text("Welcome to Media Summit '27"), findsOneWidget);
    expect(find.text('Lunch'), findsOneWidget);
    expect(find.text('37 of 49 seats left'), findsNothing);
    expect(find.text('12 of 49 seats left'), findsOneWidget);
  });

  testWidgets('segmented filter narrows to Main / Breakouts / Masterclass and track chips', (tester) async {
    await pumpScreen(tester, const ProgramScreen(), overrides: screenOverrides(sessions: sessions));

    await tester.tap(find.text('Masterclass'));
    await tester.pumpAndSettle();
    expect(find.text('Attention metrics in practice'), findsOneWidget);
    expect(find.text("Welcome to Media Summit '27"), findsNothing);
    expect(find.text('On the 1st floor, with limited seats. Book to secure your place.'), findsOneWidget);

    await tester.tap(find.text('Breakouts'));
    await tester.pumpAndSettle();
    expect(find.text('Main sponsor session'), findsOneWidget);
    expect(find.text('Measurement that survives the cookie'), findsOneWidget);
    expect(find.text('Attention metrics in practice'), findsNothing);

    final chip = find.widgetWithText(MsChip, 'Data, Tech & Measurement');
    await tester.ensureVisible(chip);
    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(find.text('Main sponsor session'), findsNothing);
    expect(find.text('Measurement that survives the cookie'), findsOneWidget);

    await tester.tap(find.text('Main'));
    await tester.pumpAndSettle();
    expect(find.text("Welcome to Media Summit '27"), findsOneWidget);
    expect(find.text('Main sponsor session'), findsNothing);
  });

  testWidgets('"For you" only appears with interests and flags matching rows', (tester) async {
    await pumpScreen(tester, const ProgramScreen(), overrides: screenOverrides(sessions: sessions));
    expect(find.text('For you'), findsNothing);

    await pumpScreen(
      tester,
      const ProgramScreen(),
      overrides: screenOverrides(sessions: sessions, profile: const Profile(name: 'Ulrik', onboarded: true, interests: ['data'])),
    );
    // Segment label + two flagged rows (m3, b2).
    expect(find.text('For you'), findsNWidgets(3));
    await tester.tap(find.text('For you').first);
    await tester.pumpAndSettle();
    expect(find.text('Attention is the new currency'), findsOneWidget);
    expect(find.text('Main sponsor session'), findsNothing);
    expect(find.textContaining('Matched to Data & measurement'), findsOneWidget);
  });

  testWidgets('search filters by title, speaker and room; empty state offers clear', (tester) async {
    await pumpScreen(tester, const ProgramScreen(), overrides: screenOverrides(sessions: sessions));
    await tester.enterText(find.byType(TextField), 'charlie');
    await tester.pumpAndSettle();
    expect(find.text('Attention metrics in practice'), findsOneWidget);
    expect(find.text('Lunch'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No sessions match "zzz"'), findsOneWidget);
    await tester.tap(find.text('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Lunch'), findsOneWidget);
  });

  testWidgets('next-up hero and live row follow the event clock', (tester) async {
    await pumpScreen(
      tester,
      const ProgramScreen(),
      overrides: screenOverrides(
        sessions: sessions,
        agenda: const [AgendaItem(sessionId: 'm3', kind: AgendaKind.added), AgendaItem(sessionId: 'b2', kind: AgendaKind.added)],
      ),
    );
    expect(find.text('Next in your day, in 12 min'), findsOneWidget);
    expect(find.text('Live'), findsNothing);

    await pumpScreen(
      tester,
      const ProgramScreen(),
      overrides: screenOverrides(sessions: sessions, agenda: const [AgendaItem(sessionId: 'b2', kind: AgendaKind.added)], now: '10:45'),
    );
    // Live badge in the live row plus the boxed rows for b1 and b2.
    expect(find.text('Live'), findsNWidgets(3));
    expect(find.textContaining('until 11:00'), findsOneWidget);
  });

  testWidgets('a session on another day is grouped under a header that carries its date', (tester) async {
    final nextDay = makeSession('x1', '09:00', '09:30', title: 'Post-summit workshop', day: EventDate.endOfDay);
    await pumpScreen(tester, const ProgramScreen(), overrides: screenOverrides(sessions: [...sessions, nextDay]));
    expect(find.text('09:00'), findsOneWidget, reason: 'the event-day 09:00 group has no date');
    expect(find.textContaining('Fri 29 Jan'), findsOneWidget);
    expect(find.text('Post-summit workshop'), findsOneWidget);
  });

  testWidgets('the two programme notes come from app_texts when the organiser publishes them', (tester) async {
    await pumpScreen(
      tester,
      const ProgramScreen(),
      overrides: [
        ...screenOverrides(sessions: sessions),
        appTextsDocProvider.overrideWith(
          (_) => Stream.value(const {
            'program': {
              'masterclassNote': {'en': 'Ground floor, 10 seats each. Book early.'},
              'noMatchHint': {'en': 'Try a speaker, a room or a stage.'},
            },
          }),
        ),
      ],
    );

    await tester.tap(find.text('Masterclass'));
    await tester.pumpAndSettle();
    expect(find.text('Ground floor, 10 seats each. Book early.'), findsOneWidget);
    expect(find.text('On the 1st floor, with limited seats. Book to secure your place.'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('Try a speaker, a room or a stage.'), findsOneWidget);
  });

  test('ProgramFilter clears the track when leaving Breakouts', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final ctl = container.read(programFilterControllerProvider.notifier);
    ctl.setSegment(ProgramSegment.breakouts);
    ctl.toggleTrack('dt');
    expect(container.read(programFilterControllerProvider).track, 'dt');
    ctl.setSegment(ProgramSegment.main);
    expect(container.read(programFilterControllerProvider).track, isNull);
  });
}
