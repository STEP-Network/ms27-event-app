import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/widgets.dart';
import 'package:ms27_app/features/leads/data/lead_request_repository.dart';
import 'package:ms27_app/features/leads/presentation/lead_request_sheet.dart';

import '../support/pump_app.dart';

class _Repo extends Mock implements LeadRequestRepository {}

final _request = LeadRequest(
  id: 'lead-1',
  companyId: 'c1',
  companyName: 'Adform',
  scannedAt: DateTime(2027, 1, 28, 10, 15),
  willShare: const LeadSharedFields(name: 'Mette Holm', title: 'Head of Media', company: 'DR', email: 'mette@dr.dk'),
);

/// The sheet that is the entire legal basis for a stand holding an address
/// (2026-12-16).
///
/// The ticket terms cover name, company and job title. A contact detail needs
/// her own yes at the moment it is asked for, and this sheet is that moment —
/// so what it has to get right is not the layout but the conditions that make
/// a consent valid: the stand is named, what they would get is listed rather
/// than described, and neither answer is made easier than the other.
void main() {
  late _Repo repo;

  setUp(() {
    repo = _Repo();
    when(() => repo.decide(any(), approve: any(named: 'approve'), at: any(named: 'at'))).thenAnswer((_) async {});
  });

  Future<void> openSheet(WidgetTester tester) async {
    await pumpScreen(
      tester,
      Scaffold(
        body: Builder(
          builder: (ctx) => TextButton(onPressed: () => showLeadRequestSheet(ctx, _request), child: const Text('open')),
        ),
      ),
      overrides: screenOverrides(sessions: const [], leadRequestRepo: repo),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('names the stand and lists every field it would release', (tester) async {
    await openSheet(tester);

    expect(find.text('Adform'), findsOneWidget);
    // Field by field. "Your details" is not something anybody can agree to
    // without being told what it covers — and the email is the whole point.
    expect(find.text('Mette Holm'), findsOneWidget);
    expect(find.text('Head of Media'), findsOneWidget);
    expect(find.text('DR'), findsOneWidget);
    expect(find.text('mette@dr.dk'), findsOneWidget);
    expect(find.textContaining('may contact you by email'), findsOneWidget, reason: 'the yes IS the contact consent (2026-12-22)');
    expect(find.textContaining('can be taken back'), findsOneWidget);
  });

  testWidgets('both answers are offered, and neither is made easier', (tester) async {
    await openSheet(tester);

    final yes = tester.widget<MsButton>(find.byKey(const ValueKey('leadRequestApprove')));
    final no = tester.widget<MsButton>(find.byKey(const ValueKey('leadRequestDecline')));
    expect(yes.onPressed, isNotNull);
    expect(no.onPressed, isNotNull);
    // Same width, side by side: a sheet with a loud yes and a quiet no
    // collects a consent that is not freely given.
    final yesBox = tester.getSize(find.byKey(const ValueKey('leadRequestApprove')));
    final noBox = tester.getSize(find.byKey(const ValueKey('leadRequestDecline')));
    expect(yesBox.width, closeTo(noBox.width, 1));
    expect(yesBox.height, closeTo(noBox.height, 1));
  });

  testWidgets('yes releases the fields, with this device\'s clock', (tester) async {
    await openSheet(tester);
    final before = DateTime.now();
    await tester.tap(find.byKey(const ValueKey('leadRequestApprove')));
    await tester.pumpAndSettle();

    final call = verify(() => repo.decide('lead-1', approve: captureAny(named: 'approve'), at: captureAny(named: 'at'))).captured;
    expect(call[0], isTrue);
    // Her own clock: she answers at the stand and the phone may not find
    // signal until much later, and the record should say when she agreed.
    final at = call[1] as DateTime;
    expect(at.isBefore(before.subtract(const Duration(seconds: 5))), isFalse);
  });

  testWidgets('no is a decision too, and it is recorded as one', (tester) async {
    await openSheet(tester);
    await tester.tap(find.byKey(const ValueKey('leadRequestDecline')));
    await tester.pumpAndSettle();

    // Not simply closing the sheet: a refusal that is not written down means
    // the stand keeps being told she has not answered.
    verify(() => repo.decide('lead-1', approve: false, at: any(named: 'at'))).called(1);
  });

  testWidgets('one tap only — a second is ignored while the first is saving', (tester) async {
    await openSheet(tester);
    await tester.tap(find.byKey(const ValueKey('leadRequestApprove')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('leadRequestApprove')), warnIfMissed: false);
    await tester.pump();

    verify(() => repo.decide(any(), approve: any(named: 'approve'), at: any(named: 'at'))).called(1);
  });
}
