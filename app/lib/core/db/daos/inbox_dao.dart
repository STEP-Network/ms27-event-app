import 'package:drift/drift.dart';

import '../../models/models.dart';
import '../app_database.dart';
import '../tables.dart';

part 'inbox_dao.g.dart';

@DriftAccessor(tables: [InboxItems])
class InboxDao extends DatabaseAccessor<AppDatabase> with _$InboxDaoMixin {
  InboxDao(super.db);

  Stream<List<InboxItem>> watchAll() =>
      (select(inboxItems)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch().map(
        (rows) => rows.map(_toModel).toList(),
      );

  Stream<int> watchUnreadCount() {
    final count = countAll();
    final q = selectOnly(inboxItems)
      ..addColumns([count])
      ..where(inboxItems.read.equals(false));
    return q.watchSingle().map((r) => r.read(count) ?? 0);
  }

  Future<void> upsertAll(List<InboxItem> items) => batch((b) {
    b.insertAllOnConflictUpdate(inboxItems, items.map(_toCompanion).toList());
  });

  Future<void> insert(InboxItem item) => into(inboxItems).insertOnConflictUpdate(_toCompanion(item));

  Future<void> markRead(String id) =>
      (update(inboxItems)..where((t) => t.id.equals(id))).write(const InboxItemsCompanion(read: Value(true)));

  Future<void> markAllRead() => update(inboxItems).write(const InboxItemsCompanion(read: Value(true)));

  Future<InboxItem?> get(String id) async {
    final r = await (select(inboxItems)..where((t) => t.id.equals(id))).getSingleOrNull();
    return r == null ? null : _toModel(r);
  }

  static InboxItem _toModel(InboxItemRow r) => InboxItem(
    id: r.id,
    kind: InboxKind.values.firstWhere((k) => k.name == r.kind, orElse: () => InboxKind.organiser),
    title: r.title,
    body: r.body,
    atLabel: r.atLabel,
    createdAt: r.createdAt,
    read: r.read,
    sessionId: r.sessionId,
    personId: r.personId,
    sponsor: r.sponsor,
    deepLink: r.deepLink,
    pushId: r.pushId,
  );

  static InboxItemsCompanion _toCompanion(InboxItem i) => InboxItemsCompanion.insert(
    id: i.id,
    kind: i.kind.name,
    title: i.title,
    body: i.body,
    atLabel: i.atLabel,
    createdAt: i.createdAt,
    read: Value(i.read),
    sessionId: Value(i.sessionId),
    personId: Value(i.personId),
    sponsor: Value(i.sponsor),
    deepLink: Value(i.deepLink),
    pushId: Value(i.pushId),
  );
}
