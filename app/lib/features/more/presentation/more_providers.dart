import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/db/app_database.dart';

part 'more_providers.g.dart';

/// Saved contacts ("People I met" tile count).
@Riverpod(keepAlive: true)
Stream<int> peopleMetCount(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  final count = countAll();
  return (db.selectOnly(db.contacts)..addColumns([count])).watchSingle().map((r) => r.read(count) ?? 0);
}

/// Sessions the attendee has rated (drives the "Rate Media Summit" copy).
@Riverpod(keepAlive: true)
Stream<int> ratedSessionsCount(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  final count = countAll();
  return (db.selectOnly(db.ratings)..addColumns([count])).watchSingle().map((r) => r.read(count) ?? 0);
}

/// NPS answer once given (kv `nps`), null until the sheet exists (phase 3b).
@Riverpod(keepAlive: true)
Stream<int?> npsScore(Ref ref) => ref.watch(appDatabaseProvider).kvWatch('nps').map((v) => v == null ? null : int.tryParse(v));
