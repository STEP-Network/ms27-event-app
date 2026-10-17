import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/mock/mock_apis.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/outbox/outbox_worker.dart';
import 'package:ms27_app/features/contacts/data/cached_contact_repository.dart';
import 'package:ms27_app/features/meet/data/cached_meeting_repository.dart';
import 'package:ms27_app/features/meet/data/chat_repository_impl.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

import 'mock_server_test.dart' show testServer;

/// Optimistic meeting / chat / contact writes replayed through the outbox
/// against the mock server.
void main() {
  late AppDatabase db;
  late MockServer server;
  late OutboxWorker worker;
  late CachedMeetingRepository meetings;
  late CachedChatRepository chat;
  late CachedContactRepository contacts;
  const loungeA = MeetingLocation(id: 'loc-1', name: 'Meeting lounge A, expo floor', tables: 12);

  setUpAll(tzdata.initializeTimeZones);
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    server = testServer();
    await server.ensureLoaded();
    await server.handle('POST', '/auth/bind-qr', {'qr': '12345678'});
    worker = OutboxWorker(db, MockOutboxTransport(server), baseDelay: const Duration(milliseconds: 5));
    meetings = CachedMeetingRepository(db, MockMeetingApi(server), worker);
    chat = CachedChatRepository(db, MockMeetingApi(server), worker);
    contacts = CachedContactRepository(db, MockContactApi(server), worker);
  });
  tearDown(() async {
    meetings.dispose();
    worker.dispose();
    server.dispose();
    await db.close();
  });

  test('refresh maps the seeded incoming request with its person', () async {
    await meetings.refresh();
    final all = await meetings.watchMeetings().first;
    expect(all.single.personId, 'p2');
    expect(all.single.isIncomingRequest, isTrue);
    expect(all.single.location, 'Coffee bar by the Main Stage');
    expect((await db.socialDao.getPerson('p2'))!.name, 'Jonas Sørensen');
  });

  test('request: local pending row → server row after the drain', () async {
    final drained = worker.drained.first;
    await meetings.request(personId: 'p1', startMin: 11 * 60 + 15, location: loungeA, note: 'hi');
    var all = await meetings.watchMeetings().first;
    expect(all.single.pending, isTrue);
    expect(all.single.id, startsWith('local-'));
    await drained;
    all = await meetings.watchMeetings().first;
    expect(all.single.pending, isFalse);
    expect(all.single.id, isNot(startsWith('local-')));
    expect(all.single.direction, MeetingDirection.outgoing);
    expect(server.meetings.any((m) => m.recipientId == 'p1'), isTrue);
  });

  test('409 pair_has_open_meeting reverts the optimistic request and reports it', () async {
    await meetings.refresh();
    final failure = meetings.failures.first;
    await meetings.request(personId: 'p2', startMin: 14 * 60, location: loungeA);
    final f = await failure.timeout(const Duration(seconds: 5));
    expect(f.personId, 'p2');
    expect(f.error.code, 'pair_has_open_meeting');
    final all = await meetings.watchMeetings().first;
    expect(all.length, 1);
    expect(all.single.id, 'mt-p2');
  });

  test('accept confirms; decline removes; cancel + restore sends a new request', () async {
    await meetings.refresh();
    var drained = worker.drained.first;
    await meetings.accept('mt-p2');
    expect((await meetings.watchMeetings().first).single.status, MeetingStatus.accepted);
    await drained;
    expect(server.meetings.first.status, MeetingStatus.accepted);
    expect((await meetings.watchMeetings().first).single.pending, isFalse);
    drained = worker.drained.first;
    final m = (await meetings.watchMeetings().first).single;
    await meetings.cancel('mt-p2');
    expect(await meetings.watchMeetings().first, isEmpty);
    await drained;
    expect(server.meetings.first.status, MeetingStatus.cancelled);
    drained = worker.drained.first;
    await meetings.restore(m);
    await drained;
    expect(server.meetings.where((x) => x.isOpen && x.involves('p2')).length, 1);
  });

  test('propose flips to outgoing pending; the scripted accept lands on refresh', () async {
    await meetings.refresh();
    final drained = worker.drained.first;
    await meetings.propose(meetingId: 'mt-p2', startMin: 14 * 60, location: loungeA);
    final local = (await meetings.watchMeetings().first).single;
    expect(local.direction, MeetingDirection.outgoing);
    expect(local.startMin, 14 * 60);
    await drained;
    await server.pushes.first.timeout(const Duration(seconds: 5));
    await meetings.refresh();
    expect((await meetings.watchMeetings().first).single.status, MeetingStatus.accepted);
  });

  test('chat: send is pending until drained, reply arrives on refresh, markRead posts upToId', () async {
    await server.handle('POST', '/meetings/mt-p2/accept', null);
    await meetings.refresh();
    var drained = worker.drained.first;
    await chat.send('mt-p2', 'On my way', quick: true);
    expect((await chat.watchMessages('mt-p2').first).single.pending, isTrue);
    await drained;
    var lines = await chat.watchMessages('mt-p2').first;
    expect(lines.single.pending, isFalse);
    expect(lines.single.isQuick, isTrue);
    await server.pushes.first.timeout(const Duration(seconds: 5));
    await chat.refresh('mt-p2');
    lines = await chat.watchMessages('mt-p2').first;
    expect(lines.length, 2);
    expect(lines.last.fromMe, isFalse);
    drained = worker.drained.first;
    await chat.markRead('mt-p2');
    expect((await chat.watchMessages('mt-p2').first).last.readAt, isNotNull);
    await drained;
    expect(server.messages.where((m) => m['readAt'] != null).length, 1);
  });

  test('contacts: scan saves the card; remove deletes on the server; save-from-profile confirms', () async {
    final c = await contacts.scan(server.contactCodeOf(server.people[0]));
    expect(c.person.name, 'Mette Holm');
    expect((await contacts.watchContacts().first).single.person.email, isNotNull);
    var drained = worker.drained.first;
    await contacts.remove('p1');
    expect(await contacts.watchContacts().first, isEmpty);
    await drained;
    expect(server.contacts, isEmpty);
    drained = worker.drained.first;
    await contacts.save(server.people[3]);
    expect((await contacts.watchContacts().first).single.pending, isTrue);
    await drained;
    final saved = (await contacts.watchContacts().first).single;
    expect(saved.pending, isFalse);
    expect(saved.source, 'profile');
    expect(String.fromCharCodes(await contacts.exportVcf()), contains('FN:Line Andersen'));
  });
}
