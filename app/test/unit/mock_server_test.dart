import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/models/models.dart';

/// Reads `assets/mock/*.json` straight from disk.
class _DiskBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    final bytes = await File(key).readAsBytes();
    return ByteData.view(bytes.buffer);
  }
}

void main() {
  late MockServer server;

  setUp(() {
    server = MockServer(bundle: _DiskBundle(), random: Random(1), minLatency: Duration.zero, maxLatency: const Duration(milliseconds: 1));
  });

  test('loads the prototype fixtures', () async {
    await server.ensureLoaded();
    expect(server.sessions.length, 24);
    expect(server.people.length, 12);
    expect(server.lists.tracks.map((t) => t.id), ['pm', 'dt', 'cb', 'dp']);
    expect(server.lists.clocks.last.minutes, 1440);
    expect(server.promo.first.label, 'Presented by');
    expect(server.kit.en.variants.length, 5);
    expect(server.agenda['mc6'], AgendaKind.booked);
  });

  test('booking a full masterclass returns 409 session_full', () async {
    final res = await server.handle('POST', '/sessions/mc3/book', null);
    expect(res.status, 409);
    expect((res.body['error']! as Map)['code'], 'session_full');
  });

  test('booking with seats left returns 201 and updates the agenda', () async {
    final res = await server.handle('POST', '/sessions/mc2/book', null);
    expect(res.status, 201);
    expect(server.agenda['mc2'], AgendaKind.booked);
    final cancel = await server.handle('DELETE', '/sessions/mc2/book', null);
    expect(cancel.status, 200);
    expect(server.agenda.containsKey('mc2'), isFalse);
  });

  test('bind accepts any valid email and rejects garbage', () async {
    final ok = await server.handle('POST', '/auth/bind', {'email': 'maria@stepnetwork.dk'});
    expect(ok.status, 201);
    expect(ok.body['token'], startsWith('ms27_mock_'));
    expect((ok.body['profile']! as Map)['name'], 'Ulrik Kristensen');
    final bad = await server.handle('POST', '/auth/bind', {'email': 'nope'});
    expect(bad.status, 422);
  });

  test('unknown routes are 404', () async {
    expect((await server.handle('GET', '/nope', null)).status, 404);
  });
}
