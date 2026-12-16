import 'dart:convert';
import 'dart:typed_data';

import '../data/engagement_apis.dart';
import '../models/models.dart';
import 'mock_server.dart';

/// Phase-4 mock seams over [MockServer.handle]; shapes and status codes match
/// the HTTP implementations so repositories cannot tell them apart.
Future<Map<String, Object?>> _call(MockServer server, String method, String path, [Map<String, Object?>? body]) async {
  final res = await server.handle(method, path, body);
  if (res.isError) throw res.toException();
  return res.body;
}

class MockRatingApi implements RatingApi {
  MockRatingApi(this._server);
  final MockServer _server;

  @override
  Future<List<Rating>> fetchRatings() async {
    final body = await _call(_server, 'GET', '/me/ratings');
    return [for (final j in (body['ratings'] as List?) ?? const []) Rating.fromApiJson((j! as Map).cast<String, Object?>())];
  }
}

class MockQaApi implements QaApi {
  MockQaApi(this._server);
  final MockServer _server;

  /// The server's tag is `"live:<id>:<version>"`; the mock folds the clock-driven
  /// live/open state in too so a 304 is only answered when nothing changed.
  static String etagOf(Map<String, Object?> body) {
    final polls = (body['polls'] as List?) ?? const [];
    final open = polls.isNotEmpty && (polls.first as Map)['status'] == 'open';
    return '"live:${body['sessionId']}:${body['version']}:${body['isLive'] == true ? 1 : 0}:${open ? 1 : 0}"';
  }

  @override
  Future<LiveFetch> fetchLive(String sessionId, {String? etag}) async {
    final body = await _call(_server, 'GET', '/sessions/$sessionId/live');
    final tag = etagOf(body);
    if (etag != null && etag == tag) return const LiveFetch.notModified();
    return LiveFetch.value(SessionLive.fromJson(body, etag: tag));
  }

  @override
  Future<LiveQuestion> postQuestion(String sessionId, String body) async {
    final res = await _call(_server, 'POST', '/sessions/$sessionId/questions', {'body': body});
    return LiveQuestion.fromJson((res['question']! as Map).cast<String, Object?>());
  }

  @override
  Future<({int voteCount, bool voted})> vote(String questionId, {required bool up}) async {
    final res = await _call(_server, up ? 'POST' : 'DELETE', '/questions/$questionId/vote');
    return (voteCount: (res['voteCount'] as num?)?.toInt() ?? 0, voted: res['voted'] == true);
  }

  @override
  Future<LivePoll> votePoll(String pollId, String optionId) async {
    final res = await _call(_server, 'POST', '/polls/$pollId/vote', {'optionId': optionId});
    return LivePoll.fromJson((res['poll']! as Map).cast<String, Object?>());
  }
}

class MockNpsApi implements NpsApi {
  MockNpsApi(this._server);
  final MockServer _server;

  @override
  Future<NpsAnswer?> fetchNps() async {
    final body = await _call(_server, 'GET', '/me/nps');
    final nps = body['nps'];
    return nps is Map ? NpsAnswer.fromJson(nps.cast<String, Object?>()) : null;
  }
}

class MockLeadApi implements LeadApi {
  MockLeadApi(this._server);
  final MockServer _server;

  @override
  Future<Lead> scan(String qrPayload, {String? note, String? rating}) async =>
      Lead.fromJson(await _call(_server, 'POST', '/leads/scan', {'qrPayload': qrPayload, 'note': ?note, 'rating': ?rating}));

  @override
  Future<List<Lead>> fetchLeads() async {
    final body = await _call(_server, 'GET', '/leads');
    return [for (final j in (body['leads'] as List?) ?? const []) Lead.fromJson((j! as Map).cast<String, Object?>())];
  }

  @override
  Future<Uint8List> fetchCsv() async => Uint8List.fromList(utf8.encode((await _call(_server, 'GET', '/leads.csv'))['csv']! as String));
}

class MockCheckinApi implements CheckinApi {
  MockCheckinApi(this._server);
  final MockServer _server;

  @override
  Future<CheckinResult> scan({String? qrPayload, String? ticketNo}) async =>
      CheckinResult.fromJson(await _call(_server, 'POST', '/checkin/scan', {'qrPayload': ?qrPayload, 'ticketNo': ?ticketNo}));

  @override
  Future<CheckinStats> fetchStats() async => CheckinStats.fromJson(await _call(_server, 'GET', '/checkin/stats'));
}

class MockSharedWithApi implements SharedWithApi {
  MockSharedWithApi(this._server);
  final MockServer _server;

  @override
  Future<List<SharedCompany>> fetchSharedWith() async {
    final body = await _call(_server, 'GET', '/me/shared-with');
    return [for (final j in (body['companies'] as List?) ?? const []) SharedCompany.fromJson((j! as Map).cast<String, Object?>())];
  }

  @override
  Future<List<LeadRequest>> fetchLeadRequests() async {
    final body = await _call(_server, 'GET', '/me/leads');
    return [for (final j in (body['leads'] as List?) ?? const []) LeadRequest.fromJson((j! as Map).cast<String, Object?>())];
  }
}

class MockSafetyApi implements SafetyApi {
  MockSafetyApi(this._server);
  final MockServer _server;

  @override
  Future<void> report({required String subjectId, required ReportReason reason, String? note, String? messageId, String? questionId}) async {
    await _call(_server, 'POST', '/reports', {'subjectId': subjectId, 'reason': reason.apiName, 'note': ?note, 'messageId': ?messageId, 'questionId': ?questionId});
  }

  @override
  Future<List<BlockedPerson>> fetchBlocks() async {
    final body = await _call(_server, 'GET', '/me/blocks');
    return [for (final j in (body['blocked'] as List?) ?? const []) BlockedPerson.fromJson((j! as Map).cast<String, Object?>())];
  }

  @override
  Future<void> block(String accountId) async {
    await _call(_server, 'POST', '/me/blocks', {'accountId': accountId});
  }

  @override
  Future<void> unblock(String accountId) async {
    await _call(_server, 'DELETE', '/me/blocks/$accountId');
  }
}
