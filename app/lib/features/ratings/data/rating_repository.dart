import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/clock/clock_providers.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/data/api_providers.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../../agenda/data/cached_agenda_repository.dart';
import '../../content/data/cached_content_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../domain/rating_rules.dart';

part 'rating_repository.g.dart';

/// A rating the server refused for good (403 `not_in_agenda`, 409
/// `rating_window_closed`…) after the optimistic row was reverted.
class RatingFailure {
  const RatingFailure(this.sessionId, this.error);
  final String sessionId;
  final ApiException error;
}

/// Ratings: Drift `ratings` is the cache of `GET /me/ratings`; `rate` writes
/// optimistically and replays `PUT /sessions/:id/rating` through the outbox
/// (tag `rating:<sessionId>`), reverting to the previous row on a terminal 4xx.
class CachedRatingRepository {
  CachedRatingRepository(this._db, this._api, this._outbox) {
    _outbox.onComplete(_tagPrefix, _onComplete);
  }

  static const _tagPrefix = 'rating';

  final AppDatabase _db;
  final RatingApi _api;
  final OutboxWorker _outbox;
  final Map<String, Rating?> _previous = {};
  final _failures = StreamController<RatingFailure>.broadcast();

  Stream<List<Rating>> watch() => _db.engagementDao.watchRatings();
  Stream<RatingFailure> get failures => _failures.stream;

  Future<void> rate(Rating rating) async {
    _previous[rating.sessionId] = await _db.engagementDao.getRating(rating.sessionId);
    await _db.engagementDao.upsertRating(rating.copyWith(pending: true));
    await _outbox.enqueue(method: 'PUT', path: '/sessions/${rating.sessionId}/rating', body: rating.toPutBody(), tag: '$_tagPrefix:${rating.sessionId}');
  }

  Future<void> refresh() async => _db.engagementDao.replaceRatings(await _api.fetchRatings());

  Future<void> _onComplete(OutboxRow row, OutboxResult result) async {
    final sessionId = row.tag!.split(':').last;
    if (result.isOk) {
      await _db.engagementDao.setRatingPending(sessionId, pending: false);
      _previous.remove(sessionId);
      return;
    }
    final before = _previous.remove(sessionId);
    if (before == null) {
      await _db.engagementDao.removeRating(sessionId);
    } else {
      await _db.engagementDao.upsertRating(before.copyWith(pending: false));
    }
    _failures.add(RatingFailure(sessionId, result.error!));
  }

  void dispose() => _failures.close();
}

@Riverpod(keepAlive: true)
CachedRatingRepository ratingRepository(Ref ref) {
  final repo = CachedRatingRepository(ref.watch(appDatabaseProvider), ref.watch(ratingApiProvider), ref.watch(outboxWorkerProvider));
  ref.onDispose(repo.dispose);
  return repo;
}

@Riverpod(keepAlive: true)
Stream<List<Rating>> ratings(Ref ref) => ref.watch(ratingRepositoryProvider).watch();

@Riverpod(keepAlive: true)
Stream<RatingFailure> ratingFailures(Ref ref) => ref.watch(ratingRepositoryProvider).failures;

@riverpod
Map<String, Rating> ratingBySession(Ref ref) => {for (final r in ref.watch(ratingsProvider).value ?? const <Rating>[]) r.sessionId: r};

/// Prototype `canRate(s)` for one session.
@riverpod
bool canRate(Ref ref, String sessionId) {
  final s = ref.watch(sessionByIdProvider(sessionId));
  if (s == null || !ref.watch(featureFlagProvider('ratings'))) return false;
  return canRateSession(
    s,
    mine: ref.watch(mineSessionIdsProvider).contains(sessionId),
    nowMin: ref.watch(nowMinutesProvider),
    now: ref.watch(nowProvider).value,
    windowClosesAt: ratingWindowOf(ref.watch(eventConfigDocProvider).value),
  );
}

/// Prototype `toRate()`: rateable sessions still without a rating.
@riverpod
List<Session> sessionsToRate(Ref ref) {
  if (!ref.watch(featureFlagProvider('ratings'))) return const [];
  return rateableSessions(
    ref.watch(sessionsProvider).value ?? const <Session>[],
    mine: ref.watch(mineSessionIdsProvider),
    rated: ref.watch(ratingBySessionProvider).keys.toSet(),
    nowMin: ref.watch(nowMinutesProvider),
    now: ref.watch(nowProvider).value,
    windowClosesAt: ratingWindowOf(ref.watch(eventConfigDocProvider).value),
  );
}
