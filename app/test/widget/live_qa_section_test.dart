import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_icon.dart';
import 'package:ms27_app/features/live/data/qa_repository.dart';
import 'package:ms27_app/features/live/presentation/live_qa_section.dart';
import 'package:ms27_app/features/live/presentation/poll_card.dart';
import 'package:ms27_app/features/live/presentation/question_list.dart';

import '../support/pump_app.dart';

class _QaRepo extends Mock implements QaRepository {}

class _FakeQuestion extends Fake implements LiveQuestion {}

void main() {
  setUpAll(() => registerFallbackValue(_FakeQuestion()));
  final m3 = makeSession('m3', '09:40', '10:10', title: 'Attention', who: 'Karen Nelson-Field, Amplified Intelligence');
  const options = [PollOption(id: 'o1', label: 'Attention metrics'), PollOption(id: 'o2', label: 'Retail media'), PollOption(id: 'o3', label: 'AI')];
  const openPoll = LivePoll(id: 'p1', question: 'Biggest shift in 2027?', options: options);
  const votedPoll = LivePoll(id: 'p1', question: 'Biggest shift in 2027?', options: options, myVote: 'o2', results: {'o1': 18, 'o2': 61, 'o3': 23}, total: 102);
  const questions = [
    LiveQuestion(id: 'q1', body: 'What should a Danish media owner do on Monday?', voteCount: 14),
    LiveQuestion(id: 'q2', body: 'Which metric would you stop using?', voteCount: 9, author: 'Mette H.'),
    LiveQuestion(id: 'q3', body: 'My own question', mine: true),
  ];
  late _QaRepo repo;

  setUp(() {
    repo = _QaRepo();
    when(() => repo.toggleVote(any(), any())).thenAnswer((_) async {});
    when(() => repo.votePoll(any(), any(), any())).thenAnswer((_) async => votedPoll);
    when(() => repo.ask(any(), any())).thenAnswer((inv) async => LiveQuestion(id: 'new', body: inv.positionalArguments[1] as String, mine: true));
  });

  Future<void> pump(WidgetTester tester, SessionLive live) => pumpScreen(
    tester,
    Scaffold(body: SingleChildScrollView(child: LiveQaSection(session: m3))),
    overrides: screenOverrides(sessions: [m3], now: '09:50', qaRepo: repo, live: {'m3': live}),
  );

  testWidgets('open poll: options are buttons, "Vote to see results", a tap votes once', (tester) async {
    await pump(tester, const SessionLive(sessionId: 'm3', isLive: true, polls: [openPoll], questions: questions));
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

  testWidgets('Q&A: sorted by votes, bylines, no self-vote, upvote toggles, 200-char counter and send', (tester) async {
    await pump(tester, const SessionLive(sessionId: 'm3', isLive: true, questions: questions));
    expect(find.text('3 questions'), findsOneWidget);
    final rows = tester.widgetList<QuestionRow>(find.byType(QuestionRow)).toList();
    expect(rows.map((r) => r.question.id), ['q1', 'q2', 'q3']);
    expect(rows.last.onVote, isNull, reason: 'own question');
    expect(find.text('Mette H.'), findsOneWidget);
    expect(find.text('Anonymous'), findsOneWidget);
    expect(find.text('You'), findsOneWidget);
    expect(find.text('Ask Karen a question'), findsOneWidget);
    expect(find.text('The moderator picks the top-voted questions.'), findsOneWidget);

    await tester.tap(find.text('14'));
    await tester.pumpAndSettle();
    expect((verify(() => repo.toggleVote('m3', captureAny())).captured.single as LiveQuestion).id, 'q1');

    expect(find.text('0/200'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'x' * 201);
    await tester.pump();
    expect(find.text('201/200'), findsOneWidget);
    await tester.tap(find.byWidgetPredicate((w) => w is MsIcon && w.name == 'send'));
    await tester.pump();
    verifyNever(() => repo.ask(any(), any()));

    await tester.enterText(find.byType(TextField), 'Any Nordic examples?');
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
    verify(() => repo.ask('m3', 'Any Nordic examples?')).called(1);
    expect(find.text('Question sent'), findsOneWidget);
  });

  testWidgets('429 and 409 become toasts', (tester) async {
    when(() => repo.ask(any(), any())).thenThrow(const ApiException(statusCode: 429, code: ApiErrorCodes.rateLimited));
    when(() => repo.votePoll(any(), any(), any())).thenThrow(const ApiException(statusCode: 409, code: ApiErrorCodes.alreadyVoted));
    await pump(tester, const SessionLive(sessionId: 'm3', isLive: true, polls: [openPoll], questions: questions));
    await tester.enterText(find.byType(TextField), 'Hello?');
    await tester.pump();
    await tester.tap(find.byWidgetPredicate((w) => w is MsIcon && w.name == 'send'));
    await tester.pumpAndSettle();
    expect(find.text('One question every 20 seconds, please'), findsOneWidget);
    await tester.tap(find.text('AI'));
    await tester.pumpAndSettle();
    expect(find.text('You already voted'), findsOneWidget);
  });

  testWidgets('hidden when not live and Q&A disabled, or flags off', (tester) async {
    await pump(tester, const SessionLive(sessionId: 'm3', questions: questions));
    expect(find.byType(QuestionRow), findsNothing);
    await pumpScreen(
      tester,
      Scaffold(body: LiveQaSection(session: m3)),
      overrides: screenOverrides(sessions: [m3], now: '09:50', qaRepo: repo, live: {'m3': const SessionLive(sessionId: 'm3', isLive: true, questions: questions)}, flags: const {'qa': false, 'polls': false}),
    );
    expect(find.text('Q&A'), findsNothing);
  });
}
