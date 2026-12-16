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
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/features/agenda/presentation/my_day_screen.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';

/// Screenshots of how a BREAKOUT is presented, for a review with the people
/// planning the programme (asked for 2026-11-30). Drive it with
/// `MS27_DRIVE_TARGET=integration_test/breakout_shots_test.dart tool/drive_shots.sh <device> <out>`.
///
/// Same SHOT hook and helpers as the other drives, deliberately duplicated
/// rather than shared: these files are each a linear script and a shared
/// harness would make every one of them harder to read than it is long.
Future<void> _waitFor(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 20)}) async {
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
  if (!Platform.isAndroid) await binding.takeScreenshot(name);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('how a breakout looks in the programme, in a track and on its own page', (tester) async {
    final container = await bootstrap();
    await container.read(authRepositoryProvider).logout();
    container.read(reminderSchedulerProvider).promptEnabled = false;
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));

    // Sign in with the mock ticket and clear the three onboarding screens.
    await _waitFor(tester, find.byType(OnboardScreen));
    await _settle(tester);
    await tester.tap(find.byType(MsButton).at(1));
    await _waitFor(tester, find.byType(TextField));
    await tester.enterText(find.byType(TextField).first, 'maria@stepnetwork.dk');
    await tester.pump();
    FocusManager.instance.primaryFocus?.unfocus();
    await _settle(tester, 5);
    await tester.ensureVisible(find.byType(MsButton).first);
    await tester.tap(find.byType(MsButton).first);
    await _waitFor(tester, find.byType(CodeInput));
    await _settle(tester, 5);
    await tester.enterText(find.byType(TextField).first, MockServer.validCode);
    await _waitFor(tester, find.byType(ConsentScreen));
    await _settle(tester, 5);
    // One button since 2026-12-16: the screen informs, it does not ask.
    final ack = find.byKey(const ValueKey('consentAcknowledge'));
    await tester.dragUntilVisible(ack, find.byType(ListView).last, const Offset(0, -200));
    await _settle(tester, 3);
    await tester.tap(ack);
    await _waitFor(tester, find.byType(SetupScreen));
    await _settle(tester, 5);
    final cta = find.widgetWithText(MsButton, 'Skip for now');
    await tester.dragUntilVisible(cta, find.byType(ListView).last, const Offset(0, -200));
    await _settle(tester, 3);
    await tester.tap(cta);

    // 1. The whole programme, so the breakouts can be seen in context.
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester);
    await _shot(binding, 'breakout-1-programme-all');

    // 2. The Breakouts filter: the four track chips appear under the segments.
    await tester.tap(find.text('Breakouts'));
    await _settle(tester, 8);
    await _shot(binding, 'breakout-2-filter-breakouts');

    // 3. One track only.
    final track = find.widgetWithText(MsChip, 'Creative, Brand & Effect');
    await tester.ensureVisible(track);
    await tester.tap(track);
    await _settle(tester, 8);
    await _shot(binding, 'breakout-3-one-track');

    // 4. A breakout's own page: b3, the one fixture with a named speaker.
    final router = container.read(routerProvider);
    unawaited(router.push(Routes.session('b3')));
    await _waitFor(tester, find.byType(SessionScreen));
    await _settle(tester);
    await _shot(binding, 'breakout-4-session');

    // 5. The same breakout further down its own page (description, Q&A, map).
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -700));
    await _settle(tester, 8);
    await _shot(binding, 'breakout-5-session-lower');

    // 6. Added to My day, next to a main-stage talk and a masterclass.
    router.go(Routes.day);
    await _waitFor(tester, find.byType(MyDayScreen));
    await _settle(tester);
    await _shot(binding, 'breakout-6-my-day');
  });
}
