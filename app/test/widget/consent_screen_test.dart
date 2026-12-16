import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/app/l10n/app_localizations_en.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/widgets.dart';
import 'package:ms27_app/features/content/presentation/app_text.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/profile/domain/profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;

import '../support/pump_app.dart';

class _Repo extends Mock implements ProfileRepository {}

/// Step 2 of 3 stopped being a consent screen on 2026-12-16 and became a
/// notice, so these tests changed with it.
///
/// They used to assert the GDPR's consent requirements — nothing pre-ticked,
/// a refusal recorded as an answer, equal-weight buttons. Those were the
/// right tests for a screen that asked, and the screen should not have been
/// asking: the ticket terms, which nobody can decline and still buy a ticket,
/// already cover name, company and job title, and an address is released when
/// a stand asks or a meeting is accepted.
///
/// What is left to assert is the duty to inform (art. 13): that she cannot
/// get past it without being shown, that the wording is the organisers' to
/// edit, that the policy is one tap away, and that being told is recorded.
void main() {
  late _Repo repo;

  setUp(() {
    repo = _Repo();
    when(() => repo.answerConsent(at: any(named: 'at'))).thenAnswer((_) async {});
  });

  List<Override> overrides() => [
    ...screenOverrides(
      sessions: const [],
      profileRepo: repo,
      session: const AuthSession(accountId: 'a1', email: 'u@example.com'),
    ),
    appTextsDocProvider.overrideWith((_) => Stream.value(null)),
  ];

  testWidgets('asks nothing: there is no switch left to pre-tick', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    expect(find.byType(MsToggle), findsNothing);
    expect(find.byType(MsToggleRow), findsNothing);
  });

  testWidgets('says what is shared and what is not, and links the policy', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    final l10n = AppLocalizationsEn();
    // Both statements are on screen: the one the terms settle, and the
    // promise that nothing else leaves without her say-so.
    expect(find.text(l10n.consentDirectoryBody), findsOneWidget);
    expect(find.text(l10n.consentLeadsBody), findsOneWidget);
    expect(find.text(l10n.legalPolicyLink), findsOneWidget);
  });

  testWidgets('the wording is the organisers\' to change', (tester) async {
    // Every line comes through `app_texts`, so a sentence can be corrected
    // from the portal without a store release — which matters most for the
    // one screen whose words are a legal statement.
    await pumpScreen(
      tester,
      const ConsentScreen(),
      overrides: [
        ...screenOverrides(sessions: const [], profileRepo: repo, session: const AuthSession(accountId: 'a1', email: 'u@example.com')),
        appTextsDocProvider.overrideWith(
          // A dotted key is a PATH into the document, so the shape is nested.
          (_) => Stream.value({
            'consent': {'directory': 'Alle deltagere står på listen.', 'leads': 'Din mail deles aldrig uden dit ja.'},
          }),
        ),
      ],
    );
    expect(find.text('Alle deltagere står på listen.'), findsOneWidget);
    expect(find.text('Din mail deles aldrig uden dit ja.'), findsOneWidget);
  });

  testWidgets('being told is recorded, with this device\'s clock', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    final before = DateTime.now();
    await tester.tap(find.byKey(const ValueKey('consentAcknowledge')));
    await tester.pump();

    final at = verify(() => repo.answerConsent(at: captureAny(named: 'at'))).captured.single as DateTime;
    // The device's own clock, not the server's: the patch can sit in the
    // outbox for hours, and what art. 13 leaves behind is when she was told.
    expect(at.isBefore(before.subtract(const Duration(seconds: 5))), isFalse);
    expect(at.isAfter(DateTime.now().add(const Duration(seconds: 5))), isFalse);
  });

  testWidgets('one tap only — a second is ignored while the first is saving', (tester) async {
    await pumpScreen(tester, const ConsentScreen(), overrides: overrides());
    await tester.tap(find.byKey(const ValueKey('consentAcknowledge')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('consentAcknowledge')), warnIfMissed: false);
    await tester.pump();
    verify(() => repo.answerConsent(at: any(named: 'at'))).called(1);
  });
}
