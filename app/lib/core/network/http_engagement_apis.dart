import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../data/engagement_apis.dart';
import '../models/models.dart';
import 'dio_client.dart';
import 'etag_interceptor.dart';
import 'http_program_api.dart';

class HttpRatingApi implements RatingApi {
  HttpRatingApi(this.dio);
  final Dio dio;

  @override
  Future<List<Rating>> fetchRatings() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/me/ratings'));
    return [for (final j in (body['ratings'] as List?) ?? const []) Rating.fromApiJson((j! as Map).cast<String, Object?>())];
  });
}

/// `GET /sessions/:id/live` carries `ETag "live:<id>:<version>"` and
/// `private, max-age=2`; the poller sends the last tag back and treats a 304
/// as "nothing new".
class HttpQaApi implements QaApi {
  HttpQaApi(this.dio, {this.locale = const FixedLocale('en')});
  final Dio dio;
  final LocaleSource locale;

  @override
  Future<LiveFetch> fetchLive(String sessionId, {String? etag}) => guard(() async {
    final res = await dio.get<Object?>('/sessions/${Uri.encodeComponent(sessionId)}/live', options: Options(headers: {'If-None-Match': ?etag}));
    if (res.statusCode == 304 || res.extra[fromEtagCacheKey] == true) return const LiveFetch.notModified();
    return LiveFetch.value(SessionLive.fromJson(bodyOf(res), etag: res.headers.value('etag'), locale: locale.code));
  });

  @override
  Future<LiveQuestion> postQuestion(String sessionId, String body) => guard(() async {
    final res = bodyOf(await dio.post<Object?>('/sessions/${Uri.encodeComponent(sessionId)}/questions', data: {'body': body}, options: _idem()));
    return LiveQuestion.fromJson((res['question']! as Map).cast<String, Object?>());
  });

  @override
  Future<({int voteCount, bool voted})> vote(String questionId, {required bool up}) => guard(() async {
    final path = '/questions/${Uri.encodeComponent(questionId)}/vote';
    final res = bodyOf(up ? await dio.post<Object?>(path, options: _idem()) : await dio.delete<Object?>(path, options: _idem()));
    return (voteCount: (res['voteCount'] as num?)?.toInt() ?? 0, voted: res['voted'] == true);
  });

  @override
  Future<LivePoll> votePoll(String pollId, String optionId) => guard(() async {
    final res = bodyOf(await dio.post<Object?>('/polls/${Uri.encodeComponent(pollId)}/vote', data: {'optionId': optionId}, options: _idem()));
    return LivePoll.fromJson((res['poll']! as Map).cast<String, Object?>(), locale: locale.code);
  });
}

/// One-shot writes still carry an `Idempotency-Key` so a retried request
/// (flaky venue Wi-Fi) counts once.
Options _idem() => Options(headers: {'Idempotency-Key': '${DateTime.now().microsecondsSinceEpoch}-${identityHashCode(Object())}'});

class HttpNpsApi implements NpsApi {
  HttpNpsApi(this.dio);
  final Dio dio;

  @override
  Future<NpsAnswer?> fetchNps() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/me/nps'));
    final nps = body['nps'];
    return nps is Map ? NpsAnswer.fromJson(nps.cast<String, Object?>()) : null;
  });
}

class HttpLeadApi implements LeadApi {
  HttpLeadApi(this.dio);
  final Dio dio;

  @override
  Future<Lead> scan(String qrPayload, {String? note, String? rating}) => guard(() async {
    final res = await dio.post<Object?>('/leads/scan', data: {'qrPayload': qrPayload, 'note': ?note, 'rating': ?rating}, options: _idem());
    return Lead.fromJson(bodyOf(res));
  });

  @override
  Future<List<Lead>> fetchLeads() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/leads'));
    return [for (final j in (body['leads'] as List?) ?? const []) Lead.fromJson((j! as Map).cast<String, Object?>())];
  });

  @override
  Future<Uint8List> fetchCsv() => guard(() async {
    final res = await dio.get<List<int>>('/leads.csv', options: Options(responseType: ResponseType.bytes, headers: {'Accept': 'text/csv'}));
    return Uint8List.fromList(res.data ?? const []);
  });
}

class HttpCheckinApi implements CheckinApi {
  HttpCheckinApi(this.dio);
  final Dio dio;

  @override
  Future<CheckinResult> scan({String? qrPayload, String? ticketNo}) => guard(() async {
    final res = await dio.post<Object?>('/checkin/scan', data: {'qrPayload': ?qrPayload, 'ticketNo': ?ticketNo}, options: _idem());
    return CheckinResult.fromJson(bodyOf(res));
  });

  @override
  Future<CheckinStats> fetchStats() => guard(() async => CheckinStats.fromJson(bodyOf(await dio.get<Object?>('/checkin/stats'))));
}

class HttpSharedWithApi implements SharedWithApi {
  HttpSharedWithApi(this.dio);
  final Dio dio;

  @override
  Future<List<SharedCompany>> fetchSharedWith() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/me/shared-with'));
    return [for (final j in (body['companies'] as List?) ?? const []) SharedCompany.fromJson((j! as Map).cast<String, Object?>())];
  });

  @override
  Future<List<LeadRequest>> fetchLeadRequests() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/me/leads'));
    return [for (final j in (body['leads'] as List?) ?? const []) LeadRequest.fromJson((j! as Map).cast<String, Object?>())];
  });
}

class HttpSafetyApi implements SafetyApi {
  HttpSafetyApi(this.dio);
  final Dio dio;

  @override
  Future<void> report({required String subjectId, required ReportReason reason, String? note, String? messageId, String? questionId}) => guard(() async {
    await dio.post<Object?>(
      '/reports',
      data: {'subjectId': subjectId, 'reason': reason.apiName, 'note': ?note, 'messageId': ?messageId, 'questionId': ?questionId},
    );
  });

  @override
  Future<List<BlockedPerson>> fetchBlocks() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/me/blocks'));
    return [for (final j in (body['blocked'] as List?) ?? const []) BlockedPerson.fromJson((j! as Map).cast<String, Object?>())];
  });

  @override
  Future<void> block(String accountId) => guard(() async {
    await dio.post<Object?>('/me/blocks', data: {'accountId': accountId});
  });

  @override
  Future<void> unblock(String accountId) => guard(() async {
    await dio.delete<Object?>('/me/blocks/$accountId');
  });
}
