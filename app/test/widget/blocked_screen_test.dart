import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/safety/data/safety_repository.dart';
import 'package:ms27_app/features/safety/presentation/blocked_screen.dart';

import '../support/pump_app.dart';

class _Repo extends Mock implements SafetyRepository {}

/// Settings → Privacy → Blocked people. The list is my own blocks and nothing
/// else; the people who blocked *me* are deliberately absent, which is the
/// same disclosure the server's identical 404 exists to prevent.
void main() {
  late _Repo repo;

  setUp(() {
    repo = _Repo();
    when(() => repo.unblock(any())).thenAnswer((_) async {});
  });

  final mette = BlockedPerson(accountId: 'p1', name: 'Mette Holm', company: 'DR', blockedAt: DateTime(2027, 1, 20, 14, 5));

  testWidgets('empty: it says so plainly rather than showing a bare screen', (tester) async {
    await pumpScreen(tester, const BlockedScreen(), overrides: screenOverrides(sessions: const [], safetyRepo: repo));
    await tester.pumpAndSettle();

    expect(find.text('Blocked people'), findsOneWidget);
    expect(find.text('You have not blocked anyone.'), findsOneWidget);
    // No explanation of unblocking on a screen with nothing to unblock.
    expect(find.textContaining('they are not told'), findsNothing);
  });

  testWidgets('a blocked person shows with their company and when, and can be unblocked', (tester) async {
    await pumpScreen(tester, const BlockedScreen(), overrides: screenOverrides(sessions: const [], safetyRepo: repo, blocked: [mette]));
    await tester.pumpAndSettle();

    expect(find.text('Mette Holm'), findsOneWidget);
    expect(find.textContaining('DR'), findsOneWidget);
    expect(find.textContaining('20 Jan 2027'), findsOneWidget);
    expect(find.textContaining('they are not told'), findsOneWidget);

    await tester.tap(find.text('Unblock'));
    await tester.pumpAndSettle();

    verify(() => repo.unblock('p1')).called(1);
    expect(find.text('Unblocked.'), findsOneWidget);
  });
}
