import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/models/models.dart';

/// Reads `assets/mock/*.json` straight from disk.
class DiskBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    final bytes = await File(key).readAsBytes();
    return ByteData.view(bytes.buffer);
  }
}

MockServer testServer() => MockServer(bundle: DiskBundle(), random: Random(1), minLatency: Duration.zero, maxLatency: const Duration(milliseconds: 1));

void main() {
  idempotencyAndOfflineTests();
  late MockServer server;

  setUp(() => server = testServer());

  test('loads the prototype fixtures', () async {
    await server.ensureLoaded();
    expect(server.sessions.length, 24);
    expect(server.people.length, 12);
    expect(server.lists.tracks.map((t) => t.id), ['pm', 'dt', 'cb', 'dp']);
    expect(server.lists.clocks.last.minutes, 1440);
    expect(PartnerSlide.listFromApi(server.partnerSlots).first.label['en'], 'Presented by');
    expect(PartnerCatalog.fromApi(server.partners).tiers.length, 3);
    expect(server.docs['venue_map']!['floors'], hasLength(2));
    expect(server.kit.en.variants.length, 5);
    expect(server.agenda['mc6'], AgendaKind.booked);
    expect(server.docs['feature_flags']!['kit'], isTrue);
  });

  group('auth', () {
    test('start always 202, verify needs 123456, five wrong codes lock', () async {
      expect((await server.handle('POST', '/auth/start', {'email': 'maria@stepnetwork.dk'})).status, 202);
      expect((await server.handle('POST', '/auth/start', {'email': 'nope'})).status, 400);
      for (var i = 0; i < 5; i++) {
        final bad = await server.handle('POST', '/auth/verify', {'email': 'maria@stepnetwork.dk', 'code': '000000'});
        expect(bad.status, 400);
        expect((bad.body['error']! as Map)['code'], 'invalid_code');
      }
      final locked = await server.handle('POST', '/auth/verify', {'email': 'maria@stepnetwork.dk', 'code': '123456'});
      expect(locked.status, 429);
      expect((locked.body['error']! as Map)['code'], 'rate_limited');

      await server.handle('POST', '/auth/start', {'email': 'ok@stepnetwork.dk'});
      final ok = await server.handle('POST', '/auth/verify', {'email': 'ok@stepnetwork.dk', 'code': MockServer.validCode});
      expect(ok.status, 201);
      expect(ok.body['token'], startsWith('ms27_mock_'));
      expect((ok.body['account']! as Map)['displayName'], 'Ulrik Kristensen');
      expect(ok.body['onboardingRequired'], isTrue);
    });

    test('bind-qr: digits bind, bound ticket → 409 with masked hint, garbage → 404', () async {
      final ok = await server.handle('POST', '/auth/bind-qr', {'qr': '12345678'});
      expect(ok.status, 201);
      final bound = await server.handle('POST', '/auth/bind-qr', {'qr': server.alreadyBoundQr});
      expect(bound.status, 409);
      final err = bound.body['error']! as Map;
      expect(err['code'], 'rebind_verification_required');
      expect((err['details']! as Map)['emailHint'], 'b***@example.com');
      final bad = await server.handle('POST', '/auth/bind-qr', {'qr': 'https://example.com/x'});
      expect(bad.status, 404);
      expect((bad.body['error']! as Map)['code'], 'ticket_not_found');
    });

    test('GET /me carries ticket, role, features and onboarding state', () async {
      await server.handle('POST', '/auth/bind-qr', {'qr': '12345678'});
      final me = (await server.handle('GET', '/me', null)).body;
      expect((me['ticket']! as Map)['qrPayload'], MockServer.mockQrPayload);
      expect(me['role'], 'attendee');
      expect((me['features']! as Map)['leads'], isFalse);
      expect(me['onboardingCompleted'], isFalse);
      await server.handle('POST', '/me/onboarding/complete', null);
      expect((await server.handle('GET', '/me', null)).body['onboardingCompleted'], isTrue);
    });
  });

  group('booking', () {
    test('full masterclass with waitlist → 202 waitlisted', () async {
      final res = await server.handle('POST', '/sessions/mc3/book', null);
      expect(res.status, 202);
      expect(res.body['kind'], 'waitlisted');
      expect(server.agenda['mc3'], AgendaKind.waitlisted);
      expect((await server.handle('DELETE', '/sessions/mc3/book', null)).status, 204);
    });

    test('full masterclass without waitlist → 409 session_full', () async {
      await server.ensureLoaded();
      server.docs['event_config']!['waitlistEnabled'] = false;
      final res = await server.handle('POST', '/sessions/mc3/book', null);
      expect(res.status, 409);
      expect((res.body['error']! as Map)['code'], 'session_full');
      expect(server.agenda.containsKey('mc3'), isFalse);
    });

    test('seats left → 201 booked; availability and agenda reflect it; cancel → 200', () async {
      final res = await server.handle('POST', '/sessions/mc2/book', null);
      expect(res.status, 201);
      expect(res.body['kind'], 'booked');
      final a = (await server.handle('GET', '/sessions/mc2/availability', null)).body;
      expect(a['myStatus'], 'booked');
      expect(a['booked'], 38);
      final agenda = (await server.handle('GET', '/me/agenda', null)).body;
      expect((agenda['bookings']! as List).map((b) => (b! as Map)['sessionId']), contains('mc2'));
      expect((await server.handle('DELETE', '/sessions/mc2/book', null)).status, 200);
      expect(server.agenda.containsKey('mc2'), isFalse);
    });

    test('main stage sessions are not bookable (422)', () async {
      expect((await server.handle('POST', '/sessions/m1/book', null)).status, 422);
    });
  });

  test('content manifest and docs', () async {
    final m = (await server.handle('GET', '/content/manifest', null)).body;
    expect((m['versions']! as Map)['program'], 1);
    final flags = (await server.handle('GET', '/content/feature_flags', null)).body;
    expect((flags['data']! as Map)['ratings'], isTrue);
    expect((await server.handle('GET', '/content/nope', null)).status, 404);
  });

  test('unknown routes are 404', () async {
    expect((await server.handle('GET', '/nope', null)).status, 404);
  });
}

/// `Idempotency-Key` replay and the offline switch (plan C4 / spec §10).
void idempotencyAndOfflineTests() {
  test('a replayed write with the same Idempotency-Key acts once', () async {
    final server = testServer();
    await server.ensureLoaded();
    server.session = const AuthSession(accountId: MockServer.mockAccountId, email: 'x@y.dk');
    final before = server.bookedByOthers['mc2'];
    final first = await server.handle('POST', '/sessions/mc2/book', null, idempotencyKey: 'row-1');
    final again = await server.handle('POST', '/sessions/mc2/book', null, idempotencyKey: 'row-1');
    expect(first.status, again.status);
    expect(again.body, first.body);
    expect(server.agenda['mc2'], AgendaKind.booked);
    expect(server.bookedByOthers['mc2'], before);
    expect(server.writeLog.where((w) => w == 'POST /sessions/mc2/book').length, 1);
    // A different key is a new request and hits the route again (idempotent 2xx or a 409).
    final other = await server.handle('POST', '/sessions/mc2/book', null, idempotencyKey: 'row-2');
    expect(other.status, isNot(500));
    expect(server.writeLog.where((w) => w == 'POST /sessions/mc2/book').length, 2);
  });

  test('offline: every call fails as a transport error, nothing is recorded', () async {
    final server = testServer();
    await server.ensureLoaded();
    server.offline = true;
    await expectLater(server.handle('GET', '/content/manifest', null), throwsA(isA<ApiException>().having((e) => e.isTransport, 'isTransport', isTrue)));
    await expectLater(server.handle('POST', '/sessions/mc2/book', null, idempotencyKey: 'k'), throwsA(isA<ApiException>()));
    expect(server.writeLog, isEmpty);
    server.offline = false;
    expect((await server.handle('GET', '/content/manifest', null)).status, 200);
  });
}
