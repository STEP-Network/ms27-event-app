import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/app/l10n/locale_setting.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/auth/domain/auth_repository.dart';
import 'package:ms27_app/features/onboarding/application/auth_flow_controller.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';

import '../support/pump_app.dart';

class _Repo extends Mock implements AuthRepository {}

void main() {
  late _Repo repo;
  var now = DateTime(2027, 1, 28, 8);

  setUp(() {
    repo = _Repo();
    now = DateTime(2027, 1, 28, 8);
    when(() => repo.start(any())).thenAnswer((_) async {});
  });

  Future<void> pump(WidgetTester tester) => pumpScreen(
    tester,
    const OnboardScreen(),
    overrides: [
      authRepositoryProvider.overrideWithValue(repo),
      authFlowClockProvider.overrideWithValue(() => now),
      uiLanguageCodeProvider.overrideWithValue('en'),
    ],
  );

  testWidgets('landing offers scan first, then the email path', (tester) async {
    await pump(tester);
    expect(find.text('Scan ticket confirmation'), findsOneWidget);
    expect(find.text('Find my ticket by email'), findsOneWidget);
    expect(find.textContaining('code is 123456'), findsOneWidget);
    expect(tester.widgetList<MsButton>(find.byType(MsButton)).first.label, 'Scan ticket confirmation');
  });

  /// Staff mode used to be a one-way door (2026-12-18): the staff link hid
  /// the scan button and put nothing in its place, so the only way back to
  /// the ordinary login was killing the app. Found by the owner on the
  /// simulator, the day the staff flow was first looked at.
  testWidgets('staff sign-in has a way back to the ordinary login', (tester) async {
    await pump(tester);
    await tester.tap(find.text("I'm exhibitor staff / organiser"));
    await tester.pumpAndSettle();
    expect(find.text('Staff sign-in'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    // Back on the landing step, and staff mode is off again: the email path
    // from here must be the ordinary ticket one, not the staff one.
    expect(find.text('Scan ticket confirmation'), findsOneWidget);
    await tester.tap(find.text('Find my ticket by email'));
    await tester.pumpAndSettle();
    expect(find.text('Staff sign-in'), findsNothing);
  });

  testWidgets('email → code: validation, send, six boxes, cooldown and wrong code', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Find my ticket by email'));
    await tester.pumpAndSettle();
    expect(find.text('Send code'), findsOneWidget);

    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the email you bought your ticket with.'), findsOneWidget);
    verifyNever(() => repo.start(any()));

    await tester.enterText(find.byType(TextField), 'maria@stepnetwork.dk');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    verify(() => repo.start('maria@stepnetwork.dk')).called(1);
    expect(find.text('Enter your code'), findsOneWidget);
    expect(find.textContaining('maria@stepnetwork.dk'), findsOneWidget);
    expect(find.byType(CodeInput), findsOneWidget);
    expect(find.text('Resend code in 60 s'), findsOneWidget);

    when(() => repo.verify(any(), any())).thenThrow(const ApiException(statusCode: 400, code: 'invalid_code'));
    await tester.enterText(find.byType(TextField), '000000');
    await tester.pumpAndSettle();
    verify(() => repo.verify('maria@stepnetwork.dk', '000000')).called(1);
    expect(find.text('That code is not right. Check the email and try again.'), findsOneWidget);

    now = now.add(const Duration(seconds: 61));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Resend code'), findsOneWidget);
    await tester.tap(find.text('Resend code'));
    await tester.pumpAndSettle();
    verify(() => repo.start('maria@stepnetwork.dk')).called(1);
    expect(find.text('We sent a new code'), findsOneWidget);

    await tester.tap(find.text('Use a different email'));
    await tester.pumpAndSettle();
    expect(find.text('Send code'), findsOneWidget);
  });
}
