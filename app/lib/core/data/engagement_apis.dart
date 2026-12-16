import 'dart:typed_data';

import '../models/models.dart';

/// Phase-4 seams (`docs/attendee-api.openapi.json` 1.0.0-phase4): ratings,
/// live Q&A + polls, NPS, leads, check-in, "shared with". Writes that need an
/// answer right away (votes, questions, scans) call the API directly; the rest
/// travel through the outbox.

abstract class RatingApi {
  /// `GET /me/ratings`.
  Future<List<Rating>> fetchRatings();
}

/// `GET /sessions/:id/live`: the state, or "unchanged" on a 304.
class LiveFetch {
  const LiveFetch.notModified() : live = null;
  const LiveFetch.value(SessionLive this.live);
  final SessionLive? live;
  bool get modified => live != null;
}

abstract class QaApi {
  /// With [etag] sends `If-None-Match`; 304 → [LiveFetch.notModified].
  Future<LiveFetch> fetchLive(String sessionId, {String? etag});

  /// `POST /sessions/:id/questions {body}` → 201 `{question, version}`; 400
  /// `question_too_long`, 403 `forbidden` (Q&A closed), 429 `rate_limited`.
  Future<LiveQuestion> postQuestion(String sessionId, String body);

  /// `POST` / `DELETE /questions/:id/vote` → `{voteCount, voted, version}`;
  /// 403 for my own question.
  Future<({int voteCount, bool voted})> vote(String questionId, {required bool up});

  /// `POST /polls/:id/vote {optionId}` → the poll view; 409 `already_voted` /
  /// `conflict` (closed), 400 unknown option.
  Future<LivePoll> votePoll(String pollId, String optionId);
}

abstract class NpsApi {
  Future<NpsAnswer?> fetchNps();
}

abstract class LeadApi {
  /// `POST /leads/scan {qrPayload, note?, rating?}` → 201 new / 200 refreshed;
  /// 403 `forbidden` (not exhibitor staff), 404 `ticket_not_found`.
  Future<Lead> scan(String qrPayload, {String? note, String? rating});
  Future<List<Lead>> fetchLeads();

  /// `GET /leads.csv` as bytes (semicolon, UTF-8 BOM).
  Future<Uint8List> fetchCsv();
}

abstract class CheckinApi {
  /// `POST /checkin/scan {qrPayload | ticketNo}` (organiser only, idempotent).
  Future<CheckinResult> scan({String? qrPayload, String? ticketNo});

  /// `GET /checkin/stats`.
  Future<CheckinStats> fetchStats();
}

abstract class SharedWithApi {
  /// `GET /me/shared-with`.
  Future<List<SharedCompany>> fetchSharedWith();

  /// `GET /me/leads` — stands that scanned me and are waiting for an answer.
  ///
  /// Polled on open rather than relying on the push: notifications may be
  /// off, the hall may have no signal, and a request she never sees is a
  /// request that never gets answered.
  Future<List<LeadRequest>> fetchLeadRequests();
}

/// Reporting and blocking another attendee (2026-12-14).
///
/// No read of anything a subject could be shown: filing a report answers with
/// an id, blocking answers ok, and the only list is my own blocks.
abstract class SafetyApi {
  /// `POST /reports {subjectId, reason, note?, messageId?, questionId?}` → 201.
  Future<void> report({
    required String subjectId,
    required ReportReason reason,
    String? note,
    String? messageId,
    String? questionId,
  });

  /// `GET /me/blocks` — people I have blocked, never people who blocked me.
  Future<List<BlockedPerson>> fetchBlocks();

  /// `POST /me/blocks {accountId}` (idempotent; cancels anything open between us).
  Future<void> block(String accountId);

  /// `DELETE /me/blocks/{accountId}` (idempotent).
  Future<void> unblock(String accountId);
}
