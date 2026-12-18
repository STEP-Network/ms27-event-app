import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/notifications/reminder_scheduler.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/features/agenda/presentation/my_day_screen.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';
import 'package:ms27_app/features/ticket/presentation/ticket_screen.dart';

/// Accessibility screenshot flow: the six main screens, meant to be driven with
/// `--dart-define=TEXT_SCALE=1.3` / `2.0` (and `REDUCE_MOTION=true`,
/// `THEME=dark`) through `tool/drive_shots.sh`. Same SHOT hook as app_flow_test.
Future<void> _waitFor(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 15)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
  expect(finder, findsWidgets);
}

Future<void> _settle(WidgetTester tester, [int frames = 15]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _shot(IntegrationTestWidgetsFlutterBinding binding, String name) async {
  debugPrint('SHOT $name');
  await Future<void>.delayed(const Duration(milliseconds: 2500));
  // Android needs convertFlutterSurfaceToImage() for in-app captures and the
  // host grabs the screen with adb anyway; keep the in-app capture for iOS.
  if (!Platform.isAndroid) await binding.takeScreenshot(name);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('main screens at the forced text scale', (tester) async {
    final container = await bootstrap();
    await container.read(authRepositoryProvider).logout();
    container.read(reminderSchedulerProvider).promptEnabled = false;
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));
    await _waitFor(tester, find.byType(OnboardScreen));
    await _settle(tester);
    await _shot(binding, 'a11y-onboard');

    await tester.tap(find.byType(MsButton).at(1));
    await _waitFor(tester, find.byType(TextField));
    await tester.enterText(find.byType(TextField).first, 'maria@stepnetwork.dk');
    await tester.pump();
    // On Android the soft keyboard covers the button; drop focus first.
    FocusManager.instance.primaryFocus?.unfocus();
    await _settle(tester, 5);
    await tester.ensureVisible(find.byType(MsButton).first);
    await tester.tap(find.byType(MsButton).first);
    await _waitFor(tester, find.byType(CodeInput));
    await _settle(tester, 5);
    await tester.enterText(find.byType(TextField).first, MockServer.validCode);
    await _waitFor(tester, find.byType(ConsentScreen));
    await _settle(tester, 5);
    await _shot(binding, 'a11y-consent');
    // At 200 % the button and the policy link sit below the fold, as on
    // setup below. Worth a shot of its own: this screen is a legal notice,
    // so somebody reading at 200 % has to be able to reach the whole of it.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
    await _settle(tester, 5);
    await _shot(binding, 'a11y-consent-bottom');
    // The five-line notice (2026-12-18) outgrew a fixed drag at 200 %: keep
    // scrolling until the button is really there, not where it used to be.
    await tester.scrollUntilVisible(find.byKey(const ValueKey('consentAcknowledge')), 300, scrollable: find.byType(Scrollable).first);
    await _settle(tester, 5);
    await tester.tap(find.byKey(const ValueKey('consentAcknowledge')));
    await _waitFor(tester, find.byType(SetupScreen));
    await _settle(tester, 5);
    await _shot(binding, 'a11y-setup');
    // At 200 % the primary button sits below the fold (lazily built): scroll first.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
    await _settle(tester, 5);
    await _shot(binding, 'a11y-setup-bottom');
    await tester.tap(find.byType(MsButton).last);
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester);
    await _shot(binding, 'a11y-program');
    await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -900));
    await _settle(tester, 5);
    await _shot(binding, 'a11y-program-list');

    final router = container.read(routerProvider);
    unawaited(router.push(Routes.session('mc2')));
    await _waitFor(tester, find.byType(SessionScreen));
    await _settle(tester);
    await _shot(binding, 'a11y-session');

    router.go(Routes.day);
    await _waitFor(tester, find.byType(MyDayScreen));
    await _settle(tester);
    await _shot(binding, 'a11y-day');

    router.go(Routes.ticket);
    await _waitFor(tester, find.byType(TicketScreen));
    await _settle(tester);
    await _shot(binding, 'a11y-ticket');

    router.go(Routes.meet);
    await _waitFor(tester, find.byType(MeetScreen));
    await _settle(tester);
    await _shot(binding, 'a11y-meet');

    router.go(Routes.settings);
    await _waitFor(tester, find.byType(SettingsScreen));
    await _settle(tester);
    await _shot(binding, 'a11y-settings');
    await tester.drag(find.byType(ListView).first, const Offset(0, -900));
    await _settle(tester, 5);
    await _shot(binding, 'a11y-settings-2');
  });
}
