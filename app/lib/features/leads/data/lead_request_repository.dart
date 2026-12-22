import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';

part 'lead_request_repository.g.dart';

const _key = 'lead_requests';

/// Her side of a lead scan: the stands waiting for an answer (2026-12-16).
///
/// The exhibitor's half is `LeadRepository`; this is the attendee's, and the
/// two meet at one row in `app.leads`. A scan shares nothing — it creates a
/// pending request and asks her — so this is the only path by which a stand
/// ever receives a contact detail.
///
/// Three things shape it, and all three come from the hall rather than from
/// the code:
///
///   - **The wifi is bad.** Her answer goes through the outbox, so a yes
///     given at the stand is given even with no signal; the exhibitor's list
///     fills in when it lands.
///   - **Notifications may be off.** The push is the fast path, not the only
///     one: the list is pulled on open and kept in Drift, so a request she
///     never got a banner for is still visible the moment she opens the app.
///   - **She is standing in front of somebody.** The request leaves her
///     waiting list the instant she answers, before the server has heard,
///     because making her watch a spinner while a stranger waits is the
///     wrong way round.
/// The wording of the share sheet the yes is given on. Bump when the sheet
/// text changes meaning; the server keeps the list of known values.
const kLeadConsentVersion = '2026-12-d';

class LeadRequestRepository {
  LeadRequestRepository(this._db, this._api, this._outbox);

  final AppDatabase _db;
  final SharedWithApi _api;
  final OutboxWorker _outbox;

  static List<LeadRequest> _decode(String? raw) =>
      raw == null ? const [] : [for (final j in jsonDecode(raw) as List) LeadRequest.fromJson((j as Map).cast<String, Object?>())];

  Stream<List<LeadRequest>> watch() => _db.kvWatch(_key).map(_decode);

  Future<List<LeadRequest>> current() async => _decode(await _db.kvGet(_key));

  Future<void> _store(List<LeadRequest> rows) => _db.kvSet(_key, jsonEncode([for (final r in rows) r.toJson()]));

  /// Pulls `GET /me/leads`, unless an answer is still queued — the server's
  /// list still holds the request she has just answered, and writing it back
  /// would make it reappear on screen.
  Future<void> refresh() async {
    if (await _db.outboxDao.pendingCountFor('leadRequest') > 0) return;
    await _store(await _api.fetchLeadRequests());
  }

  /// Her answer. [approve] false is a decision too, and final for that stand.
  ///
  /// `decidedAt` is this device's clock: she may answer at the stand and the
  /// patch may not leave the phone for hours, and the record of when she
  /// agreed should say when she agreed. The server clamps it.
  Future<void> decide(String id, {required bool approve, DateTime? at}) async {
    final decidedAt = at ?? DateTime.now();
    await _store([for (final r in await current()) if (r.id != id) r]);
    await _outbox.enqueue(
      method: 'POST',
      path: '/me/leads/$id/decision',
      // kLeadConsentVersion names the sheet wording the yes was given on —
      // the record must say which text carried it (2026-12-22).
      body: {'approve': approve, 'decidedAt': decidedAt.toUtc().toIso8601String(), 'consentVersion': kLeadConsentVersion},
      tag: 'leadRequest:$id',
    );
  }

  /// She takes a yes back (art. 7(3), 2026-12-22): the stand loses her
  /// details in the portal and the CSV. Rides the outbox like the decision.
  Future<void> withdraw(String leadId) async {
    await _outbox.enqueue(method: 'DELETE', path: '/me/leads/$leadId/consent', tag: 'leadRequest:$leadId:withdraw');
  }
}

@Riverpod(keepAlive: true)
LeadRequestRepository leadRequestRepository(Ref ref) =>
    LeadRequestRepository(ref.watch(appDatabaseProvider), ref.watch(sharedWithApiProvider), ref.watch(outboxWorkerProvider));

/// The stands waiting for her. Drives both the Requests screen and the
/// banner that makes sure she sees them without a notification.
@Riverpod(keepAlive: true)
Stream<List<LeadRequest>> leadRequests(Ref ref) => ref.watch(leadRequestRepositoryProvider).watch();
