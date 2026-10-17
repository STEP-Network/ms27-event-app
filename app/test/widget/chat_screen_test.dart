import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/meet/domain/chat_repository.dart';
import 'package:ms27_app/features/meet/presentation/chat_screen.dart';

import '../support/pump_app.dart';

class _ChatRepo extends Mock implements ChatRepository {}

void main() {
  late _ChatRepo repo;
  const m = Meeting(id: 'mt-p4', personId: 'p4', direction: MeetingDirection.outgoing, status: MeetingStatus.accepted, startMin: 840, location: 'Meeting lounge A, expo floor');

  setUp(() {
    repo = _ChatRepo();
    when(() => repo.send(any(), any(), quick: any(named: 'quick'))).thenAnswer((_) async {});
    when(() => repo.markRead(any())).thenAnswer((_) async {});
    when(() => repo.refresh(any())).thenAnswer((_) async {});
  });

  testWidgets('meeting card, empty hint, quick replies from the content list send as quick', (tester) async {
    await pumpScreen(tester, const ChatScreen(id: 'p4'), overrides: screenOverrides(sessions: const [], people: testPeople, meetings: const [m], chatRepo: repo));
    expect(find.text('Line Andersen'), findsOneWidget);
    expect(find.text('14:00, Meeting lounge A, expo floor'), findsOneWidget);
    expect(find.text('Say hi, or let Line know where you are.'), findsOneWidget);
    expect(find.text('On my way'), findsOneWidget);
    expect(find.text("I'm at the table"), findsOneWidget);
    await tester.tap(find.text('Running 5 min late'));
    await tester.pumpAndSettle();
    verify(() => repo.send('mt-p4', 'Running 5 min late', quick: true)).called(1);
    verify(() => repo.markRead('mt-p4')).called(greaterThanOrEqualTo(1));
  });

  testWidgets('typing + Enter sends; bubbles sit on their own sides', (tester) async {
    final chats = {
      'mt-p4': [
        ChatMessage(id: 'a', meetingId: 'mt-p4', fromMe: true, body: 'On my way', createdAt: DateTime(2027, 1, 28, 13, 50)),
        ChatMessage(id: 'b', meetingId: 'mt-p4', fromMe: false, body: 'Great, see you there!', createdAt: DateTime(2027, 1, 28, 13, 51)),
      ],
    };
    await pumpScreen(tester, const ChatScreen(id: 'mt-p4'), overrides: screenOverrides(sessions: const [], people: testPeople, meetings: const [m], chats: chats, chatRepo: repo));
    expect(find.text('Great, see you there!'), findsOneWidget);
    final mine = tester.getCenter(find.text('On my way').first); // the bubble; the quick-reply chip comes later
    final theirs = tester.getCenter(find.text('Great, see you there!'));
    expect(mine.dx, greaterThan(theirs.dx));
    await tester.enterText(find.byType(TextField), 'Table 4 by the window');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
    verify(() => repo.send('mt-p4', 'Table 4 by the window')).called(1);
  });
}
