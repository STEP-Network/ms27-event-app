import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../domain/agenda_repository.dart';

part 'cached_agenda_repository.g.dart';

/// Drift-backed agenda + masterclass writes replayed through the outbox. Outbox
/// rows are tagged `agenda:<action>:<sessionId>` so completions can confirm or
/// revert. Booking follows the API's state machine: `POST /sessions/:id/book`
/// answers 201 booked or 202 waitlisted (the waitlist has no endpoint of its
/// own), `DELETE` frees the seat or leaves the waitlist.
class CachedAgendaRepository implements AgendaRepository, MasterclassRepository {
  CachedAgendaRepository(this._db, this._api, this._outbox) {
    _outbox.onComplete(_tagPrefix, _onComplete);
  }

  static const _tagPrefix = 'agenda';

  final AppDatabase _db;
  final AgendaApi _api;
  final OutboxWorker _outbox;
  final _failures = StreamController<AgendaFailure>.broadcast();

  @override
  Stream<List<AgendaItem>> watchItems() => _db.agendaDao.watchAll();

  @override
  Stream<AgendaFailure> get failures => _failures.stream;

  @override
  Future<void> add(String sessionId) async {
    await _db.agendaDao.upsert(AgendaItem(sessionId: sessionId, kind: AgendaKind.added, pending: true));
    await _outbox.enqueue(method: 'PUT', path: '/me/agenda/$sessionId', tag: _tag('add', sessionId));
  }

  @override
  Future<void> remove(String sessionId) async {
    final existing = await _db.agendaDao.get(sessionId);
    await _db.agendaDao.remove(sessionId);
    final path = switch (existing?.kind) {
      AgendaKind.booked || AgendaKind.waitlisted => '/sessions/$sessionId/book',
      _ => '/me/agenda/$sessionId',
    };
    await _outbox.enqueue(method: 'DELETE', path: path, tag: _tag('remove', sessionId));
  }

  @override
  Future<void> book(String sessionId) async {
    await _db.agendaDao.upsert(AgendaItem(sessionId: sessionId, kind: AgendaKind.booked, pending: true));
    await _outbox.enqueue(method: 'POST', path: '/sessions/$sessionId/book', tag: _tag('book', sessionId), priority: 1);
  }

  @override
  Future<void> cancelBooking(String sessionId) => remove(sessionId);

  @override
  Future<void> joinWaitlist(String sessionId) async {
    await _db.agendaDao.upsert(AgendaItem(sessionId: sessionId, kind: AgendaKind.waitlisted, pending: true));
    await _outbox.enqueue(method: 'POST', path: '/sessions/$sessionId/book', tag: _tag('waitlist', sessionId));
  }

  @override
  Future<void> leaveWaitlist(String sessionId) => remove(sessionId);

  /// Pulls the server agenda but keeps rows that are still pending locally.
  @override
  Future<void> refresh() async {
    final server = await _api.fetchAgenda();
    final local = await _db.agendaDao.watchAll().first;
    final pending = {for (final i in local) if (i.pending) i.sessionId: i};
    await _db.agendaDao.replaceAll([
      for (final s in server)
        if (!pending.containsKey(s.sessionId)) s,
      ...pending.values,
    ]);
  }

  Future<void> _onComplete(OutboxRow row, OutboxResult result) async {
    final parts = row.tag!.split(':');
    if (parts.length < 3) return;
    final action = parts[1];
    final sessionId = parts[2];
    if (result.isOk) {
      final item = await _db.agendaDao.get(sessionId);
      if (item == null) return;
      if ((action == 'book' || action == 'waitlist') && result.body != null) {
        final outcome = BookOutcome.fromJson(result.body!);
        await _db.agendaDao.upsert(
          item.copyWith(
            pending: false,
            kind: outcome.waitlisted ? AgendaKind.waitlisted : AgendaKind.booked,
            waitlistPosition: outcome.position,
          ),
        );
        // Asked for a seat, got the waitlist: the UI reports it like a rejection.
        if (action == 'book' && outcome.waitlisted) {
          _failures.add(AgendaFailure(sessionId: sessionId, action: action, error: const ApiExceptionWaitlisted()));
        }
        return;
      }
      await _db.agendaDao.setPending(sessionId, pending: false);
      return;
    }
    // Terminal failure: revert the optimistic change and tell the UI.
    if (action != 'remove') await _db.agendaDao.remove(sessionId);
    _failures.add(AgendaFailure(sessionId: sessionId, action: action, error: result.error!));
  }

  static String _tag(String action, String sessionId) => '$_tagPrefix:$action:$sessionId';

  void dispose() => _failures.close();
}

@Riverpod(keepAlive: true)
CachedAgendaRepository cachedAgendaRepository(Ref ref) {
  final repo = CachedAgendaRepository(ref.watch(appDatabaseProvider), ref.watch(agendaApiProvider), ref.watch(outboxWorkerProvider));
  ref.onDispose(repo.dispose);
  return repo;
}

@Riverpod(keepAlive: true)
AgendaRepository agendaRepository(Ref ref) => ref.watch(cachedAgendaRepositoryProvider);

@Riverpod(keepAlive: true)
MasterclassRepository masterclassRepository(Ref ref) => ref.watch(cachedAgendaRepositoryProvider);

@Riverpod(keepAlive: true)
Stream<List<AgendaItem>> agendaItems(Ref ref) => ref.watch(agendaRepositoryProvider).watchItems();

/// Session ids that count as "mine" (added or booked, not waitlisted).
@riverpod
Set<String> mineSessionIds(Ref ref) => {
  for (final i in ref.watch(agendaItemsProvider).value ?? const <AgendaItem>[])
    if (i.isMine) i.sessionId,
};

@riverpod
Map<String, AgendaItem> agendaBySession(Ref ref) => {
  for (final i in ref.watch(agendaItemsProvider).value ?? const <AgendaItem>[]) i.sessionId: i,
};

@Riverpod(keepAlive: true)
Stream<AgendaFailure> agendaFailures(Ref ref) => ref.watch(agendaRepositoryProvider).failures;
