import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/db/app_database.dart';

part 'more_providers.g.dart';

/// Saved contacts ("People I met" tile count).
@Riverpod(keepAlive: true)
Stream<int> peopleMetCount(Ref ref) => ref.watch(appDatabaseProvider).socialDao.watchContactCount();

/// Sessions the attendee has rated (drives the "Rate Media Summit" copy).
@Riverpod(keepAlive: true)
Stream<int> ratedSessionsCount(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  final count = countAll();
  return (db.selectOnly(db.ratings)..addColumns([count])).watchSingle().map((r) => r.read(count) ?? 0);
}
