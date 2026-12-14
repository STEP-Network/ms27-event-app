import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/engagement_apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/outbox/outbox_worker.dart';
import 'package:ms27_app/features/safety/data/safety_repository.dart';

class _Api extends Mock implements SafetyApi {}

class _Outbox extends Mock implements OutboxWorker {}

const _them = Person(id: 'p1', name: 'Mette Holm', role: 'Head of Media, DR', group: 'media', colorHex: '#1E5AC8', company: 'DR');

/// Both writes go through the outbox, because the moment somebody needs them
/// is the moment they are standing in a hall with a thousand people and no
/// signal. A report filed offline is filed.
void main() {
  late AppDatabase db;
  late _Api api;
  late _Outbox outbox;
  late SafetyRepository repo;

  setUpAll(() => registerFallbackValue(ReportReason.other));

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    api = _Api();
    outbox = _Outbox();
    when(() => outbox.enqueue(method: any(named: 'method'), path: any(named: 'path'), body: any(named: 'body'), tag: any(named: 'tag')))
        .thenAnswer((_) async => 'row-1');
    repo = SafetyRepository(db, api, outbox);
  });

  tearDown(() => db.close());

  test('a report is queued, not sent, and nothing about it is kept on the phone', () async {
    await repo.report(subjectId: 'p1', reason: ReportReason.harassment, note: 'kept messaging after I said no', messageId: 'm7');

    final body = verify(() => outbox.enqueue(method: 'POST', path: '/reports', body: captureAny(named: 'body'), tag: 'safety:report')).captured.single;
    expect(body, {'subjectId': 'p1', 'reason': 'harassment', 'note': 'kept messaging after I said no', 'messageId': 'm7'});
    // A report is not a thing the reporter owns afterwards; keeping a copy
    // would only be one more place it could be read from.
    expect(await repo.currentBlocks(), isEmpty);
    verifyNever(() => api.report(subjectId: any(named: 'subjectId'), reason: any(named: 'reason')));
  });

  test('a block takes effect here before the server hears about it', () async {
    await db.socialDao.upsertPeople(const [_them]);

    await repo.block(_them);

    expect((await repo.currentBlocks()).map((b) => b.accountId), ['p1']);
    // Gone from this device's directory at once: asking somebody to wait for
    // a round trip before they stop seeing a person they just blocked is the
    // wrong way round.
    expect(await db.socialDao.getPerson('p1'), isNull);
    verify(() => outbox.enqueue(method: 'POST', path: '/me/blocks', body: {'accountId': 'p1'}, tag: 'safety:block')).called(1);
  });

  test('blocking twice leaves one entry', () async {
    await repo.block(_them);
    await repo.block(_them);
    expect(await repo.currentBlocks(), hasLength(1));
  });

  test('unblocking removes the entry and queues the delete', () async {
    await repo.block(_them);
    clearInteractions(outbox);

    await repo.unblock('p1');

    expect(await repo.currentBlocks(), isEmpty);
    verify(() => outbox.enqueue(method: 'DELETE', path: '/me/blocks/p1', body: any(named: 'body'), tag: 'safety:block')).called(1);
  });

  test('a refresh does not overwrite a block that has not left the outbox yet', () async {
    when(() => api.fetchBlocks()).thenAnswer((_) async => const <BlockedPerson>[]);
    await repo.block(_them);
    // The real worker has not drained; the server still knows nothing.
    await db.outboxDao.enqueue(
      OutboxCompanion.insert(
        id: 'row-1',
        createdAt: DateTime.now(),
        method: 'POST',
        path: '/me/blocks',
        tag: const Value('safety:block'),
        nextAttemptAt: DateTime.now(),
      ),
    );

    await repo.refresh();

    expect((await repo.currentBlocks()).map((b) => b.accountId), ['p1'], reason: 'the server list would undo what she just did');
    verifyNever(() => api.fetchBlocks());
  });

  test('with nothing pending, the server list wins', () async {
    when(() => api.fetchBlocks()).thenAnswer(
      (_) async => [BlockedPerson(accountId: 'p9', name: 'Someone Else', blockedAt: DateTime(2027))],
    );

    await repo.refresh();

    expect((await repo.currentBlocks()).map((b) => b.accountId), ['p9']);
  });
}
