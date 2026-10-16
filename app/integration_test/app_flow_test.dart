import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/ticket/presentation/ticket_screen.dart';

/// Pumps frames until [finder] matches (pumpAndSettle never returns while the live
/// badge pulses, and router redirects need a few frames).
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

/// Phase-2 happy path against the mock backend: email → code 123456 → setup →
/// programme, then the ticket and settings screens. Locale-independent (finds by
/// type, not label). Screenshots land where the driver puts them.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('email + code → setup → program → ticket → settings', (tester) async {
    final container = await bootstrap();
    // Start from a clean account so the flow is the same on every run.
    await container.read(authRepositoryProvider).logout();
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));
    await _waitFor(tester, find.byType(OnboardScreen));
    await _settle(tester);
    await binding.takeScreenshot('app-onboard');

    // Landing: scan (primary) + "find by email" (ghost).
    await tester.tap(find.byType(MsButton).at(1));
    await _waitFor(tester, find.byType(TextField));
    await tester.enterText(find.byType(TextField).first, 'maria@stepnetwork.dk');
    await tester.pump();
    await tester.tap(find.byType(MsButton).first);
    await _waitFor(tester, find.byType(CodeInput));
    await _settle(tester, 5);
    await binding.takeScreenshot('app-code');

    await tester.enterText(find.byType(TextField).first, MockServer.validCode);
    await _waitFor(tester, find.byType(SetupScreen));

    await tester.tap(find.byType(MsButton).last);
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester);
    await binding.takeScreenshot('app-program');

    final router = container.read(routerProvider);
    router.go(Routes.ticket);
    await _waitFor(tester, find.byType(TicketScreen));
    await _settle(tester);
    await binding.takeScreenshot('app-ticket');

    router.go('${Routes.more}/settings');
    await _waitFor(tester, find.byType(SettingsScreen));
    await _settle(tester);
    await binding.takeScreenshot('app-settings');
  });
}
