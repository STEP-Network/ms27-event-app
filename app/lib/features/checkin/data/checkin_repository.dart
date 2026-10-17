import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_exception.dart';
import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';

part 'checkin_repository.g.dart';

/// Organiser door scan. `POST /checkin/scan` is tried live so the result card
/// can show who just arrived; when the network is down the scan is queued in
/// the outbox (tag `checkin:scan`) and replays later — the server call is
/// idempotent, so a double delivery is harmless.
class CheckinRepository {
  CheckinRepository(this._api, this._outbox);

  final CheckinApi _api;
  final OutboxWorker _outbox;

  Future<CheckinResult> scan({String? qrPayload, String? ticketNo}) async {
    try {
      return await _api.scan(qrPayload: qrPayload, ticketNo: ticketNo);
    } on ApiException catch (e) {
      if (e.statusCode != 0) rethrow;
      await _outbox.enqueue(method: 'POST', path: '/checkin/scan', body: {'qrPayload': ?qrPayload, 'ticketNo': ?ticketNo}, tag: 'checkin:scan', priority: 2);
      return const CheckinResult.queued();
    }
  }

  Future<CheckinStats> stats() => _api.fetchStats();
}

@Riverpod(keepAlive: true)
CheckinRepository checkinRepository(Ref ref) => CheckinRepository(ref.watch(checkinApiProvider), ref.watch(outboxWorkerProvider));

/// Stats header; re-read when the screen asks (after each scan).
@riverpod
Future<CheckinStats> checkinStats(Ref ref) => ref.watch(checkinRepositoryProvider).stats();
