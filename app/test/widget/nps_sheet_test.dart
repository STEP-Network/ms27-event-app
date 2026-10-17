import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_sheet.dart';
import 'package:ms27_app/features/nps/data/nps_repository.dart';
import 'package:ms27_app/features/nps/presentation/nps_sheet.dart';

import '../support/pump_app.dart';

class _NpsRepo extends Mock implements NpsRepository {}

class _FakeNps extends Fake implements NpsAnswer {}

void main() {
  setUpAll(() => registerFallbackValue(_FakeNps()));
  late _NpsRepo repo;
  setUp(() {
    repo = _NpsRepo();
    when(() => repo.answer(any())).thenAnswer((_) async {});
  });

  Future<void> pump(WidgetTester tester, {NpsAnswer? initial}) async {
    await pumpScreen(
      tester,
      Scaffold(body: Builder(builder: (ctx) => TextButton(onPressed: () => showMsSheet<void>(ctx, builder: (_) => NpsSheet(initial: initial)), child: const Text('open')))),
      overrides: screenOverrides(sessions: const [], npsRepo: repo, nps: initial),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('needs a number first, then saves score + comment', (tester) async {
    await pump(tester);
    expect(find.text("Rate Media Summit '27"), findsOneWidget);
    expect(find.text('Not likely'), findsOneWidget);
    expect(find.text('Very likely'), findsOneWidget);
    await tester.tap(find.text('Send'));
    await tester.pump();
    expect(find.text('Pick a number first.'), findsOneWidget);
    verifyNever(() => repo.answer(any()));

    await tester.tap(find.text('9'));
    await tester.pump();
    expect(find.text('Pick a number first.'), findsNothing);
    await tester.enterText(find.byType(TextField), 'More retail media');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    final sent = verify(() => repo.answer(captureAny())).captured.single as NpsAnswer;
    expect(sent.score, 9);
    expect(sent.comment, 'More retail media');
    expect(find.text("Thank you, see you at Media Summit '28"), findsOneWidget);
  });

  testWidgets('an existing answer pre-selects the score', (tester) async {
    await pump(tester, initial: const NpsAnswer(score: 7, comment: 'Good venue'));
    expect(find.text('Good venue'), findsOneWidget);
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect((verify(() => repo.answer(captureAny())).captured.single as NpsAnswer).score, 7);
  });
}
