import 'event_lists.dart';

/// Phase-4 shapes from `docs/attendee-api.openapi.json` (1.0.0-phase4): ratings,
/// live Q&A + polls, NPS, leads, check-in, "shared with". Plain immutable
/// classes; nothing here is persisted except [Rating] and [Lead] (as JSON).

/// `Rating` (`GET /me/ratings`, `PUT /sessions/:id/rating`). [pending] is local:
/// true while the write sits in the outbox.
class Rating {
  const Rating({
    required this.sessionId,
    required this.stars,
    this.tags = const [],
    this.comment = '',
    this.anonymous = true,
    this.pending = false,
    this.updatedAt,
  });

  factory Rating.fromApiJson(Map<String, Object?> j) => Rating(
    sessionId: j['sessionId']! as String,
    stars: (j['stars'] as num?)?.toInt() ?? 0,
    tags: ((j['tags'] as List?) ?? const []).cast<String>(),
    comment: (j['comment'] as String?) ?? '',
    anonymous: j['anonymous'] != false,
    updatedAt: DateTime.tryParse((j['updatedAt'] as String?) ?? ''),
  );

  final String sessionId;
  final int stars;
  final List<String> tags;
  final String comment;
  final bool anonymous;
  final bool pending;
  final DateTime? updatedAt;

  /// `RatingPutBody`.
  Map<String, Object?> toPutBody() => {
    'stars': stars,
    'tags': tags,
    'comment': comment.trim().isEmpty ? null : comment.trim(),
    'anonymous': anonymous,
  };

  Map<String, Object?> toApiJson() => {
    'sessionId': sessionId,
    ...toPutBody(),
    'createdAt': (updatedAt ?? DateTime.now()).toUtc().toIso8601String(),
    'updatedAt': (updatedAt ?? DateTime.now()).toUtc().toIso8601String(),
  };

  Rating copyWith({int? stars, List<String>? tags, String? comment, bool? anonymous, bool? pending, DateTime? updatedAt}) => Rating(
    sessionId: sessionId,
    stars: stars ?? this.stars,
    tags: tags ?? this.tags,
    comment: comment ?? this.comment,
    anonymous: anonymous ?? this.anonymous,
    pending: pending ?? this.pending,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

/// `LiveQuestion`. [author] is not in the contract (the API never names
/// authors); the mock fills it so the prototype's bylines survive.
class LiveQuestion {
  const LiveQuestion({
    required this.id,
    required this.body,
    this.status = 'visible',
    this.pinned = false,
    this.voteCount = 0,
    this.mine = false,
    this.voted = false,
    this.author,
    this.createdAt,
  });

  factory LiveQuestion.fromJson(Map<String, Object?> j) => LiveQuestion(
    id: j['id']! as String,
    body: (j['body'] as String?) ?? '',
    status: (j['status'] as String?) ?? 'visible',
    pinned: j['pinned'] == true,
    voteCount: (j['voteCount'] as num?)?.toInt() ?? 0,
    mine: j['mine'] == true,
    voted: j['voted'] == true,
    author: j['author'] as String?,
    createdAt: DateTime.tryParse((j['createdAt'] as String?) ?? ''),
  );

  final String id;
  final String body;
  final String status;
  final bool pinned;
  final int voteCount;
  final bool mine;
  final bool voted;
  final String? author;
  final DateTime? createdAt;

  bool get answered => status == 'answered';

  LiveQuestion copyWith({int? voteCount, bool? voted}) => LiveQuestion(
    id: id,
    body: body,
    status: status,
    pinned: pinned,
    voteCount: voteCount ?? this.voteCount,
    mine: mine,
    voted: voted ?? this.voted,
    author: author,
    createdAt: createdAt,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'body': body,
    'status': status,
    'pinned': pinned,
    'voteCount': voteCount,
    'mine': mine,
    'voted': voted,
    'author': ?author,
    'createdAt': (createdAt ?? DateTime.now()).toUtc().toIso8601String(),
  };
}

class PollOption {
  const PollOption({required this.id, required this.label});
  final String id;
  final String label;
}

/// `LivePoll`. [results] is null while the server withholds tallies
/// (`resultsVisible` rules); [myVote] is the option id I chose.
class LivePoll {
  const LivePoll({
    required this.id,
    required this.question,
    required this.options,
    this.status = 'open',
    this.resultsVisible = 'live',
    this.myVote,
    this.results,
    this.total,
  });

  factory LivePoll.fromJson(Map<String, Object?> j, {String locale = 'en'}) => LivePoll(
    id: j['id']! as String,
    question: localized(j['question'], locale),
    options: [
      for (final o in (j['options'] as List?) ?? const [])
        PollOption(id: (o as Map)['id'] as String, label: localized(o['label'], locale)),
    ],
    status: (j['status'] as String?) ?? 'open',
    resultsVisible: (j['resultsVisible'] as String?) ?? 'live',
    myVote: j['myVote'] as String?,
    results: j['results'] == null ? null : {for (final r in j['results']! as List) (r as Map)['optionId'] as String: ((r['count'] as num?)?.toInt() ?? 0)},
    total: (j['total'] as num?)?.toInt(),
  );

  final String id;
  final String question;
  final List<PollOption> options;
  final String status;
  final String resultsVisible;
  final String? myVote;
  final Map<String, int>? results;
  final int? total;

  bool get isOpen => status == 'open';
  bool get voted => myVote != null;
}

/// `GET /sessions/:id/live` with the response ETag kept for `If-None-Match`.
class SessionLive {
  const SessionLive({
    required this.sessionId,
    this.version = 0,
    this.isLive = false,
    this.qaEnabled = false,
    this.questions = const [],
    this.polls = const [],
    this.etag,
  });

  factory SessionLive.fromJson(Map<String, Object?> j, {String? etag, String locale = 'en'}) => SessionLive(
    sessionId: (j['sessionId'] as String?) ?? '',
    version: (j['version'] as num?)?.toInt() ?? 0,
    isLive: j['isLive'] == true,
    qaEnabled: j['qaEnabled'] == true,
    questions: [for (final q in (j['questions'] as List?) ?? const []) LiveQuestion.fromJson((q as Map).cast<String, Object?>())],
    polls: [for (final p in (j['polls'] as List?) ?? const []) LivePoll.fromJson((p as Map).cast<String, Object?>(), locale: locale)],
    etag: etag,
  );

  final String sessionId;
  final int version;
  final bool isLive;
  final bool qaEnabled;
  final List<LiveQuestion> questions;
  final List<LivePoll> polls;
  final String? etag;

  SessionLive copyWith({List<LiveQuestion>? questions, List<LivePoll>? polls, int? version}) => SessionLive(
    sessionId: sessionId,
    version: version ?? this.version,
    isLive: isLive,
    qaEnabled: qaEnabled,
    questions: questions ?? this.questions,
    polls: polls ?? this.polls,
    etag: etag,
  );
}

/// `Nps` (null until answered).
class NpsAnswer {
  const NpsAnswer({required this.score, this.comment = '', this.updatedAt});

  factory NpsAnswer.fromJson(Map<String, Object?> j) => NpsAnswer(
    score: (j['score'] as num?)?.toInt() ?? 0,
    comment: (j['comment'] as String?) ?? '',
    updatedAt: DateTime.tryParse((j['updatedAt'] as String?) ?? ''),
  );

  final int score;
  final String comment;
  final DateTime? updatedAt;

  Map<String, Object?> toPutBody() => {'score': score, 'comment': comment.trim().isEmpty ? null : comment.trim()};

  Map<String, Object?> toJson() => {...toPutBody(), 'updatedAt': (updatedAt ?? DateTime.now()).toUtc().toIso8601String()};
}
