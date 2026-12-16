import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/inbox/domain/inbox_repository.dart';
import 'package:ms27_app/features/inbox/presentation/inbox_screen.dart';
import 'package:ms27_app/features/meet/domain/meeting_repository.dart';

import '../support/pump_app.dart';

class _InboxRepo extends Mock implements InboxRepository {}

class _MeetingRepo extends Mock implements MeetingRepository {}

void main() {
  final day = DateTime.now();
  final items = [
    InboxItem(id: 'sp1', kind: InboxKind.sponsored, sponsor: 'Adform', title: 'Meet Adform at the expo', body: 'Drop by the stand.', createdAt: day, deepLink: 'ms27://more/inbox', pushId: 'push-sp1'),
    InboxItem(id: 'n3', kind: InboxKind.request, title: 'Jonas Sørensen wants to meet', body: 'Proposed 12:30 at the coffee bar.', createdAt: day.subtract(const Duration(days: 1)), personId: 'p2', deepLink: 'ms27://meet/person/p2'),
    InboxItem(id: 'n2', kind: InboxKind.seat, title: 'Seat booked', body: 'Charlie at 15:15.', createdAt: day.subtract(const Duration(days: 1)), read: true, sessionId: 'mc6'),
  ];
  const m = Meeting(id: 'mt-p2', personId: 'p2', direction: MeetingDirection.incoming, status: MeetingStatus.pending, startMin: 750, location: 'Coffee bar by the Main Stage');

  group('routing', () {
    test('follows the prototype: link → session, chat → chat, pid → person, rate → sheet, lead → settings', () {
      expect(inboxTargetFor(items[2], branch: Routes.more), isA<InboxPush>().having((t) => t.location, 'location', '/more/session/mc6'));
      expect(inboxTargetFor(items[1], branch: Routes.more), isA<InboxGo>().having((t) => t.location, 'location', '/meet/person/p2'));
      expect(
        inboxTargetFor(InboxItem(id: 'c', kind: InboxKind.chat, title: '', body: '', createdAt: day, personId: 'p4', deepLink: 'ms27://meet/chat/p4'), branch: Routes.program),
        isA<InboxGo>().having((t) => t.location, 'location', '/meet/chat/p4'),
      );
      expect(inboxTargetFor(InboxItem(id: 'r', kind: InboxKind.rate, title: '', body: '', createdAt: day, sessionId: 'm3'), branch: Routes.program), isA<InboxRate>().having((t) => t.sessionId, 'sessionId', 'm3'));
      // A stand asking for her details goes to the request (2026-12-16). It
      // used to go to Settings, where a standing lead switch lived; that
      // switch is gone, so the row announcing the scan led nowhere useful.
      expect(
        inboxTargetFor(
          InboxItem(id: 'l', kind: InboxKind.lead, title: '', body: '', createdAt: day, deepLink: 'ms27://more/requests?lead=lead-9'),
          branch: Routes.program,
        ),
        isA<InboxGo>().having((t) => t.location, 'location', '/more/requests?lead=lead-9'),
      );
      // And an older row whose link the app cannot parse still lands on the
      // list rather than on a dead end.
      expect(
        inboxTargetFor(InboxItem(id: 'l2', kind: InboxKind.lead, title: '', body: '', createdAt: day, deepLink: 'ms27://leads/lead-9'), branch: Routes.program),
        isA<InboxGo>().having((t) => t.location, 'location', Routes.requests),
      );
      expect(inboxTargetFor(items[0], branch: Routes.more), isA<InboxStay>());
      expect(inboxTargetFor(InboxItem(id: 'o', kind: InboxKind.organiser, title: '', body: '', createdAt: day), branch: Routes.more), isA<InboxStay>());
    });

    test('with chat cut, a chat row goes to the person instead', () {
      final chat = InboxItem(id: 'c', kind: InboxKind.chat, title: '', body: '', createdAt: day, personId: 'p4', deepLink: 'ms27://meet/chat/p4');
      expect(
        inboxTargetFor(chat, branch: Routes.program, chatEnabled: false),
        isA<InboxGo>().having((t) => t.location, 'location', '/meet/person/p4'),
        reason: 'spec §11 cut order #2 — the row must not lead into a closed route',
      );
      expect(inboxTargetFor(chat, branch: Routes.program), isA<InboxGo>().having((t) => t.location, 'location', '/meet/chat/p4'));
    });

    test('API rows parse the deep link into the person / session', () {
      final chat = InboxItem.fromApiJson({'id': 'x', 'kind': 'chat', 'title': 'Line', 'body': 'hi', 'deepLink': 'ms27://meet/chat/p4', 'pushId': null, 'readAt': null, 'createdAt': '2027-01-28T12:00:00Z'});
      expect(chat.personId, 'p4');
      expect(chat.kind, InboxKind.chat);
      final seat = InboxItem.fromApiJson({'id': 'y', 'kind': 'seat', 'title': '', 'body': '', 'deepLink': 'ms27://program/session/mc6', 'pushId': 'p', 'readAt': '2027-01-28T12:00:00Z', 'createdAt': '2027-01-28T12:00:00Z'});
      expect(seat.sessionId, 'mc6');
      expect(seat.read, isTrue);
    });
  });

  testWidgets('sponsored eyebrow, unread dots, Mark all read, inline Accept on the pending request', (tester) async {
    final inbox = _InboxRepo();
    final meetings = _MeetingRepo();
    when(() => inbox.markRead(any())).thenAnswer((_) async {});
    when(() => inbox.markAllRead()).thenAnswer((_) async {});
    when(() => inbox.pushOpened(any())).thenAnswer((_) async {});
    when(() => meetings.accept(any())).thenAnswer((_) async {});
    await pumpScreen(
      tester,
      const InboxScreen(),
      overrides: screenOverrides(sessions: const [], people: testPeople, meetings: const [m], inbox: items, inboxRepo: inbox, meetingRepo: meetings),
    );
    expect(find.text('Sponsored by Adform'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);
    expect(find.text('Yesterday'), findsNWidgets(2));
    expect(find.text('now'), findsOneWidget);
    expect(find.text('Accept'), findsOneWidget);
    expect(find.text('Other time'), findsOneWidget);
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();
    verify(() => meetings.accept('mt-p2')).called(1);
    expect(find.text('Meeting confirmed. Added to My day'), findsOneWidget);
    await tester.tap(find.text('Meet Adform at the expo'));
    await tester.pumpAndSettle();
    verify(() => inbox.markRead('sp1')).called(1);
    verify(() => inbox.pushOpened('push-sp1')).called(1);
    await tester.tap(find.text('Mark all read'));
    verify(() => inbox.markAllRead()).called(1);
  });
}
