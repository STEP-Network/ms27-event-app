import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';

part 'safety_repository.g.dart';

const _blocksKey = 'blocked_people';

/// Reporting and blocking, written through the outbox (2026-12-14).
///
/// Both go through the outbox rather than straight to the API, because the
/// moment somebody needs these is the moment they are standing in a hall with
/// a thousand other people and no signal. A report filed offline is filed; it
/// leaves the phone when the network comes back. The copy on the sheet says
/// so.
///
/// A block takes effect locally at once — the person disappears from the
/// attendee list on this device before the server has heard — because asking
/// somebody to wait for a round trip before they stop seeing a person they
/// just blocked is the wrong way round.
class SafetyRepository {
  SafetyRepository(this._db, this._api, this._outbox);

  final AppDatabase _db;
  final SafetyApi _api;
  final OutboxWorker _outbox;

  static List<BlockedPerson> _decode(String? raw) =>
      raw == null ? const [] : [for (final j in jsonDecode(raw) as List) BlockedPerson.fromJson((j as Map).cast<String, Object?>())];

  Stream<List<BlockedPerson>> watchBlocks() => _db.kvWatch(_blocksKey).map(_decode);

  Future<List<BlockedPerson>> currentBlocks() async => _decode(await _db.kvGet(_blocksKey));

  Future<void> _store(List<BlockedPerson> blocks) => _db.kvSet(_blocksKey, jsonEncode([for (final b in blocks) b.toJson()]));

  /// Pulls `GET /me/blocks`, unless a block or unblock is still queued — the
  /// server's list would then undo what the person just did on screen.
  Future<void> refresh() async {
    if (await _db.outboxDao.pendingCountFor('safety') > 0) return;
    await _store(await _api.fetchBlocks());
  }

  /// Files a report. Nothing comes back that could be shown to the subject,
  /// and nothing is stored locally: a report is not a thing the reporter owns
  /// afterwards, and keeping a copy on the phone would only be one more place
  /// it could be read from.
  Future<void> report({
    required String subjectId,
    required ReportReason reason,
    String? note,
    String? messageId,
    String? questionId,
  }) => _outbox.enqueue(
    method: 'POST',
    path: '/reports',
    body: {'subjectId': subjectId, 'reason': reason.apiName, 'note': ?note, 'messageId': ?messageId, 'questionId': ?questionId},
    tag: 'safety:report',
  );

  /// Blocks [person] here and now, and queues the write. Local first: they
  /// leave the attendee list on this device immediately.
  Future<void> block(Person person) async {
    final now = await currentBlocks();
    if (!now.any((b) => b.accountId == person.id)) {
      await _store([
        BlockedPerson(accountId: person.id, name: person.name, company: person.company, blockedAt: DateTime.now()),
        ...now,
      ]);
    }
    await _db.socialDao.forgetPerson(person.id);
    await _outbox.enqueue(method: 'POST', path: '/me/blocks', body: {'accountId': person.id}, tag: 'safety:block');
  }

  /// Unblocks. The person comes back on the next directory sync rather than
  /// immediately: the app does not keep a copy of somebody it was told to
  /// forget.
  Future<void> unblock(String accountId) async {
    await _store([for (final b in await currentBlocks()) if (b.accountId != accountId) b]);
    await _outbox.enqueue(method: 'DELETE', path: '/me/blocks/$accountId', tag: 'safety:block');
  }
}

@Riverpod(keepAlive: true)
SafetyRepository safetyRepository(Ref ref) =>
    SafetyRepository(ref.watch(appDatabaseProvider), ref.watch(safetyApiProvider), ref.watch(outboxWorkerProvider));

@Riverpod(keepAlive: true)
Stream<List<BlockedPerson>> blockedPeople(Ref ref) => ref.watch(safetyRepositoryProvider).watchBlocks();
