import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/content/presentation/forced_update_screen.dart';
import 'package:ms27_app/features/leads/data/lead_repository.dart';
import 'package:ms27_app/features/leads/presentation/lead_result_card.dart';
import 'package:ms27_app/features/leads/presentation/leads_screen.dart';

import '../support/pump_app.dart';

class _LeadRepo extends Mock implements LeadRepository {}

void main() {
  final consented = Lead(
    id: 'lead-1',
    ticketId: '6f1a2b3c-0000-4000-8000-000000000000',
    consentGranted: true,
    sharedFields: const LeadSharedFields(name: 'Mette Holm', title: 'Head of Media', company: 'Carat', email: 'mette@carat.example'),
    rating: 'hot',
    scannedAt: DateTime(2027, 1, 28, 9, 12),
  );
  final silent = Lead(id: 'lead-2', ticketId: 'abcdef12-1111-4000-8000-000000000000', scannedAt: DateTime(2027, 1, 28, 9, 15));
  late _LeadRepo repo;

  setUp(() {
    repo = _LeadRepo();
    when(() => repo.update(any(), note: any(named: 'note'), rating: any(named: 'rating'))).thenAnswer((_) async {});
  });

  testWidgets('empty state, then consented and non-consented rows with search', (tester) async {
    await pumpScreen(tester, const LeadsScreen(), overrides: screenOverrides(sessions: const [], leadRepo: repo));
    expect(find.text('No leads yet'), findsOneWidget);
    expect(find.text('Export CSV'), findsNothing);

    await pumpScreen(tester, const LeadsScreen(), overrides: screenOverrides(sessions: const [], leadRepo: repo, leads: [consented, silent]));
    expect(find.text('Export CSV'), findsOneWidget);
    expect(find.text('2 scanned, 1 shared details'), findsOneWidget);
    expect(find.text('Mette Holm'), findsOneWidget);
    expect(find.text('Head of Media, Carat'), findsOneWidget);
    expect(find.text('Ticket MS27-ABCDEF12'), findsOneWidget);
    expect(find.text("Hasn't shared details"), findsOneWidget);
    expect(find.text('Hot'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'carat');
    await tester.pump();
    expect(find.text('Mette Holm'), findsOneWidget);
    expect(find.text('Ticket MS27-ABCDEF12'), findsNothing);
  });

  testWidgets('expanding a row shows the result card; rating chip and note patch through the repository', (tester) async {
    await pumpScreen(tester, const LeadsScreen(), overrides: screenOverrides(sessions: const [], leadRepo: repo, leads: [silent]));
    await tester.tap(find.text('Ticket MS27-ABCDEF12'));
    await tester.pump();
    expect(find.byType(LeadResultCard), findsOneWidget);
    expect(find.text("This attendee hasn't shared their details. The scan counts, but no contact data was passed on."), findsOneWidget);
    await tester.tap(find.text('Warm'));
    await tester.pump();
    verify(() => repo.update('lead-2', rating: any(named: 'rating'))).called(1);
    await tester.enterText(find.widgetWithText(TextField, 'Add a note (what they\'re interested in, follow-up…)'), 'Follow up');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    verify(() => repo.update('lead-2', note: any(named: 'note'))).called(1);
  });

  testWidgets('scan errors become toasts', (tester) async {
    when(() => repo.scan(any())).thenThrow(const ApiException(statusCode: 404, code: ApiErrorCodes.ticketNotFound));
    // The camera cannot run in a widget test; a stub scanner returns the payload.
    await pumpScreen(
      tester,
      LeadsScreen(scanner: (_, {required title, required hint}) async => 'MS27|bad|x'),
      overrides: screenOverrides(sessions: const [], leadRepo: repo),
    );
    await tester.tap(find.text('Scan a ticket'));
    await tester.pumpAndSettle();
    verify(() => repo.scan('MS27|bad|x')).called(1);
    expect(find.text("That's not a valid Media Summit ticket"), findsOneWidget);
  });

  testWidgets('forced-update screen renders the copy and the store button', (tester) async {
    await pumpScreen(tester, const ForcedUpdateScreen(), overrides: screenOverrides(sessions: const [], flags: const {'minAppVersion': '9.0.0', 'storeUrl': {'ios': 'https://apps.apple.com/x'}}));
    expect(find.text('Update the app'), findsOneWidget);
    expect(find.text('Open the store'), findsOneWidget);
  });
}
