import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

import 'mock_server_test.dart' show testServer;

/// Phase-3 mock routes against the contract: directory, availability, tables,
/// meetings state machine, chat gate, contacts, inbox.
void main() {
  late MockServer server;

  setUpAll(tzdata.initializeTimeZones);
  setUp(() async {
    server = testServer();
    await server.ensureLoaded();
    await server.handle('POST', '/auth/bind-qr', {'qr': '12345678'});
  });
  tearDown(() => server.dispose());

  String iso(String hhmm) => Meeting.startsAtIsoFor(int.parse(hhmm.split(':')[0]) * 60 + int.parse(hhmm.split(':')[1]));
  Map<String, Object?> err(MockResponse r) => (r.body['error']! as Map).cast<String, Object?>();

  group('directory', () {
    test('lists the 12 people, filters by q and group', () async {
      final all = await server.handle('GET', '/directory', null);
      expect((all.body['people']! as List).length, 12);
      final q = await server.handle('GET', '/directory?q=carat', null);
      expect((q.body['people']! as List).map((p) => (p! as Map)['displayName']), ['Mette Holm']);
      final speakers = await server.handle('GET', '/directory?group=speaker', null);
      expect((speakers.body['people']! as List).length, 3);
      expect(((speakers.body['people']! as List).first! as Map)['isSpeaker'], isTrue);
    });

    test('person detail carries the seeded incoming request; unknown → 404', () async {
      final res = await server.handle('GET', '/directory/p2', null);
      expect((res.body['meeting']! as Map)['status'], 'requested');
      expect((res.body['meeting']! as Map)['role'], 'recipient');
      expect(res.body['isContact'], isFalse);
      expect((await server.handle('GET', '/directory/nobody', null)).status, 404);
    });

    test('recommendations: sessions and roles, never speakers or open meetings, never an interests reason (2026-12-22)', () async {
      await server.handle('PATCH', '/me', {'workType': 'adv'});
      final res = await server.handle('GET', '/recommendations/people', null);
      final people = (res.body['people']! as List).cast<Map<String, Object?>>();
      expect(people.length, lessThanOrEqualTo(3));
      expect(people, isNotEmpty, reason: 'an advertiser has complementary people in the fixtures');
      final ids = people.map((p) => (p['person']! as Map)['id']).toList();
      expect(ids, isNot(contains('p6'))); // speaker
      expect(ids, isNot(contains('p2'))); // open meeting
      for (final p in people) {
        final kinds = [for (final r in p['reasons']! as List) (r as Map)['kind']];
        expect(kinds, isNot(contains('interests')), reason: 'interests left the scoring 2026-12-22');
        expect(kinds, isNotEmpty);
      }
    });
  });

  group('availability + tables', () {
    test('slots come from event_config with busy flags for me and them', () async {
      final res = await server.handle('GET', '/meetings/availability?with=p1', null);
      final slots = (res.body['slots']! as List).cast<Map<String, Object?>>();
      expect(slots.length, 6);
      expect((res.body['window']! as Map)['from'], '08:00');
      final at = {for (final s in slots) EventDate.minutesOfDay(DateTime.parse(s['startsAt']! as String)): s};
      expect(at[14 * 60]!['busyForThem'], isTrue); // p1 busy 14:00
      // mc6 15:15–16:15 is booked for me, so 15:00 overlaps.
      expect(at[15 * 60]!['busyForMe'], isTrue);
      expect(at[10 * 60 + 45]!['busyForMe'], isFalse);
    });

    test('lounge B is full at 12:30; others follow the prototype formula', () async {
      final res = await server.handle('GET', '/meeting-locations/availability?startsAt=${Uri.encodeQueryComponent(iso('12:30'))}&durationMin=30', null);
      final free = {for (final l in (res.body['locations']! as List).cast<Map<String, Object?>>()) l['id']: l['freeTables']};
      expect(free['loc-2'], 0);
      expect(free['loc-1'], 12 - 3 - ((750 ~/ 5 + 12) % 6));
      expect((await server.handle('GET', '/meeting-locations', null)).body['locations'], hasLength(3));
    });
  });

  group('meetings', () {
    test('request → 201 requested; second request to the same person → 409 pair_has_open_meeting', () async {
      final ok = await server.handle('POST', '/meetings', {'recipientId': 'p1', 'startsAt': iso('11:15'), 'locationId': 'loc-1', 'note': 'hi'});
      expect(ok.status, 201);
      expect(ok.body['status'], 'requested');
      expect(ok.body['role'], 'requester');
      expect((ok.body['otherParty']! as Map)['id'], 'p1');
      final dup = await server.handle('POST', '/meetings', {'recipientId': 'p1', 'startsAt': iso('14:00'), 'locationId': 'loc-1'});
      expect(dup.status, 409);
      expect(err(dup)['code'], 'pair_has_open_meeting');
      expect((err(dup)['details']! as Map)['meetingId'], ok.body['id']);
    });

    test('full location → 409 table_unavailable; outside the window → 400', () async {
      final full = await server.handle('POST', '/meetings', {'recipientId': 'p1', 'startsAt': iso('12:30'), 'locationId': 'loc-2'});
      expect(err(full)['code'], 'table_unavailable');
      final late = await server.handle('POST', '/meetings', {'recipientId': 'p1', 'startsAt': iso('19:00'), 'locationId': 'loc-1'});
      expect(late.status, 400);
      expect(err(late)['code'], 'validation_failed');
      expect((await server.handle('POST', '/meetings', {'recipientId': 'nobody', 'startsAt': iso('11:15'), 'locationId': 'loc-1'})).status, 404);
    });

    test('accept / decline only by the recipient and only once; cancel by either', () async {
      final acc = await server.handle('POST', '/meetings/mt-p2/accept', null);
      expect(acc.status, 200);
      expect(acc.body['status'], 'accepted');
      final again = await server.handle('POST', '/meetings/mt-p2/accept', null);
      expect(again.status, 409);
      final mine = await server.handle('POST', '/meetings', {'recipientId': 'p1', 'startsAt': iso('11:15'), 'locationId': 'loc-1'});
      final forbidden = await server.handle('POST', '/meetings/${mine.body['id']}/accept', null);
      expect(forbidden.status, 403);
      expect((await server.handle('POST', '/meetings/${mine.body['id']}/cancel', null)).body['status'], 'cancelled');
      expect((await server.handle('POST', '/meetings/unknown/cancel', null)).status, 404);
    });

    test('propose flips the roles and keeps the history', () async {
      final res = await server.handle('POST', '/meetings/mt-p2/propose', {'startsAt': iso('14:00'), 'locationId': 'loc-1'});
      expect(res.status, 200);
      expect(res.body['role'], 'requester');
      expect(res.body['status'], 'requested');
      expect((res.body['proposalHistory']! as List).length, 1);
      expect(EventDate.minutesOfDay(DateTime.parse(res.body['startsAt']! as String)), 14 * 60);
    });

    test('scripted accept arrives as an inbox row and a push', () async {
      final push = server.pushes.first;
      final res = await server.handle('POST', '/meetings', {'recipientId': 'p1', 'startsAt': iso('11:15'), 'locationId': 'loc-1'});
      final p = await push.timeout(const Duration(seconds: 7));
      expect(p.item.kind, InboxKind.accepted);
      expect(p.item.deepLink, 'ms27://meet/person/p1');
      expect(server.meetings.firstWhere((m) => m.id == res.body['id']).status, MeetingStatus.accepted);
      expect(server.inbox.first.title, 'Mette Holm accepted');
    });
  });

  group('chat', () {
    test('messages need an accepted meeting (403 chat_not_allowed), then auto-reply + read', () async {
      final blocked = await server.handle('POST', '/meetings/mt-p2/messages', {'body': 'hi'});
      expect(blocked.status, 403);
      expect(err(blocked)['code'], 'chat_not_allowed');
      await server.handle('POST', '/meetings/mt-p2/accept', null);
      final push = server.pushes.first;
      final sent = await server.handle('POST', '/meetings/mt-p2/messages', {'body': 'Running 5 min late', 'kind': 'quick'});
      expect(sent.status, 201);
      expect(sent.body['kind'], 'quick');
      final p = await push.timeout(const Duration(seconds: 5));
      expect(p.item.kind, InboxKind.chat);
      expect(p.item.body, 'No problem, see you soon.');
      final list = await server.handle('GET', '/meetings/mt-p2/messages', null);
      expect((list.body['messages']! as List).length, 2);
      final read = await server.handle('POST', '/meetings/mt-p2/messages/read', {'upToId': 'x'});
      expect(read.body['marked'], 1);
      expect((await server.handle('GET', '/meetings', null)).body['meetings'], hasLength(1));
    });
  });

  group('contacts', () {
    test('scan by code or link → 201, again → 200, unknown → 404, own → 409; vcf + delete', () async {
      final code = server.contactCodeOf(server.people[0]);
      final first = await server.handle('POST', '/contacts/scan', {'contactCode': 'ms27://c/$code'});
      expect(first.status, 201);
      expect((first.body['person']! as Map)['displayName'], 'Mette Holm');
      expect((first.body['person']! as Map)['email'], 'mette@carat.example');
      expect((await server.handle('POST', '/contacts/scan', {'contactCode': code})).status, 200);
      expect((await server.handle('POST', '/contacts/scan', {'contactCode': 'NOPE22'})).status, 404);
      expect((await server.handle('POST', '/contacts/scan', {'contactCode': MockServer.mockContactCode})).status, 409);
      final vcf = (await server.handle('GET', '/contacts.vcf', null)).body['vcf']! as String;
      expect(vcf, contains('FN:Mette Holm'));
      expect(vcf, contains('ORG:Carat'));
      expect((await server.handle('GET', '/contacts', null)).body['contacts'], hasLength(1));
      expect((await server.handle('DELETE', '/contacts/p1', null)).status, 200);
      expect((await server.handle('GET', '/contacts', null)).body['contacts'], isEmpty);
      final saved = await server.handle('PUT', '/contacts/p4', {'note': 'met at lunch'});
      expect(saved.body['source'], 'profile');
      expect(saved.body['note'], 'met at lunch');
    });
  });

  group('inbox', () {
    test('three seeded rows, one unread; read by ids and all; push opened ok', () async {
      final res = await server.handle('GET', '/inbox', null);
      expect((res.body['items']! as List).length, 3);
      expect(res.body['unreadCount'], 1);
      final item = ((res.body['items']! as List).first! as Map).cast<String, Object?>();
      expect(item['kind'], 'org');
      expect(InboxItem.fromApiJson(((res.body['items']! as List).last! as Map).cast<String, Object?>()).personId, 'p2');
      expect((await server.handle('POST', '/inbox/read', {'ids': ['n3']})).body['marked'], 1);
      expect((await server.handle('GET', '/inbox', null)).body['unreadCount'], 0);
      expect((await server.handle('POST', '/pushes/push-x/opened', null)).status, 200);
    });
  });
}
