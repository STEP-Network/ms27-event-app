import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/notifications/reminder_scheduler.dart';
import 'package:ms27_app/features/agenda/presentation/my_day_screen.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';

/// Profile-mode timeline of the hot path: scroll the programme, open a session,
/// back, My day, scroll. Run through `test_driver/perf_driver.dart` with
/// `--profile`; the driver writes the frame-time summary to `build/perf/`.
Future<void> _waitFor(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 20)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
  expect(finder, findsWidgets);
}

Future<void> _settle(WidgetTester tester, [int frames = 10]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('program → session → my day frame times', (tester) async {
    final container = await bootstrap();
    await container.read(authRepositoryProvider).logout();
    container.read(reminderSchedulerProvider).promptEnabled = false;
    // Bind + onboard through the repositories: `enterText` does not reach a
    // real IME in profile mode, and the sign-in path is not what is measured.
    final auth = container.read(authRepositoryProvider);
    await auth.start('perf@stepnetwork.dk');
    await auth.verify('perf@stepnetwork.dk', MockServer.validCode);
    await container.read(profileRepositoryProvider).update((p) => p.copyWith(onboarded: true));
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester, 20);

    final router = container.read(routerProvider);
    await binding.traceAction(() async {
      final list = find.byType(CustomScrollView).first;
      for (var i = 0; i < 4; i++) {
        await tester.fling(list, const Offset(0, -800), 2500);
        await _settle(tester, 8);
      }
      for (var i = 0; i < 4; i++) {
        await tester.fling(list, const Offset(0, 800), 2500);
        await _settle(tester, 8);
      }
      unawaited(router.push(Routes.session('m3')));
      await _waitFor(tester, find.byType(SessionScreen));
      await _settle(tester);
      router.pop();
      await _settle(tester);
      router.go(Routes.day);
      await _waitFor(tester, find.byType(MyDayScreen));
      await _settle(tester);
      final day = find.byType(ListView).first;
      await tester.fling(day, const Offset(0, -600), 2000);
      await _settle(tester, 8);
      await tester.fling(day, const Offset(0, 600), 2000);
      await _settle(tester, 8);
    }, reportKey: 'program_flow_timeline');
  });
}
