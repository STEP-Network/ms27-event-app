part of 'mock_server.dart';

/// Phase-4 routes: ratings, live Q&A + polls, NPS, leads, check-in, shared-with.
/// Gates follow `docs/attendee-app.md` ("Engagement endpoints", "Leads and
/// consent", "Check-in") against the app's dev clock ([MockServer.clockMinutes]).
extension MockEngagementRoutes on MockServer {
  static final _qr = RegExp(r'^MS27\|([0-9A-Za-z]{4,8})\|([A-Za-z2-7]{16})$');

  Future<MockResponse> _engagementRoute(String key, List<String> seg, Map<String, Object?> body) async {
    switch (key) {
      // ---- ratings ----
      case 'GET me/ratings':
        return MockResponse(200, {'ratings': ratings.values.toList()});
      case 'PUT sessions/:id/rating':
        final s = _session(seg[1]);
        if (s == null) return MockServer._error(404, ApiErrorCodes.notFound);
        final stars = (body['stars'] as num?)?.toInt() ?? 0;
        if (stars < 1 || stars > 5) return MockServer._error(400, ApiErrorCodes.validationFailed, 'stars must be 1–5');
        final kind = agenda[s.id];
        if (kind == null || kind == AgendaKind.waitlisted) return MockServer._error(403, ApiErrorCodes.notInAgenda, 'Only sessions in your day can be rated');
        if (s.endsAt.isAfter(clockNow()) || _ratingWindowClosed()) return MockServer._error(409, ApiErrorCodes.ratingWindowClosed, 'Ratings are closed for this session');
        final now = DateTime.now().toUtc().toIso8601String();
        final row = {
          'sessionId': s.id,
          'stars': stars,
          'tags': ((body['tags'] as List?) ?? const []).cast<String>(),
          'comment': body['comment'],
          'anonymous': body['anonymous'] != false,
          'createdAt': ratings[s.id]?['createdAt'] ?? now,
          'updatedAt': now,
        };
        ratings[s.id] = row;
        return MockResponse(200, row);

      // ---- live Q&A + polls ----
      case 'GET sessions/:id/live':
        final s = _session(seg[1]);
        if (s == null) return MockServer._error(404, ApiErrorCodes.notFound);
        return MockResponse(200, _liveBody(s));
      case 'POST sessions/:id/questions':
        final s = _session(seg[1]);
        if (s == null) return MockServer._error(404, ApiErrorCodes.notFound);
        final text = ((body['body'] as String?) ?? '').trim();
        if (text.isEmpty) return MockServer._error(400, ApiErrorCodes.validationFailed, 'Type a question first');
        if (text.length > 200) return MockServer._error(400, ApiErrorCodes.questionTooLong, 'Keep it under 200 characters');
        if (!_isLive(s) && !s.qaEnabled) return MockServer._error(403, ApiErrorCodes.forbidden, 'Q&A is closed');
        final last = questionRate[s.id];
        final nowMs = DateTime.now().millisecondsSinceEpoch;
        if (last != null && nowMs - last < 20000) return MockServer._error(429, ApiErrorCodes.rateLimited, 'One question every 20 seconds');
        questionRate[s.id] = nowMs;
        final q = {
          'id': '${s.id}-q$nowMs',
          'body': text,
          'status': 'visible',
          'pinned': false,
          'voteCount': 0,
          'mine': true,
          'voted': false,
          'createdAt': DateTime.now().toUtc().toIso8601String(),
        };
        _questionsOf(s).add(q);
        return MockResponse(201, {'question': q, 'version': _bump(s.id)});
      case 'POST questions/:id/vote':
      case 'DELETE questions/:id/vote':
        final found = _question(seg[1]);
        if (found == null) return MockServer._error(404, ApiErrorCodes.notFound);
        final (sid, q) = found;
        if (q['mine'] == true) return MockServer._error(403, ApiErrorCodes.forbidden, 'You cannot vote for your own question');
        final up = key.startsWith('POST');
        final changed = up ? questionVotes.add(q['id']! as String) : questionVotes.remove(q['id']! as String);
        if (changed) q['voteCount'] = (q['voteCount']! as int) + (up ? 1 : -1);
        q['voted'] = up;
        return MockResponse(200, {'voteCount': q['voteCount'], 'voted': up, 'version': _bump(sid)});
      case 'POST polls/:id/vote':
        final s = sessions.where((x) => x.poll != null && _pollId(x) == seg[1]).firstOrNull;
        if (s == null) return MockServer._error(404, ApiErrorCodes.notFound);
        if (!_isLive(s)) return MockServer._error(409, ApiErrorCodes.conflict, 'The poll is closed');
        if (pollVotes.containsKey(seg[1])) return MockServer._error(409, ApiErrorCodes.alreadyVoted, 'You already voted');
        final option = body['optionId'] as String?;
        if (option == null || !_optionIds(s).contains(option)) return MockServer._error(400, ApiErrorCodes.validationFailed, 'Unknown option');
        pollVotes[seg[1]] = option;
        return MockResponse(200, {'poll': _pollBody(s), 'version': _bump(s.id)});

      // ---- nps ----
      case 'GET me/nps':
        return MockResponse(200, {'nps': nps});
      case 'PUT me/nps':
        final score = (body['score'] as num?)?.toInt();
        if (score == null || score < 0 || score > 10) return MockServer._error(400, ApiErrorCodes.validationFailed, 'score must be 0–10');
        nps = {'score': score, 'comment': body['comment'], 'updatedAt': DateTime.now().toUtc().toIso8601String()};
        return MockResponse(200, {'nps': nps});

      // ---- leads (exhibitor staff) ----
      case 'POST leads/scan':
        if (role != 'exhibitor_staff') return MockServer._error(403, ApiErrorCodes.forbidden, 'Leads are for exhibitor staff');
        final t = _ticketOf(body['qrPayload'] as String?);
        if (t == null) return MockServer._error(404, ApiErrorCodes.ticketNotFound, 'We could not find that ticket');
        final existing = leads.where((l) => l['ticketId'] == t.id).firstOrNull;
        final now = DateTime.now().toUtc().toIso8601String();
        if (existing != null) {
          if (body.containsKey('note')) existing['note'] = body['note'];
          if (body.containsKey('rating')) existing['rating'] = body['rating'];
          existing['updatedAt'] = now;
          return MockResponse(200, Map.of(existing));
        }
        // A scan asks; it shares nothing (2026-12-16). The row is created
        // pending and `sharedFields` stays null until she answers on her own
        // phone, which is `POST /me/leads/:id/decision` below.
        final lead = {
          'id': 'lead-${leads.length + 1}-${DateTime.now().millisecondsSinceEpoch}',
          'ticketId': t.id,
          'attendeeId': t.accountId,
          'decision': 'pending',
          'decidedAt': null,
          'consentGranted': false,
          'sharedFields': null,
          'companyName': _MockRoutes.mockCompany['name'],
          'note': body['note'],
          'rating': body['rating'],
          'scannedBy': MockServer.mockAccountId,
          'scannedAt': now,
          'updatedAt': now,
        };
        leads.insert(0, lead);
        // Only my own badge produces a prompt I can answer in this build.
        if (t.mine) {
          inbox.insert(
            0,
            InboxItem(
              id: 'inbox-lead-${lead['id']}',
              kind: InboxKind.lead,
              title: '${_MockRoutes.mockCompany['name']} would like your details',
              body: 'They scanned your badge at their stand. Tap to share your name, title, company and email — or say no.',
              deepLink: 'ms27://more/requests?lead=${lead['id']}',
              createdAt: DateTime.now(),
            ),
          );
        }
        return MockResponse(201, Map.of(lead));
      case 'GET leads':
        if (role != 'exhibitor_staff') return MockServer._error(403, ApiErrorCodes.forbidden);
        return MockResponse(200, {'leads': [for (final l in leads) Map.of(l)]});
      // Her side of the same table: the stands waiting for an answer.
      case 'GET me/leads':
        return MockResponse(200, {
          'leads': [
            for (final l in leads)
              if (l['decision'] == 'pending' && l['attendeeId'] == MockServer.mockAccountId)
                {
                  'id': l['id'],
                  'companyId': _MockRoutes.mockCompany['id'],
                  'companyName': l['companyName'] ?? _MockRoutes.mockCompany['name'],
                  'scannedAt': l['scannedAt'],
                  'willShare': {'name': profile.name, 'title': profile.title, 'company': profile.company, 'email': session?.email ?? 'ulrik@stepnetwork.dk'},
                },
          ],
        });
      case 'POST me/leads/:id/decision':
        final mine = leads.where((l) => l['id'] == seg[2] && l['attendeeId'] == MockServer.mockAccountId).firstOrNull;
        // A lead id must not be a way to release somebody else's address, so
        // "not mine" is a 404 here exactly as it is on the server.
        if (mine == null) return MockServer._error(404, ApiErrorCodes.notFound, 'Lead');
        final approve = body['approve'] == true;
        if (mine['decision'] != 'pending') {
          if ((mine['decision'] == 'approved') != approve) return MockServer._error(409, ApiErrorCodes.alreadyDecided, 'This scan has already been answered');
          return MockResponse(200, {'id': mine['id'], 'decision': mine['decision'], 'decidedAt': mine['decidedAt']});
        }
        final at = (body['decidedAt'] as String?) ?? DateTime.now().toUtc().toIso8601String();
        mine['decision'] = approve ? 'approved' : 'declined';
        mine['consentGranted'] = approve;
        mine['decidedAt'] = at;
        mine['updatedAt'] = at;
        if (approve) {
          mine['sharedFields'] = {'name': profile.name, 'title': profile.title, 'company': profile.company, 'email': session?.email ?? 'ulrik@stepnetwork.dk'};
          _recordSharedWith();
        }
        return MockResponse(200, {'id': mine['id'], 'decision': mine['decision'], 'decidedAt': at});
      case 'PATCH leads/:id':
        if (role != 'exhibitor_staff') return MockServer._error(403, ApiErrorCodes.forbidden);
        final lead = leads.where((l) => l['id'] == seg[1]).firstOrNull;
        if (lead == null) return MockServer._error(404, ApiErrorCodes.notFound);
        if (body.containsKey('note')) lead['note'] = body['note'];
        if (body.containsKey('rating')) lead['rating'] = body['rating'];
        lead['updatedAt'] = DateTime.now().toUtc().toIso8601String();
        return MockResponse(200, Map.of(lead));
      case 'GET leads.csv':
        if (role != 'exhibitor_staff') return MockServer._error(403, ApiErrorCodes.forbidden);
        return MockResponse(200, {'csv': leadsCsv()});

      // ---- check-in (organiser) ----
      case 'POST checkin/scan':
        if (role != 'organiser') return MockServer._error(403, ApiErrorCodes.forbidden, 'Door scan is for organisers');
        final t = _ticketOf(body['qrPayload'] as String?) ?? _ticketByNo(body['ticketNo'] as String?);
        if (t == null) return MockServer._error(404, ApiErrorCodes.ticketNotFound, 'We could not find that ticket');
        final already = checkedIn.containsKey(t.id);
        final at = checkedIn.putIfAbsent(t.id, DateTime.now);
        return MockResponse(200, {
          'ticket': {'firstName': t.firstName, 'lastName': t.lastName, 'company': t.company, 'ticketType': t.ticketType, 'photoUrl': t.photoUrl},
          'checkedIn': true,
          'alreadyCheckedIn': already,
          'checkedInAt': at.toUtc().toIso8601String(),
        });
      case 'GET checkin/stats':
        if (role != 'organiser') return MockServer._error(403, ApiErrorCodes.forbidden);
        return MockResponse(200, {'tickets': 1180, 'checkedIn': 412 + checkedIn.length, 'bound': 864});

      // ---- shared with ----
      case 'GET me/shared-with':
        return MockResponse(200, {'companies': [for (final c in sharedWith) Map.of(c)]});

      // ---- report and block (2026-12-14) ----
      // The answers carry nothing a subject could be shown: an id, or ok.
      case 'POST reports':
        final subjectId = (body['subjectId'] as String?) ?? '';
        if (subjectId.isEmpty || subjectId == MockServer.mockAccountId) return MockServer._error(400, ApiErrorCodes.validationFailed);
        if (_person(subjectId) == null) return MockServer._error(404, 'not_found');
        reportsFiled.add(Map.of(body));
        return MockResponse(201, {'id': 'report-${reportsFiled.length}'});
      case 'GET me/blocks':
        return MockResponse(200, {
          'blocked': [
            for (final id in blockedIds)
              if (_person(id) case final p?)
                {'accountId': p.id, 'displayName': p.name, 'company': p.company, 'blockedAt': clockNow().toUtc().toIso8601String()},
          ],
        });
      case 'POST me/blocks':
        final id = (body['accountId'] as String?) ?? '';
        if (id.isEmpty || id == MockServer.mockAccountId) return MockServer._error(400, ApiErrorCodes.validationFailed);
        if (_person(id) == null) return MockServer._error(404, 'not_found');
        if (!blockedIds.contains(id)) blockedIds.add(id);
        // A block means no contact: whatever the two had arranged goes, the
        // same way the server cancels it.
        for (final m in meetings) {
          if (m.isOpen && m.otherOf(MockServer.mockAccountId) == id) m.status = MeetingStatus.cancelled;
        }
        return const MockResponse(200, {'ok': true});
      case 'DELETE me/blocks/:id':
        blockedIds.remove(seg[2]);
        return const MockResponse(200, {'ok': true});
    }
    return MockServer._error(404, 'not_found', 'No mock route for $key');
  }

  // ---- helpers ----

  Session? _session(String id) => sessions.where((x) => x.id == id).firstOrNull;

  bool _isLive(Session s) {
    final now = clockNow();
    return !s.startsAt.isAfter(now) && now.isBefore(s.endsAt);
  }

  bool _ratingWindowClosed() {
    final closes = DateTime.tryParse((docs['event_config']?['ratingWindowClosesAt'] as String?) ?? '');
    return closes != null && clockNow().isAfter(closes);
  }

  int _bump(String sessionId) => liveVersion[sessionId] = (liveVersion[sessionId] ?? 0) + 1;

  /// Prototype `getQA`: three seeded questions per session, by votes.
  List<Map<String, Object?>> _questionsOf(Session s) => questions.putIfAbsent(s.id, () {
    final first = s.speakerName.split(' ').first;
    Map<String, Object?> q(String id, String body, int votes, String? author) => {
      'id': '${s.id}$id',
      'body': body,
      'status': 'visible',
      'pinned': false,
      'voteCount': votes,
      'mine': false,
      'voted': false,
      'author': ?author,
      'createdAt': DateTime.now().subtract(Duration(minutes: votes)).toUtc().toIso8601String(),
    };
    return [
      q('q1', 'What should a Danish media owner do differently on Monday after this?', 14, null),
      q('q2', '${s.speakerAnnounced ? first : 'Panel'}, which metric would you stop using tomorrow?', 9, 'Mette H.'),
      q('q3', 'Any examples from the Nordic market?', 5, null),
    ];
  });

  (String, Map<String, Object?>)? _question(String id) {
    for (final e in questions.entries) {
      final q = e.value.where((x) => x['id'] == id).firstOrNull;
      if (q != null) return (e.key, q);
    }
    return null;
  }

  static String _pollId(Session s) => 'poll-${s.id}';
  static List<String> _optionIds(Session s) => [for (var i = 0; i < s.poll!.options.length; i++) 'o${i + 1}'];

  Map<String, Object?> _pollBody(Session s) {
    final p = s.poll!;
    final open = _isLive(s);
    final mine = pollVotes[_pollId(s)];
    final ids = _optionIds(s);
    final counts = [for (var i = 0; i < ids.length; i++) p.votes[i] + (mine == ids[i] ? 1 : 0)];
    final showResults = mine != null || !open;
    return {
      'id': _pollId(s),
      'question': {'en': p.question, 'da': p.question},
      'options': [for (var i = 0; i < ids.length; i++) {'id': ids[i], 'label': {'en': p.options[i], 'da': p.options[i]}}],
      'status': open ? 'open' : 'closed',
      'resultsVisible': 'live',
      'myVote': mine,
      'results': showResults ? [for (var i = 0; i < ids.length; i++) {'optionId': ids[i], 'count': counts[i]}] : null,
      'total': showResults ? counts.fold<int>(0, (a, b) => a + b) : null,
      'openedAt': s.startsAt.toUtc().toIso8601String(),
      'closedAt': open ? null : s.endsAt.toUtc().toIso8601String(),
    };
  }

  Map<String, Object?> _liveBody(Session s) {
    final qs = [..._questionsOf(s)]..sort((a, b) {
      final pin = (b['pinned'] == true ? 1 : 0) - (a['pinned'] == true ? 1 : 0);
      if (pin != 0) return pin;
      return (b['voteCount']! as int).compareTo(a['voteCount']! as int);
    });
    return {
      'sessionId': s.id,
      'version': liveVersion[s.id] ?? 0,
      'isLive': _isLive(s),
      'qaEnabled': s.qaEnabled,
      'questions': [for (final q in qs) {...q, 'voted': questionVotes.contains(q['id'])}],
      'polls': [if (s.poll != null) _pollBody(s)],
    };
  }

  /// A pending request from the demo stand, for the scripted run-through.
  ///
  /// Creates the row the same way a real scan does — pending, no fields —
  /// so the scripted demo walks the path a real attendee walks rather than
  /// announcing a share that never happened.
  String scriptedLead() {
    final now = DateTime.now().toUtc().toIso8601String();
    final id = 'lead-scripted';
    if (!leads.any((l) => l['id'] == id)) {
      leads.insert(0, {
        'id': id,
        'ticketId': 'ticket-ulrik',
        'attendeeId': MockServer.mockAccountId,
        'decision': 'pending',
        'decidedAt': null,
        'consentGranted': false,
        'sharedFields': null,
        'companyName': _MockRoutes.mockCompany['name'],
        'note': null,
        'rating': null,
        'scannedBy': null,
        'scannedAt': now,
        'updatedAt': now,
      });
    }
    return id;
  }

  /// Sample check-in QR for a seeded person (dev "tap to simulate" lists).
  String sampleQrFor(Person p) => 'MS27|${(0x1000 + people.indexOf(p)).toRadixString(16).padLeft(5, '0')}|MOCKMOCKMOCKMOCK';

  /// The ticket behind a check-in QR: my own (consented), or a seeded person
  /// whose consent alternates so both lead states can be exercised.
  _MockTicket? _ticketOf(String? qr) {
    if (qr == null) return null;
    final m = _qr.firstMatch(qr.trim());
    if (m == null) return null;
    if (qr.trim() == MockServer.mockQrPayload) {
      final parts = profile.name.split(' ');
      return _MockTicket(
        id: _ticketId(m.group(1)!),
        accountId: MockServer.mockAccountId,
        firstName: parts.first,
        lastName: parts.skip(1).join(' '),
        company: profile.company,
        title: profile.title,
        email: session?.email ?? 'ulrik@stepnetwork.dk',
        photoUrl: profile.photoUrl,
        consent: true,
        mine: true,
      );
    }
    final n = int.tryParse(m.group(1)!, radix: 16);
    if (n == null || n < 0x1000 || n >= 0x1000 + people.length) return null;
    return _ticketFor(people[n - 0x1000], _ticketId(m.group(1)!), n);
  }

  /// A uuid-shaped ticket id whose first 8 hex chars are the QR short id, so
  /// the app's `MS27-<8 hex>` reference reads like the real one.
  static String _ticketId(String shortId) => '${shortId.toLowerCase().padLeft(8, '0')}-0000-4000-8000-000000000000';

  _MockTicket? _ticketByNo(String? no) {
    final v = no?.trim().toLowerCase().replaceAll('ms27-', '');
    if (v == null || v.isEmpty) return null;
    final n = int.tryParse(v, radix: 16);
    if (n == null || n < 0x1000 || n >= 0x1000 + people.length) return null;
    return _ticketFor(people[n - 0x1000], _ticketId(v), n);
  }

  _MockTicket _ticketFor(Person p, String id, int n) => _MockTicket(
    id: id,
    accountId: p.id,
    firstName: p.firstName,
    lastName: p.name.split(' ').skip(1).join(' '),
    company: p.companyLabel,
    title: p.title ?? p.role.split(',').first,
    email: _emailOf(p),
    photoUrl: p.photoUrl,
    consent: n % 3 != 0,
    mine: false,
  );

  /// First consented scan of my ticket: "Shared with" gains the stand and the
  /// inbox gets the prototype's lead note.
  void _recordSharedWith() {
    if (sharedWith.any((c) => c['id'] == _MockRoutes.mockCompany['id'])) return;
    sharedWith.add({..._MockRoutes.mockCompany, 'sharedAt': DateTime.now().toUtc().toIso8601String()});
  }

  /// `GET /leads.csv` body like the API's (`domain/csvOut.ts`: semicolon,
  /// UTF-8 BOM, CRLF, formula-prefix escaping).
  String leadsCsv() {
    String cell(Object? v) {
      var s = (v ?? '').toString();
      if (s.isNotEmpty && '=+-@'.contains(s[0])) s = "'$s";
      return '"${s.replaceAll('"', '""')}"';
    }
    final rows = [
      ['scannedAt', 'consent', 'name', 'title', 'company', 'email', 'rating', 'note'],
      for (final l in leads)
        [
          l['scannedAt'],
          l['consentGranted'] == true ? 'yes' : 'no',
          (l['sharedFields'] as Map?)?['name'],
          (l['sharedFields'] as Map?)?['title'],
          (l['sharedFields'] as Map?)?['company'],
          (l['sharedFields'] as Map?)?['email'],
          l['rating'],
          l['note'],
        ],
    ];
    return '﻿${rows.map((r) => r.map(cell).join(';')).join('\r\n')}\r\n';
  }
}

class _MockTicket {
  const _MockTicket({
    required this.id,
    required this.accountId,
    required this.firstName,
    required this.lastName,
    required this.company,
    required this.title,
    required this.email,
    required this.photoUrl,
    required this.consent,
    required this.mine,
  });

  final String id;
  final String accountId;
  final String firstName;
  final String lastName;
  final String company;
  final String title;
  final String email;
  final String? photoUrl;
  final bool consent;
  final bool mine;

  String get ticketType => 'Attendee';

  Map<String, Object?> get shared => {'name': '$firstName $lastName'.trim(), 'title': title.isEmpty ? null : title, 'company': company.isEmpty ? null : company, 'email': email};
}
