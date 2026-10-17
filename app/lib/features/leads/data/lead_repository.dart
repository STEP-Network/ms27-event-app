import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';

part 'lead_repository.g.dart';

/// Exhibitor leads: `GET /leads` cached in Drift (wiped on sign-out); a scan
/// is a direct `POST /leads/scan` (the stand needs the answer now); note and
/// hot/warm/cold edits save locally and replay `PATCH /leads/:id` through the
/// outbox (tag `lead:<id>`).
class LeadRepository {
  LeadRepository(this._db, this._api, this._outbox) {
    _outbox.onComplete('lead:', _onComplete);
  }

  final AppDatabase _db;
  final LeadApi _api;
  final OutboxWorker _outbox;

  Stream<List<Lead>> watch() => _db.engagementDao.watchLeads();

  /// 201 new / 200 refreshed; throws `ticket_not_found`, `forbidden`.
  Future<Lead> scan(String qrPayload) async {
    final lead = await _api.scan(qrPayload.trim());
    await _db.engagementDao.upsertLead(lead);
    return lead;
  }

  Future<void> update(String id, {String? Function()? note, String? Function()? rating}) async {
    final current = await _db.engagementDao.getLead(id);
    if (current == null) return;
    final next = current.copyWith(note: note, rating: rating, pending: true);
    await _db.engagementDao.upsertLead(next);
    await _outbox.enqueue(
      method: 'PATCH',
      path: '/leads/$id',
      body: {if (note != null) 'note': next.note, if (rating != null) 'rating': next.rating},
      tag: 'lead:$id',
    );
  }

  Future<Uint8List> exportCsv() => _api.fetchCsv();

  Future<void> refresh() async => _db.engagementDao.replaceLeads(await _api.fetchLeads());

  Future<void> _onComplete(OutboxRow row, OutboxResult result) async {
    final id = row.tag!.substring('lead:'.length);
    final current = await _db.engagementDao.getLead(id);
    if (current == null) return;
    if (result.isOk && result.body != null) {
      await _db.engagementDao.upsertLead(Lead.fromJson(result.body!));
    } else {
      await _db.engagementDao.upsertLead(current.copyWith(pending: false));
    }
  }
}

@Riverpod(keepAlive: true)
LeadRepository leadRepository(Ref ref) => LeadRepository(ref.watch(appDatabaseProvider), ref.watch(leadApiProvider), ref.watch(outboxWorkerProvider));

@Riverpod(keepAlive: true)
Stream<List<Lead>> leads(Ref ref) => ref.watch(leadRepositoryProvider).watch();
