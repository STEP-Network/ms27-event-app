import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/agenda/data/cached_agenda_repository.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;

import '../support/pump_app.dart';

class _AgendaRepo extends Mock implements CachedAgendaRepository {}

void main() {
  final mc = makeSession('mc2', '11:15', '12:15', kind: SessionKind.masterclass, title: 'Attention metrics in practice', who: 'Karen Nelson-Field, Amplified Intelligence', room: 'Charlie', capacity: 49, base: 37);
  final mcFull = makeSession('mc3', '11:15', '12:15', kind: SessionKind.masterclass, title: 'Retail media from scratch', room: 'Maverick', capacity: 10, base: 10);
  final main = makeSession('m5', '11:15', '12:00', title: 'The European ad market in 2027', who: 'Daniel Knapp, IAB Europe');
  final sessions = [mc, mcFull, main];

  late _AgendaRepo repo;

  setUp(() {
    repo = _AgendaRepo();
    when(() => repo.book(any())).thenAnswer((_) async {});
    when(() => repo.cancelBooking(any())).thenAnswer((_) async {});
    when(() => repo.joinWaitlist(any())).thenAnswer((_) async {});
    when(() => repo.leaveWaitlist(any())).thenAnswer((_) async {});
    when(() => repo.add(any())).thenAnswer((_) async {});
    when(() => repo.remove(any())).thenAnswer((_) async {});
  });

  List<Override> ov({List<AgendaItem> agenda = const [], String now = '09:28'}) => [
    ...screenOverrides(sessions: sessions, agenda: agenda, agendaRepo: repo, now: now),
  ];

  testWidgets('seats left → Book a seat books through the repository', (tester) async {
    await pumpScreen(tester, const SessionScreen(id: 'mc2'), overrides: ov());
    expect(find.text('12 seats left'), findsOneWidget);
    expect(find.text('37 of 49 booked'), findsOneWidget);
    expect(find.text('Masterclass'), findsOneWidget);
    expect(find.text('11:15–12:15, Charlie, 1st floor'), findsOneWidget);
    expect(find.text('Karen Nelson-Field'), findsOneWidget);

    await tester.tap(find.text('Book a seat'));
    await tester.pumpAndSettle();
    verify(() => repo.book('mc2')).called(1);
    expect(find.text('Seat booked'), findsOneWidget);
  });

  testWidgets('booked → Cancel my seat, with the clash card against another item', (tester) async {
    await pumpScreen(
      tester,
      const SessionScreen(id: 'mc2'),
      overrides: ov(agenda: const [AgendaItem(sessionId: 'mc2', kind: AgendaKind.booked), AgendaItem(sessionId: 'm5', kind: AgendaKind.added)]),
    );
    expect(find.text('Your seat is booked'), findsOneWidget);
    expect(find.text('38 of 49 booked'), findsOneWidget);
    expect(find.textContaining('Overlaps The European ad market in 2027 (11:15–12:00) in your day.'), findsOneWidget);

    await tester.tap(find.text('Cancel my seat'));
    await tester.pumpAndSettle();
    verify(() => repo.cancelBooking('mc2')).called(1);
    expect(find.text('Seat cancelled'), findsOneWidget);
  });

  testWidgets('full → Join waitlist, then Leave waitlist when waitlisted', (tester) async {
    await pumpScreen(tester, const SessionScreen(id: 'mc3'), overrides: ov());
    expect(find.text('Full'), findsOneWidget);
    await tester.tap(find.text('Join waitlist'));
    await tester.pumpAndSettle();
    verify(() => repo.joinWaitlist('mc3')).called(1);
    expect(find.text("You're on the waitlist"), findsOneWidget);

    await pumpScreen(tester, const SessionScreen(id: 'mc3'), overrides: ov(agenda: const [AgendaItem(sessionId: 'mc3', kind: AgendaKind.waitlisted)]));
    expect(find.text('Leave waitlist'), findsOneWidget);
    expect(find.text("We'll send a push if a seat opens."), findsOneWidget);
  });

  testWidgets('main stage session toggles Add to My day / In My day', (tester) async {
    await pumpScreen(tester, const SessionScreen(id: 'm5'), overrides: ov());
    expect(find.text('Add to My day'), findsOneWidget);
    await tester.tap(find.text('Add to My day'));
    await tester.pumpAndSettle();
    verify(() => repo.add('m5')).called(1);

    await pumpScreen(tester, const SessionScreen(id: 'm5'), overrides: ov(agenda: const [AgendaItem(sessionId: 'm5', kind: AgendaKind.added)]));
    expect(find.text('In My day'), findsOneWidget);
    expect(find.text('Would overlap'), findsNothing);
  });

  testWidgets('past sessions show no booking controls', (tester) async {
    await pumpScreen(tester, const SessionScreen(id: 'mc2'), overrides: ov(now: '16:45'));
    expect(find.text('Book a seat'), findsNothing);
    expect(find.text('About'), findsOneWidget);
  });
}
