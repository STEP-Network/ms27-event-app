import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../domain/inbox_repository.dart';

part 'cached_inbox_repository.g.dart';

class CachedInboxRepository implements InboxRepository {
  CachedInboxRepository(this._db, this._api, this._outbox);

  final AppDatabase _db;
  final InboxApi _api;
  final OutboxWorker _outbox;

  @override
  Stream<List<InboxItem>> watchItems() => _db.inboxDao.watchAll();

  @override
  Stream<int> watchUnreadCount() => _db.inboxDao.watchUnreadCount();

  @override
  Future<void> markRead(String id) async {
    await _db.inboxDao.markRead(id);
    await _outbox.enqueue(method: 'POST', path: '/inbox/read', body: {'ids': [id]}, tag: 'inbox:read');
  }

  @override
  Future<void> markAllRead() async {
    await _db.inboxDao.markAllRead();
    await _outbox.enqueue(method: 'POST', path: '/inbox/read', body: const {'all': true}, tag: 'inbox:read');
  }

  @override
  Future<void> addLocal(InboxItem item) => _db.inboxDao.insert(item);

  @override
  Future<void> pushOpened(String pushId) => _outbox.enqueue(method: 'POST', path: '/pushes/$pushId/opened', tag: 'inbox:opened');

  @override
  Future<void> refresh() async {
    final page = await _api.fetchInbox();
    final local = {for (final i in await _db.inboxDao.watchAll().first) i.id: i};
    // Local read flags win until the server has caught up; local `atLabel`
    // (prototype fixtures) survives the API's empty one.
    await _db.inboxDao.upsertAll([
      for (final i in page.items) i.copyWith(read: i.read || (local[i.id]?.read ?? false), atLabel: i.atLabel.isEmpty ? (local[i.id]?.atLabel ?? '') : i.atLabel),
    ]);
  }
}

@Riverpod(keepAlive: true)
InboxRepository inboxRepository(Ref ref) =>
    CachedInboxRepository(ref.watch(appDatabaseProvider), ref.watch(inboxApiProvider), ref.watch(outboxWorkerProvider));

@Riverpod(keepAlive: true)
Stream<List<InboxItem>> inboxItems(Ref ref) => ref.watch(inboxRepositoryProvider).watchItems();

@Riverpod(keepAlive: true)
Stream<int> inboxUnread(Ref ref) => ref.watch(inboxRepositoryProvider).watchUnreadCount();
