import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/safety/data/safety_repository.dart';
import 'package:ms27_app/features/safety/presentation/report_sheet.dart';

import '../support/pump_app.dart';

class _Repo extends Mock implements SafetyRepository {}

const _them = Person(id: 'p1', name: 'Mette Holm', role: 'Head of Media, DR', group: 'media', colorHex: '#1E5AC8', company: 'DR');

/// Report and block (2026-12-14). What these pin down is the behaviour the
/// feature exists for: a reason has to be chosen, a report says nothing about
/// blocking and a block says nothing about reporting, and neither ever
/// produces anything that could be shown to the person it is about.
void main() {
  late _Repo repo;

  setUpAll(() {
    registerFallbackValue(ReportReason.other);
    registerFallbackValue(_them);
  });

  setUp(() {
    repo = _Repo();
    when(() => repo.report(
          subjectId: any(named: 'subjectId'),
          reason: any(named: 'reason'),
          note: any(named: 'note'),
          messageId: any(named: 'messageId'),
          questionId: any(named: 'questionId'),
        )).thenAnswer((_) async {});
    when(() => repo.block(any())).thenAnswer((_) async {});
  });

  Future<void> openSheet(WidgetTester tester, {String? messageId}) async {
    await pumpScreen(
      tester,
      Scaffold(
        body: Builder(
          builder: (ctx) => TextButton(
            onPressed: () => showReportSheet(ctx, person: _them, messageId: messageId),
            child: const Text('open'),
          ),
        ),
      ),
      overrides: screenOverrides(sessions: const [], safetyRepo: repo, people: const [_them]),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('the sheet names the person and offers both things, with nothing chosen', (tester) async {
    await openSheet(tester);

    expect(find.text('Report or block'), findsOneWidget);
    expect(find.text('Mette Holm'), findsOneWidget);
    expect(find.textContaining('The person is never told'), findsOneWidget);
    expect(find.text('Harassment or abuse'), findsOneWidget);
    expect(find.text('Something else'), findsOneWidget);
    expect(find.text('Send report'), findsOneWidget);
    expect(find.text('Block'), findsOneWidget);
  });

  testWidgets('a reason is required, and asking for one is not an error state the user caused', (tester) async {
    await openSheet(tester);

    await tester.tap(find.text('Send report'));
    await tester.pumpAndSettle();

    expect(find.text('Choose what happened first.'), findsOneWidget);
    verifyNever(() => repo.report(subjectId: any(named: 'subjectId'), reason: any(named: 'reason')));
  });

  testWidgets('a report carries the reason and the note, and closes with a thank-you', (tester) async {
    await openSheet(tester);

    await tester.tap(find.text('Spam or selling'));
    await tester.enterText(find.byType(TextField), 'Three unsolicited pitches in an hour.');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send report'));
    await tester.pumpAndSettle();

    verify(() => repo.report(subjectId: 'p1', reason: ReportReason.spam, note: 'Three unsolicited pitches in an hour.')).called(1);
    verifyNever(() => repo.block(any()));
    expect(find.text('Thanks. The organisers will look at it.'), findsOneWidget);
  });

  testWidgets('an empty note is sent as nothing, not as an empty string', (tester) async {
    await openSheet(tester);
    await tester.tap(find.text('Harassment or abuse'));
    await tester.enterText(find.byType(TextField), '   ');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send report'));
    await tester.pumpAndSettle();

    verify(() => repo.report(subjectId: 'p1', reason: ReportReason.harassment)).called(1);
  });

  testWidgets('opened from a message, the report names that message as the evidence', (tester) async {
    await openSheet(tester, messageId: 'm7');
    await tester.tap(find.text('Inappropriate content'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send report'));
    await tester.pumpAndSettle();

    verify(() => repo.report(subjectId: 'p1', reason: ReportReason.inappropriateContent, messageId: 'm7')).called(1);
  });

  testWidgets('blocking does not file a report, and says what it did', (tester) async {
    await openSheet(tester);

    await tester.tap(find.text('Block'));
    await tester.pumpAndSettle();

    verify(() => repo.block(_them)).called(1);
    verifyNever(() => repo.report(subjectId: any(named: 'subjectId'), reason: any(named: 'reason')));
    expect(find.text('Blocked. You will not see each other.'), findsOneWidget);
  });
}
