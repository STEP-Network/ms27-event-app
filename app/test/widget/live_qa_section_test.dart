import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/live/data/qa_repository.dart';
import 'package:ms27_app/features/live/presentation/live_qa_section.dart';
import 'package:ms27_app/features/live/presentation/poll_card.dart';

import '../support/pump_app.dart';

class _QaRepo extends Mock implements QaRepository {}

void main() {
  final m3 = makeSession('m3', '09:40', '10:10', title: 'Attention', who: 'Karen Nelson-Field, Amplified Intelligence');
  const options = [PollOption(id: 'o1', label: 'Attention metrics'), PollOption(id: 'o2', label: 'Retail media'), PollOption(id: 'o3', label: 'AI')];
  const openPoll = LivePoll(id: 'p1', question: 'Biggest shift in 2027?', options: options);
  const votedPoll = LivePoll(id: 'p1', question: 'Biggest shift in 2027?', options: options, myVote: 'o2', results: {'o1': 18, 'o2': 61, 'o3': 23}, total: 102);
  late _QaRepo repo;

  setUp(() {
    repo = _QaRepo();
    when(() => repo.votePoll(any(), any(), any())).thenAnswer((_) async => votedPoll);
  });

  Future<void> pump(WidgetTester tester, SessionLive live) => pumpScreen(
    tester,
    Scaffold(body: SingleChildScrollView(child: LiveQaSection(session: m3))),
    overrides: screenOverrides(sessions: [m3], now: '09:50', qaRepo: repo, live: {'m3': live}),
  );

  testWidgets('open poll: options are buttons, "Vote to see results", a tap votes once', (tester) async {
    await pump(tester, const SessionLive(sessionId: 'm3', isLive: true, polls: [openPoll]));
    expect(find.text('Live poll'), findsOneWidget);
    expect(find.text('Vote to see results.'), findsOneWidget);
    expect(find.textContaining('%'), findsNothing);
    await tester.tap(find.text('Retail media'));
    await tester.pumpAndSettle();
    verify(() => repo.votePoll('m3', 'p1', 'o2')).called(1);
  });

  testWidgets('voted poll: bars with percentages, disabled, vote count footer', (tester) async {
    await pump(tester, const SessionLive(sessionId: 'm3', isLive: true, polls: [votedPoll]));
    expect(find.text('18%'), findsOneWidget);
    expect(find.text('60%'), findsOneWidget);
    expect(find.text('22%'), findsOneWidget);
    expect(find.text('102 votes. Results show on the LED wall.'), findsOneWidget);
    await tester.tap(find.text('AI'));
    await tester.pumpAndSettle();
    verifyNever(() => repo.votePoll(any(), any(), any()));
    expect(find.byType(PollCard), findsOneWidget);
  });

  testWidgets('409 becomes a toast', (tester) async {
    when(() => repo.votePoll(any(), any(), any())).thenThrow(const ApiException(statusCode: 409, code: ApiErrorCodes.alreadyVoted));
    await pump(tester, const SessionLive(sessionId: 'm3', isLive: true, polls: [openPoll]));
    await tester.tap(find.text('AI'));
    await tester.pumpAndSettle();
    expect(find.text('You already voted'), findsOneWidget);
  });

  // The Q&A half of this section was removed on 2026-12-22 — a live session
  // shows nothing but its polls, and no "Ask a question" input exists.
  testWidgets('no Q&A: a live session shows polls only, and nothing when not live or flagged off', (tester) async {
    await pump(tester, const SessionLive(sessionId: 'm3', isLive: true, polls: [openPoll]));
    expect(find.text('Q&A'), findsNothing);
    expect(find.byType(TextField), findsNothing);

    await pump(tester, const SessionLive(sessionId: 'm3', polls: [openPoll]));
    expect(find.byType(PollCard), findsNothing, reason: 'not live');

    await pumpScreen(
      tester,
      Scaffold(body: LiveQaSection(session: m3)),
      overrides: screenOverrides(sessions: [m3], now: '09:50', qaRepo: repo, live: {'m3': const SessionLive(sessionId: 'm3', isLive: true, polls: [openPoll])}, flags: const {'polls': false}),
    );
    expect(find.byType(PollCard), findsNothing, reason: 'flag off');
  });
}
