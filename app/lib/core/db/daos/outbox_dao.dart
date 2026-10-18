import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'outbox_dao.g.dart';

abstract final class OutboxStatus {
  static const pending = 'pending';
  static const inFlight = 'in_flight';
  static const done = 'done';
  static const failed = 'failed';
}

@DriftAccessor(tables: [Outbox])
class OutboxDao extends DatabaseAccessor<AppDatabase> with _$OutboxDaoMixin {
  OutboxDao(super.db);

  Future<void> enqueue(OutboxCompanion row) => into(outbox).insert(row);

  /// Pending rows that are due, highest priority first then FIFO.
  Future<List<OutboxRow>> due(DateTime now) =>
      (select(outbox)
            ..where((t) => t.status.equals(OutboxStatus.pending) & t.nextAttemptAt.isSmallerOrEqualValue(now))
            ..orderBy([(t) => OrderingTerm.desc(t.priority), (t) => OrderingTerm.asc(t.createdAt)]))
          .get();

  Stream<int> watchPendingCount() {
    final count = countAll();
    final q = selectOnly(outbox)
      ..addColumns([count])
      ..where(outbox.status.equals(OutboxStatus.pending));
    return q.watchSingle().map((r) => r.read(count) ?? 0);
  }

  /// Pending rows whose tag starts with [tagPrefix] (e.g. `profile`).
  Future<int> pendingCountFor(String tagPrefix) async {
    final count = countAll();
    final q = selectOnly(outbox)
      ..addColumns([count])
      ..where(outbox.status.equals(OutboxStatus.pending) & outbox.tag.like('$tagPrefix%'));
    return (await q.getSingle()).read(count) ?? 0;
  }

  /// Offline: pushes every pending row that is due before [until] out to
  /// [until], without counting an attempt, so the queue waits for a reconnect.
  Future<void> parkAllPending(DateTime until, {String? error}) =>
      (update(outbox)..where((t) => t.status.equals(OutboxStatus.pending) & t.nextAttemptAt.isSmallerThanValue(until))).write(
        OutboxCompanion(nextAttemptAt: Value(until), lastError: Value(error)),
      );

  /// Pulls every pending row's next attempt forward to [now] (reconnect).
  Future<void> makeAllDue(DateTime now) =>
      (update(outbox)..where((t) => t.status.equals(OutboxStatus.pending) & t.nextAttemptAt.isBiggerThanValue(now))).write(OutboxCompanion(nextAttemptAt: Value(now)));

  Future<void> markDone(String id) => (delete(outbox)..where((t) => t.id.equals(id))).go();

  Future<void> markFailed(String id, String error) => (update(outbox)..where((t) => t.id.equals(id))).write(
    OutboxCompanion(status: const Value(OutboxStatus.failed), lastError: Value(error)),
  );

  Future<void> retryLater(String id, {required int attempts, required DateTime nextAttemptAt, String? error}) =>
      (update(outbox)..where((t) => t.id.equals(id))).write(
        OutboxCompanion(
          attempts: Value(attempts),
          nextAttemptAt: Value(nextAttemptAt),
          status: const Value(OutboxStatus.pending),
          lastError: Value(error),
        ),
      );
}
