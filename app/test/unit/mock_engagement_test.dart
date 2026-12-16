import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/mock/mock_engagement_apis.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

import 'mock_server_test.dart' show testServer;

/// Phase-4 mock routes follow `docs/attendee-app.md` ("Engagement endpoints",
/// "Leads and consent", "Check-in") against the injected dev clock.
void main() {
  late MockServer server;
  String? code(MockResponse r) => (r.body['error'] as Map?)?['code'] as String?;

  setUpAll(tzdata.initializeTimeZones);
  setUp(() async {
    server = testServer()..clockNow = () => EventDate.at(mins('09:28'));
    await server.handle('POST', '/auth/bind-qr', {'qr': '12345678'});
  });

  group('ratings', () {
    test('needs agenda + ended + window; upsert keeps createdAt', () async {
      final notMine = await server.handle('PUT', '/sessions/m2/rating', {'stars': 4});
      expect(notMine.status, 403);
      expect(code(notMine), 'not_in_agenda');
      final notEnded = await server.handle('PUT', '/sessions/m3/rating', {'stars': 4});
      expect(notEnded.status, 409);
      expect(code(notEnded), 'rating_window_closed');
      expect((await server.handle('PUT', '/sessions/m1/rating', {'stars': 9})).status, 400);
      final ok = await server.handle('PUT', '/sessions/m1/rating', {'stars': 4, 'tags': ['Inspiring'], 'comment': 'Great', 'anonymous': false});
      expect(ok.status, 200);
      expect(ok.body['anonymous'], isFalse);
      final again = await server.handle('PUT', '/sessions/m1/rating', {'stars': 5});
      expect(again.body['createdAt'], ok.body['createdAt']);
      final list = await server.handle('GET', '/me/ratings', null);
      expect((list.body['ratings']! as List).single['stars'], 5);
      server.clockNow = () => EventDate.at(mins('24:00') + 10 * 24 * 60);
      final closed = await server.handle('PUT', '/sessions/m1/rating', {'stars': 3});
      expect(code(closed), 'rating_window_closed');
    });
  });

  group('live', () {
    test('questions + poll, votes, no self-vote, rate limit, length', () async {
      server.clockNow = () => EventDate.at(mins('09:50'));
      final live = await server.handle('GET', '/sessions/m3/live', null);
      expect(live.body['isLive'], isTrue);
      final qs = live.body['questions']! as List;
      expect(qs.length, 3);
      expect((qs.first as Map)['voteCount'], 14, reason: 'sorted by votes');
      final poll = (live.body['polls']! as List).single as Map;
      expect(poll['status'], 'open');
      expect(poll['results'], isNull, reason: 'tallies hidden until I vote');

      final tooLong = await server.handle('POST', '/sessions/m3/questions', {'body': 'x' * 201});
      expect(code(tooLong), 'question_too_long');
      final posted = await server.handle('POST', '/sessions/m3/questions', {'body': 'Any Nordic numbers?'});
      expect(posted.status, 201);
      final qid = (posted.body['question']! as Map)['id'] as String;
      final limited = await server.handle('POST', '/sessions/m3/questions', {'body': 'Again?'});
      expect(limited.status, 429);
      expect(code(limited), 'rate_limited');
      final self = await server.handle('POST', '/questions/$qid/vote', null);
      expect(self.status, 403);
      final up = await server.handle('POST', '/questions/m3q3/vote', null);
      expect(up.body, containsPair('voteCount', 6));
      expect(up.body['voted'], isTrue);
      final down = await server.handle('DELETE', '/questions/m3q3/vote', null);
      expect(down.body['voteCount'], 5);

      final badOption = await server.handle('POST', '/polls/${poll['id']}/vote', {'optionId': 'nope'});
      expect(badOption.status, 400);
      final voted = await server.handle('POST', '/polls/${poll['id']}/vote', {'optionId': 'o1'});
      expect(voted.status, 200);
      final view = (voted.body['poll']! as Map);
      expect(view['myVote'], 'o1');
      expect(view['results'], isNotNull);
      final twice = await server.handle('POST', '/polls/${poll['id']}/vote', {'optionId': 'o2'});
      expect(code(twice), 'already_voted');

      server.clockNow = () => EventDate.at(mins('13:50'));
      final closedPoll = await server.handle('POST', '/polls/${poll['id']}/vote', {'optionId': 'o1'});
      expect(code(closedPoll), 'conflict');
      final closedQa = await server.handle('POST', '/sessions/m1/questions', {'body': 'Late?'});
      expect(closedQa.status, 403);
    });

    test('mock ETag answers 304 until something changes', () async {
      server.clockNow = () => EventDate.at(mins('09:50'));
      final api = MockQaApi(server);
      final first = await api.fetchLive('m3');
      expect(first.modified, isTrue);
      expect((await api.fetchLive('m3', etag: first.live!.etag)).modified, isFalse);
      await api.vote('m3q3', up: true);
      expect((await api.fetchLive('m3', etag: first.live!.etag)).modified, isTrue);
    });
  });

  test('nps get/put with validation', () async {
    expect((await server.handle('GET', '/me/nps', null)).body['nps'], isNull);
    expect((await server.handle('PUT', '/me/nps', {'score': 11})).status, 400);
    final ok = await server.handle('PUT', '/me/nps', {'score': 9, 'comment': 'More retail'});
    expect((ok.body['nps']! as Map)['score'], 9);
  });

  group('leads + check-in by role', () {
    test('attendees are refused; staff scan asks, she answers, repeat 200, patch, csv, shared-with', () async {
      expect((await server.handle('POST', '/leads/scan', {'qrPayload': MockServer.mockQrPayload})).status, 403);
      await server.handle('POST', '/auth/staff/verify', {'email': 'stand@adform.com', 'code': MockServer.validCode});
      final me = (await server.handle('GET', '/me', null)).body;
      expect(me['role'], 'exhibitor_staff');
      expect((me['features']! as Map)['leads'], isTrue);
      expect((me['company']! as Map)['name'], 'Adform');

      expect(code(await server.handle('POST', '/leads/scan', {'qrPayload': 'hello'})), 'ticket_not_found');
      // A scan asks and shares nothing (2026-12-16). It used to answer with
      // the attendee's email in the same response, off a consent she gave at
      // a checkout weeks earlier.
      final scanned = await server.handle('POST', '/leads/scan', {'qrPayload': server.sampleQrFor(server.people[1])});
      expect(scanned.status, 201);
      expect(scanned.body['decision'], 'pending');
      expect(scanned.body['consentGranted'], isFalse);
      expect(scanned.body['sharedFields'], isNull);
      final other = await server.handle('POST', '/leads/scan', {'qrPayload': server.sampleQrFor(server.people[2])});
      expect(other.body['decision'], 'pending');
      expect(other.body['sharedFields'], isNull);
      final repeat = await server.handle('POST', '/leads/scan', {'qrPayload': server.sampleQrFor(server.people[1]), 'rating': 'hot'});
      expect(repeat.status, 200);
      expect(repeat.body['rating'], 'hot');
      expect(repeat.body['scannedAt'], scanned.body['scannedAt']);
      final patched = await server.handle('PATCH', '/leads/${scanned.body['id']}', {'note': 'Call Monday', 'rating': null});
      expect(patched.body['note'], 'Call Monday');
      expect(patched.body['rating'], isNull);
      expect((await server.handle('PATCH', '/leads/nope', {'note': 'x'})).status, 404);
      expect(((await server.handle('GET', '/leads', null)).body['leads']! as List).length, 2);
      final csv = (await server.handle('GET', '/leads.csv', null)).body['csv']! as String;
      expect(csv, startsWith('﻿"scannedAt";"consent"'));
      expect(csv, contains('\r\n'));

      // My own badge: the scan asks me, the request shows up on my side, and
      // only my yes puts the stand in "Shared with".
      final mine = await server.handle('POST', '/leads/scan', {'qrPayload': MockServer.mockQrPayload});
      expect(mine.body['consentGranted'], isFalse);
      expect((await server.handle('GET', '/me/shared-with', null)).body['companies'], isEmpty);

      final waiting = (await server.handle('GET', '/me/leads', null)).body['leads']! as List;
      expect(waiting.length, 1);
      expect((waiting.single as Map)['companyName'], 'Adform');
      expect(((waiting.single as Map)['willShare']! as Map)['email'], isNotEmpty);

      // Somebody else's lead id is a 404, not a 403: which ids exist is not
      // the caller's business.
      expect((await server.handle('POST', '/me/leads/${scanned.body['id']}/decision', {'approve': true})).status, 404);

      final decided = await server.handle('POST', '/me/leads/${mine.body['id']}/decision', {'approve': true});
      expect(decided.body['decision'], 'approved');
      expect((await server.handle('GET', '/me/leads', null)).body['leads'], isEmpty);
      final shared = (await server.handle('GET', '/me/shared-with', null)).body['companies']! as List;
      expect((shared.single as Map)['name'], 'Adform');
      // Repeating the same answer is fine; flipping it is not.
      expect((await server.handle('POST', '/me/leads/${mine.body['id']}/decision', {'approve': true})).status, 200);
      expect(code(await server.handle('POST', '/me/leads/${mine.body['id']}/decision', {'approve': false})), 'already_decided');

      expect((await server.handle('POST', '/checkin/scan', {'qrPayload': MockServer.mockQrPayload})).status, 403);
    });

    test('organiser door scan: first scan, repeat flagged, manual ticket no, stats', () async {
      await server.handle('POST', '/auth/staff/verify', {'email': 'organiser@stepnetwork.dk', 'code': MockServer.validCode});
      final me = (await server.handle('GET', '/me', null)).body;
      expect(me['role'], 'organiser');
      expect((me['features']! as Map)['checkin'], isTrue);
      expect(me['ticket'], isNull);
      final first = await server.handle('POST', '/checkin/scan', {'qrPayload': server.sampleQrFor(server.people[2])});
      expect(first.status, 200);
      expect(first.body['alreadyCheckedIn'], isFalse);
      expect((first.body['ticket']! as Map)['firstName'], server.people[2].firstName);
      final again = await server.handle('POST', '/checkin/scan', {'qrPayload': server.sampleQrFor(server.people[2])});
      expect(again.body['alreadyCheckedIn'], isTrue);
      expect(again.body['checkedInAt'], first.body['checkedInAt']);
      final manual = await server.handle('POST', '/checkin/scan', {'ticketNo': 'MS27-01003'});
      expect(manual.status, 200);
      expect(code(await server.handle('POST', '/checkin/scan', {'ticketNo': 'zzz'})), 'ticket_not_found');
      final stats = (await server.handle('GET', '/checkin/stats', null)).body;
      expect(stats['checkedIn'], 414);
      expect((await server.handle('POST', '/leads/scan', {'qrPayload': MockServer.mockQrPayload})).status, 403);
    });
  });
}
