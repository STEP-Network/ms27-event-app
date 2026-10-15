import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';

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

/// Phase-1 happy path against the mock backend: bind a ticket → skip setup →
/// the programme renders. Locale-independent (finds by type, not label).
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('bind → setup → program', (tester) async {
    final container = await bootstrap();
    // Start from a clean account so the flow is the same on every run.
    await container.read(authRepositoryProvider).logout();
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));
    await _waitFor(tester, find.byType(OnboardScreen));

    await tester.enterText(find.byType(TextField).first, 'maria@stepnetwork.dk');
    await tester.pump();
    await tester.tap(find.byType(MsButton).first);
    await _waitFor(tester, find.byType(SetupScreen));

    await tester.tap(find.byType(MsButton).last);
    await _waitFor(tester, find.byType(ProgramScreen));

    // Let the data streams, images and the strip settle before the capture.
    for (var i = 0; i < 15; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await binding.takeScreenshot('app-program');
  });
}
