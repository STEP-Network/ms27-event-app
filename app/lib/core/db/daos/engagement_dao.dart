import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/models.dart';
import '../app_database.dart';
import '../tables.dart';

part 'engagement_dao.g.dart';

/// Ratings (`GET /me/ratings`) and exhibitor leads (`GET /leads`) caches.
@DriftAccessor(tables: [Ratings, Leads])
class EngagementDao extends DatabaseAccessor<AppDatabase> with _$EngagementDaoMixin {
  EngagementDao(super.db);

  // ---- ratings ----

  Stream<List<Rating>> watchRatings() => select(ratings).watch().map((rows) => rows.map(_rating).toList());

  Future<Rating?> getRating(String sessionId) async {
    final r = await (select(ratings)..where((t) => t.sessionId.equals(sessionId))).getSingleOrNull();
    return r == null ? null : _rating(r);
  }

  Future<void> upsertRating(Rating r) => into(ratings).insertOnConflictUpdate(_ratingCompanion(r));

  Future<void> removeRating(String sessionId) => (delete(ratings)..where((t) => t.sessionId.equals(sessionId))).go();

  Future<void> setRatingPending(String sessionId, {required bool pending}) =>
      (update(ratings)..where((t) => t.sessionId.equals(sessionId))).write(RatingsCompanion(pending: Value(pending)));

  /// Server list replaces local rows, except rows still pending locally.
  Future<void> replaceRatings(List<Rating> server) => transaction(() async {
    final pending = {for (final r in await select(ratings).get()) if (r.pending) r.sessionId: r};
    await (delete(ratings)..where((t) => t.pending.equals(false))).go();
    await batch((b) {
      b.insertAllOnConflictUpdate(ratings, [for (final r in server) if (!pending.containsKey(r.sessionId)) _ratingCompanion(r)]);
    });
  });

  static Rating _rating(RatingRow r) => Rating(
    sessionId: r.sessionId,
    stars: r.stars,
    tags: (jsonDecode(r.tagsJson) as List).cast<String>(),
    comment: r.feedback,
    anonymous: r.anonymous,
    pending: r.pending,
  );

  static RatingsCompanion _ratingCompanion(Rating r) => RatingsCompanion.insert(
    sessionId: r.sessionId,
    stars: r.stars,
    tagsJson: Value(jsonEncode(r.tags)),
    feedback: Value(r.comment),
    anonymous: Value(r.anonymous),
    pending: Value(r.pending),
  );

  // ---- leads ----

  Stream<List<Lead>> watchLeads() =>
      (select(leads)..orderBy([(t) => OrderingTerm.desc(t.scannedAt)])).watch().map((rows) => rows.map(_lead).toList());

  Future<Lead?> getLead(String id) async {
    final r = await (select(leads)..where((t) => t.id.equals(id))).getSingleOrNull();
    return r == null ? null : _lead(r);
  }

  Future<void> upsertLead(Lead l) => into(leads).insertOnConflictUpdate(_leadCompanion(l));

  Future<void> replaceLeads(List<Lead> server) => transaction(() async {
    final pending = {for (final r in await select(leads).get()) if (r.pending) r.id: _lead(r)};
    await delete(leads).go();
    await batch((b) {
      b.insertAll(leads, [for (final l in server) _leadCompanion(pending[l.id] ?? l)]);
    });
  });

  static Lead _lead(LeadRow r) => Lead.fromJson(jsonDecode(r.json) as Map<String, Object?>).copyWith(pending: r.pending);

  static LeadsCompanion _leadCompanion(Lead l) =>
      LeadsCompanion.insert(id: l.id, json: jsonEncode(l.toJson()), scannedAt: l.scannedAt, pending: Value(l.pending));
}
