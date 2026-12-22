import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';

import '../support/pump_app.dart';

void main() {
  final meetings = [
    const Meeting(id: 'mt-p2', personId: 'p2', direction: MeetingDirection.incoming, status: MeetingStatus.pending, startMin: 750, location: 'Coffee bar by the Main Stage'),
    const Meeting(id: 'mt-p4', personId: 'p4', direction: MeetingDirection.outgoing, status: MeetingStatus.accepted, startMin: 840, location: 'Meeting lounge A, expo floor'),
    const Meeting(id: 'mt-p9', personId: 'p9', direction: MeetingDirection.outgoing, status: MeetingStatus.pending, startMin: 900, location: 'Meeting lounge A, expo floor'),
  ];
  final contacts = [Contact(person: testPeople[0], metAt: DateTime(2027, 1, 28, 9, 28))];

  testWidgets('rows carry the prototype statuses: Speaker, Request, time, Wants to meet, Requested, Met', (tester) async {
    await pumpScreen(tester, const MeetScreen(), overrides: screenOverrides(sessions: const [], people: testPeople, meetings: meetings, contacts: contacts));
    expect(find.text('Speaker'), findsOneWidget);
    expect(find.text('Request'), findsOneWidget); // p1 only (p3 is a speaker)
    expect(find.text('14:00'), findsOneWidget); // p4 accepted
    expect(find.text('Wants to meet'), findsOneWidget); // p2 incoming
    expect(find.text('Requested'), findsOneWidget); // p9 outgoing
    expect(find.textContaining('Met'), findsWidgets); // p1 saved
    expect(find.text('People I met'), findsOneWidget);
    expect(find.text('1 saved contact'), findsOneWidget);
    expect(find.text('Suggested for you'), findsNothing);
    expect(find.textContaining("You're hidden"), findsNothing);
  });

  testWidgets('an organiser-hidden profile is told so; a complementary trade brings suggestions without speakers or open meetings', (tester) async {
    await pumpScreen(
      tester,
      const MeetScreen(),
      overrides: screenOverrides(
        sessions: const [],
        people: testPeople,
        meetings: meetings,
        profile: const Profile(name: 'Ulrik', onboarded: true, visible: false, workType: 'adv'),
      ),
    );
    // Out of the list means an organiser took her out — it is not a switch
    // she can flip, so there is nothing to send her to (2026-12-16).
    expect(find.textContaining('taken you out of the attendee list'), findsOneWidget);
    expect(find.text('Change'), findsNothing);
    expect(find.text('Suggested for you'), findsOneWidget);
    // An advertiser is matched with the agency side: p4 (p1 is already a
    // saved contact, p3 is a speaker, and p9's adv side is not
    // complementary). Interests stopped being a reason on 2026-12-22.
    expect(find.text('Works in agency'), findsOneWidget);
    expect(find.textContaining('Data & measurement'), findsNothing);
  });

  testWidgets('group chips and search narrow the list; empty state names the query', (tester) async {
    await pumpScreen(tester, const MeetScreen(), overrides: screenOverrides(sessions: const [], people: testPeople));
    final speakers = find.widgetWithText(MsChip, 'Speakers');
    await tester.ensureVisible(speakers);
    await tester.tap(speakers);
    await tester.pumpAndSettle();
    expect(find.text('Daniel Knapp'), findsOneWidget);
    expect(find.text('Mette Holm'), findsNothing);
    final everyone = find.widgetWithText(MsChip, 'Everyone');
    await tester.ensureVisible(everyone);
    await tester.tap(everyone);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'matas');
    await tester.pumpAndSettle();
    expect(find.text('Camilla Friis'), findsOneWidget);
    expect(find.text('Mette Holm'), findsNothing);
    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No one matches "zzz".'), findsOneWidget);
  });
}
