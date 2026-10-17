import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';

part 'nps_repository.g.dart';

const npsKvKey = 'nps';

/// The one NPS answer: kv `nps` (JSON) mirrors `GET /me/nps`; `answer` saves
/// locally and replays `PUT /me/nps` through the outbox (tag `nps:save`).
class NpsRepository {
  NpsRepository(this._db, this._api, this._outbox);

  final AppDatabase _db;
  final NpsApi _api;
  final OutboxWorker _outbox;

  static NpsAnswer? _decode(String? raw) => raw == null ? null : NpsAnswer.fromJson(jsonDecode(raw) as Map<String, Object?>);

  Stream<NpsAnswer?> watch() => _db.kvWatch(npsKvKey).map(_decode);

  Future<NpsAnswer?> current() async => _decode(await _db.kvGet(npsKvKey));

  Future<void> answer(NpsAnswer a) async {
    await _db.kvSet(npsKvKey, jsonEncode(a.toJson()));
    await _outbox.enqueue(method: 'PUT', path: '/me/nps', body: a.toPutBody(), tag: 'nps:save');
  }

  Future<void> refresh() async {
    final pending = await _db.outboxDao.pendingCountFor('nps');
    if (pending > 0) return;
    final server = await _api.fetchNps();
    if (server == null) {
      await _db.kvDelete(npsKvKey);
    } else {
      await _db.kvSet(npsKvKey, jsonEncode(server.toJson()));
    }
  }
}

@Riverpod(keepAlive: true)
NpsRepository npsRepository(Ref ref) => NpsRepository(ref.watch(appDatabaseProvider), ref.watch(npsApiProvider), ref.watch(outboxWorkerProvider));

@Riverpod(keepAlive: true)
Stream<NpsAnswer?> npsAnswer(Ref ref) => ref.watch(npsRepositoryProvider).watch();
