import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'analytics_dao.g.dart';

@DriftAccessor(tables: [AnalyticsEvents])
class AnalyticsDao extends DatabaseAccessor<AppDatabase> with _$AnalyticsDaoMixin {
  AnalyticsDao(super.db);

  /// Adds [by] to the counter for (kind, refId, minute), creating it at [by].
  Future<void> bump({required String kind, required String refId, required DateTime minute, int by = 1}) => transaction(() async {
    final existing = await (select(analyticsEvents)
          ..where((t) => t.kind.equals(kind) & t.refId.equals(refId) & t.minute.equals(minute))
          ..limit(1))
        .getSingleOrNull();
    if (existing == null) {
      await into(analyticsEvents).insert(
        AnalyticsEventsCompanion.insert(kind: kind, refId: Value(refId), n: Value(by), minute: Value(minute), occurredAt: minute),
      );
    } else {
      await (update(analyticsEvents)..where((t) => t.id.equals(existing.id))).write(AnalyticsEventsCompanion(n: Value(existing.n + by)));
    }
  });

  Future<void> addEvent({required String kind, String? refId, String? metaJson, required DateTime at}) => into(analyticsEvents).insert(
    AnalyticsEventsCompanion.insert(kind: kind, refId: Value(refId), metaJson: Value(metaJson), occurredAt: at),
  );

  /// Oldest pending rows: up to [counters] counters and [events] events.
  Future<List<AnalyticsEventRow>> pending({required int counters, required int events}) async {
    final c = await (select(analyticsEvents)
          ..where((t) => t.minute.isNotNull())
          ..orderBy([(t) => OrderingTerm.asc(t.id)])
          ..limit(counters))
        .get();
    final e = await (select(analyticsEvents)
          ..where((t) => t.minute.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.id)])
          ..limit(events))
        .get();
    return [...c, ...e];
  }

  Future<void> deleteIds(List<int> ids) => (delete(analyticsEvents)..where((t) => t.id.isIn(ids))).go();

  Future<int> count() async {
    final c = countAll();
    final q = selectOnly(analyticsEvents)..addColumns([c]);
    return (await q.getSingle()).read(c) ?? 0;
  }

  /// Keeps the table bounded while offline: drops the oldest rows beyond [max].
  Future<void> prune(int max) async {
    final total = await count();
    if (total <= max) return;
    final old = await (select(analyticsEvents)
          ..orderBy([(t) => OrderingTerm.asc(t.id)])
          ..limit(total - max))
        .get();
    await deleteIds([for (final r in old) r.id]);
  }
}
