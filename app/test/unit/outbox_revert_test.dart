import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/mock/mock_apis.dart';
import 'package:ms27_app/core/mock/mock_server.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/outbox/outbox_worker.dart';
import 'package:ms27_app/features/agenda/data/cached_agenda_repository.dart';

import 'mock_server_test.dart' show testServer;

/// Optimistic agenda writes replayed through the outbox against the mock
/// server: confirm on 2xx, revert + failure on a terminal 4xx.
void main() {
  late AppDatabase db;
  late MockServer server;
  late OutboxWorker worker;
  late CachedAgendaRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    server = testServer();
    await server.ensureLoaded();
    worker = OutboxWorker(db, MockOutboxTransport(server), baseDelay: const Duration(milliseconds: 5));
    repo = CachedAgendaRepository(db, MockAgendaApi(server), worker);
  });

  tearDown(() async {
    repo.dispose();
    worker.dispose();
    await db.close();
  });

  Future<AgendaItem?> item(String id) => db.agendaDao.get(id);

  test('book with seats left: pending row → confirmed booked after the drain', () async {
    final drained = worker.drained.first;
    await repo.book('mc2');
    expect((await item('mc2'))!.pending, isTrue);
    await drained;
    final row = await item('mc2');
    expect(row!.pending, isFalse);
    expect(row.kind, AgendaKind.booked);
    expect(server.agenda['mc2'], AgendaKind.booked);
    expect(await db.outboxDao.watchPendingCount().first, 0);
  });

  test('409 session_full reverts the optimistic seat and reports the failure', () async {
    server.docs['event_config']!['waitlistEnabled'] = false;
    final failure = repo.failures.first;
    await repo.book('mc3');
    expect(await item('mc3'), isNotNull);
    final f = await failure.timeout(const Duration(seconds: 5));
    expect(f.sessionId, 'mc3');
    expect(f.action, 'book');
    expect(f.error.isConflict, isTrue);
    expect(f.error.code, 'session_full');
    expect(await item('mc3'), isNull);
    expect(server.agenda.containsKey('mc3'), isFalse);
  });

  test('booking a full session with the waitlist open turns the row into waitlisted', () async {
    final failure = repo.failures.first;
    await repo.book('mc3');
    final f = await failure.timeout(const Duration(seconds: 5));
    expect(f.error.code, 'waitlisted');
    final row = await item('mc3');
    expect(row!.kind, AgendaKind.waitlisted);
    expect(row.waitlistPosition, 5);
    expect(row.pending, isFalse);
  });

  test('joinWaitlist → 202 with a position; leaveWaitlist → DELETE /book 204', () async {
    var drained = worker.drained.first;
    await repo.joinWaitlist('mc3');
    await drained;
    expect((await item('mc3'))!.kind, AgendaKind.waitlisted);
    expect(server.agenda['mc3'], AgendaKind.waitlisted);
    drained = worker.drained.first;
    await repo.leaveWaitlist('mc3');
    await drained;
    expect(await item('mc3'), isNull);
    expect(server.agenda.containsKey('mc3'), isFalse);
  });

  test('refresh keeps pending local rows over the server agenda', () async {
    await db.agendaDao.upsert(const AgendaItem(sessionId: 'b1', kind: AgendaKind.added, pending: true));
    await repo.refresh();
    final all = await repo.watchItems().first;
    expect(all.map((i) => i.sessionId), containsAll(['m1', 'mc6', 'b1']));
    expect(all.firstWhere((i) => i.sessionId == 'mc6').kind, AgendaKind.booked);
    expect(all.firstWhere((i) => i.sessionId == 'b1').pending, isTrue);
  });

  test('add → PUT /me/agenda confirms; remove → DELETE and the server forgets it', () async {
    var drained = worker.drained.first;
    await repo.add('b2');
    await drained;
    expect(server.agenda['b2'], AgendaKind.added);
    expect((await item('b2'))!.pending, isFalse);
    drained = worker.drained.first;
    await repo.remove('b2');
    await drained;
    expect(server.agenda.containsKey('b2'), isFalse);
  });
}
