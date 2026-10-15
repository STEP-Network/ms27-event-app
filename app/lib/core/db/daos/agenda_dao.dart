import 'package:drift/drift.dart';

import '../../models/models.dart';
import '../app_database.dart';
import '../tables.dart';

part 'agenda_dao.g.dart';

@DriftAccessor(tables: [AgendaItems, Ratings])
class AgendaDao extends DatabaseAccessor<AppDatabase> with _$AgendaDaoMixin {
  AgendaDao(super.db);

  Stream<List<AgendaItem>> watchAll() => select(agendaItems).watch().map(
    (rows) => [
      for (final r in rows)
        AgendaItem(
          sessionId: r.sessionId,
          kind: AgendaKind.values.firstWhere((k) => k.name == r.kind, orElse: () => AgendaKind.added),
          pending: r.pending,
          waitlistPosition: r.waitlistPosition,
        ),
    ],
  );

  Future<AgendaItem?> get(String sessionId) async {
    final r = await (select(agendaItems)..where((t) => t.sessionId.equals(sessionId))).getSingleOrNull();
    if (r == null) return null;
    return AgendaItem(
      sessionId: r.sessionId,
      kind: AgendaKind.values.firstWhere((k) => k.name == r.kind, orElse: () => AgendaKind.added),
      pending: r.pending,
      waitlistPosition: r.waitlistPosition,
    );
  }

  Future<void> upsert(AgendaItem item) => into(agendaItems).insertOnConflictUpdate(
    AgendaItemsCompanion.insert(
      sessionId: item.sessionId,
      kind: item.kind.name,
      pending: Value(item.pending),
      waitlistPosition: Value(item.waitlistPosition),
      createdAt: DateTime.now(),
    ),
  );

  Future<void> setPending(String sessionId, {required bool pending}) =>
      (update(agendaItems)..where((t) => t.sessionId.equals(sessionId))).write(
        AgendaItemsCompanion(pending: Value(pending)),
      );

  Future<void> remove(String sessionId) => (delete(agendaItems)..where((t) => t.sessionId.equals(sessionId))).go();

  Future<void> replaceAll(List<AgendaItem> items) => transaction(() async {
    await delete(agendaItems).go();
    for (final i in items) {
      await upsert(i);
    }
  });
}
