import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/widgets.dart';
import 'package:ms27_app/features/content/presentation/app_text.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/profile/domain/profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;

import '../support/pump_app.dart';

class _Repo extends Mock implements ProfileRepository {}

/// The consent screen is the one screen in the app whose behaviour is a legal
/// requirement rather than a design choice, so these tests assert the
/// requirements themselves: nothing pre-ticked, a refusal recorded as an
/// answer, and no question asked where the purchase already answered it.
void main() {
  late _Repo repo;

  setUp(() {
    repo = _Repo();
    when(() => repo.answerConsent(directoryVisible: any(named: 'directoryVisible'), leadSharing: any(named: 'leadSharing'), at: any(named: 'at')))
        .thenAnswer((_) async {});
  });

  List<Override> overrides({String? leadConsentSource = 'unanswered'}) => [
    ...screenOverrides(
      sessions: const [],
      profileRepo: repo,
      session: AuthSession(accountId: 'a1', email: 'u@example.com', leadConsentSource: leadConsentSource),
    ),
    appTextsDocProvider.overrideWith((_) => Stream.value(null)),
  ];

  MsToggle toggle(WidgetTester tester, String key) => tester.widget<MsToggle>(
    find.descendant(of: find.byKey(ValueKey(key)), matching: find.byType(MsToggle)),
  );

  testWidgets('both switches start off and nothing is pre-ticked', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    await tester.pumpAndSettle();

    expect(find.text('Show me in the attendee list'), findsOneWidget);
    expect(find.text('Share my details with stands I visit'), findsOneWidget);
    expect(toggle(tester, 'consentDirectory').value, isFalse);
    expect(toggle(tester, 'consentLeads').value, isFalse);
    // Both ways out, at the same size, so refusing is no harder than agreeing.
    expect(find.text('Allow both'), findsOneWidget);
    expect(find.text('Continue without'), findsOneWidget);
  });

  testWidgets('"Continue without" records a refusal — it is an answer, not a skip', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue without'));
    await tester.pumpAndSettle();

    final call = verify(() => repo.answerConsent(directoryVisible: captureAny(named: 'directoryVisible'), leadSharing: captureAny(named: 'leadSharing'), at: captureAny(named: 'at'))).captured;
    expect(call[0], isFalse);
    expect(call[1], isFalse, reason: 'a recorded no is worth as much as a recorded yes');
    expect(call[2], isA<DateTime>(), reason: 'the moment she decided, by her own clock');
  });

  testWidgets('"Allow both" says yes to both regardless of the switches', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Allow both'));
    await tester.pumpAndSettle();

    verify(() => repo.answerConsent(directoryVisible: true, leadSharing: true, at: any(named: 'at'))).called(1);
  });

  testWidgets('one switch flipped on is sent as given, and the exit reads "Continue"', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(of: find.byKey(const ValueKey('consentDirectory')), matching: find.byType(MsToggle)));
    await tester.pumpAndSettle();
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Continue without'), findsNothing);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    verify(() => repo.answerConsent(directoryVisible: true, leadSharing: false, at: any(named: 'at'))).called(1);
  });

  testWidgets('a ticket that already answered is not asked again, and nothing is sent for it', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides(leadConsentSource: 'ticket'));
    await tester.pumpAndSettle();

    expect(find.text('Share my details with stands I visit'), findsNothing);
    expect(find.text('Allow this'), findsOneWidget);
    // And the intro counts the questions actually on screen.
    expect(find.textContaining('One thing is yours to decide'), findsOneWidget);
    expect(find.textContaining('Two things'), findsNothing);

    await tester.tap(find.text('Allow this'));
    await tester.pumpAndSettle();
    // null, not false: the app must not overwrite a purchase-time answer.
    final sent = verify(() => repo.answerConsent(directoryVisible: true, leadSharing: captureAny(named: 'leadSharing'), at: any(named: 'at'))).captured;
    expect(sent, [null]);
  });

  testWidgets('an unknown source still asks — never sharing on an answer nobody gave', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides(leadConsentSource: null));
    await tester.pumpAndSettle();
    expect(find.text('Share my details with stands I visit'), findsOneWidget);
  });

  testWidgets('Danish renders the Danish wording', (tester) async {
    await pumpScreen(
      tester,
      const ConsentScreen(),
      overrides: [
        ...screenOverrides(sessions: const [], profileRepo: repo, session: const AuthSession(accountId: 'a1', email: 'u@example.com'), language: 'da'),
        appTextsDocProvider.overrideWith((_) => Stream.value(null)),
      ],
      locale: const Locale('da'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Vis mig i deltagerlisten'), findsOneWidget);
    expect(find.text('Tillad begge'), findsOneWidget);
    expect(find.text('Fortsæt uden'), findsOneWidget);
  });
}
