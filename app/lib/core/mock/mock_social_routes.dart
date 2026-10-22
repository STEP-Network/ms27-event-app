part of 'mock_server.dart';

/// Phase-3 routes: directory, recommendations, meetings + tables, chat,
/// contacts, inbox, push-opened. Status codes and error codes follow
/// `docs/attendee-app.md` ("Meetings and tables", "Chat", "Contacts").
extension _MockSocialRoutes on MockServer {
  Future<MockResponse> _socialRoute(String key, List<String> seg, Map<String, Object?> body, Map<String, String> query) async {
    switch (key) {
      // ---- directory ----
      case 'GET directory':
        final q = (query['q'] ?? '').trim().toLowerCase();
        final group = query['group'];
        return MockResponse(200, {
          'people': [
            for (final p in people)
              if ((group == null || group.isEmpty || group == 'all' || p.group == group) && (q.isEmpty || '${p.name} ${p.role}'.toLowerCase().contains(q))) p.toApiJson(),
          ],
          'nextCursor': null,
        });
      case 'GET directory/:id':
        final p = _person(seg[1]);
        if (p == null) return MockServer._error(404, 'not_found');
        final m = _openMeetingWith(p.id);
        return MockResponse(200, {
          'person': p.toApiJson(),
          'meeting': m == null ? null : {'id': m.id, 'status': m.status.apiName, 'startsAt': Meeting.startsAtIsoFor(m.startMin), 'role': _roleOf(m)},
          'isContact': contacts.containsKey(p.id),
        });
      case 'GET recommendations/people':
        final exclude = {...contacts.keys, for (final m in meetings) if (m.isOpen) m.otherOf(MockServer.mockAccountId)};
        final ranked = rankPeople(
          people: people,
          myInterests: profile.interests.toSet(),
          mySessionIds: agenda.keys.toSet(),
          myWorkType: profile.workType,
          myId: MockServer.mockAccountId,
          excludeIds: exclude,
        );
        return MockResponse(200, {
          'people': [
            for (final r in ranked)
              {
                'person': r.person!.toApiJson(),
                'score': r.score,
                'reasons': [
                  if (r.sharedInterests.isNotEmpty) {'kind': 'interests', 'slugs': r.sharedInterests},
                  if (r.sharedSessions > 0) {'kind': 'sessions', 'count': r.sharedSessions},
                  if (r.complementaryWorkType != null) {'kind': 'role', 'theirs': r.complementaryWorkType},
                ],
              },
          ],
        });

      // ---- meetings ----
      case 'GET meetings':
        return MockResponse(200, {'meetings': [for (final m in meetings) _meetingJson(m)]});
      case 'GET meetings/availability':
        final p = _person(query['with'] ?? '');
        if (p == null) return MockServer._error(404, 'not_found');
        final hours = _meetingHours();
        return MockResponse(200, {
          'window': {'eventDate': '${EventDate.year}-01-${EventDate.day}', 'from': hhmm(hours.$1), 'to': hhmm(hours.$2), 'stepMin': hours.$3},
          'durationMin': meetingDurationMinutes,
          'slots': [
            for (final s in _suggestedSlots())
              {
                'startsAt': Meeting.startsAtIsoFor(s),
                'endsAt': Meeting.startsAtIsoFor(s + meetingDurationMinutes),
                'busyForMe': _busyForMe(s, exceptPerson: p.id),
                'busyForThem': p.busyMinutes.any((b) => overlapsMinutes(s, s + meetingDurationMinutes, b, b + meetingDurationMinutes)),
              },
          ],
        });
      case 'GET meeting-locations':
        return MockResponse(200, {'locations': [for (final l in locations) l.toApiJson()]});
      case 'GET meeting-locations/availability':
        final startsAt = DateTime.tryParse(query['startsAt'] ?? '');
        if (startsAt == null) return MockServer._error(400, ApiErrorCodes.validationFailed, 'startsAt required');
        final start = EventDate.minutesOfDay(startsAt);
        return MockResponse(200, {
          'startsAt': query['startsAt'],
          'endsAt': Meeting.startsAtIsoFor(start + meetingDurationMinutes),
          'locations': [
            for (final l in locations) {'id': l.id, 'tableCount': l.tables, 'freeTables': tablesFree(l, start)},
          ],
        });
      case 'POST meetings':
        return _requestMeeting(body);
      case 'POST meetings/:id/accept':
      case 'POST meetings/:id/decline':
      case 'POST meetings/:id/cancel':
      case 'POST meetings/:id/propose':
        return _transition(seg[1], seg[2], body);

      // ---- chat ----
      case 'GET meetings/:id/messages':
        final m = _mine(seg[1]);
        if (m == null) return MockServer._error(404, 'not_found');
        final after = DateTime.tryParse(query['after'] ?? '');
        return MockResponse(200, {
          'messages': [
            for (final x in messages)
              if (x['meetingId'] == m.id && (after == null || DateTime.parse(x['createdAt']! as String).isAfter(after))) x,
          ],
        });
      case 'POST meetings/:id/messages':
        final m = _mine(seg[1]);
        if (m == null) return MockServer._error(404, 'not_found');
        if (m.status != MeetingStatus.accepted) return MockServer._error(403, ApiErrorCodes.chatNotAllowed, 'Chat opens once the meeting is accepted');
        final text = ((body['body'] as String?) ?? '').trim();
        if (text.isEmpty || text.length > 500) return MockServer._error(400, ApiErrorCodes.validationFailed, 'Message is empty or too long');
        final msg = _message(m.id, MockServer.mockAccountId, text, (body['kind'] as String?) ?? 'text');
        messages.add(msg);
        scheduleReply(m, text);
        return MockResponse(201, msg);
      case 'POST meetings/:id/messages/read':
        final m = _mine(seg[1]);
        if (m == null) return MockServer._error(404, 'not_found');
        var marked = 0;
        final now = DateTime.now().toUtc().toIso8601String();
        for (final x in messages) {
          if (x['meetingId'] == m.id && x['senderId'] != MockServer.mockAccountId && x['readAt'] == null) {
            x['readAt'] = now;
            marked++;
          }
        }
        return MockResponse(200, {'marked': marked});

      // ---- contacts ----
      case 'GET contacts':
        return MockResponse(200, {'contacts': [for (final c in contacts.values) c.toApiJson()]});
      case 'POST contacts/scan':
        final raw = ((body['contactCode'] as String?) ?? '').trim();
        final code = raw.startsWith('ms27://c/') ? raw.substring('ms27://c/'.length) : raw;
        if (code == MockServer.mockContactCode) return MockServer._error(409, ApiErrorCodes.conflict, "That's your own code");
        final p = people.where((x) => contactCodeOf(x) == code.toUpperCase()).firstOrNull;
        if (p == null) return MockServer._error(404, 'not_found', 'No attendee has that code');
        final existing = contacts[p.id];
        if (existing != null) return MockResponse(200, existing.toApiJson());
        final c = Contact(person: p.copyWith(email: _emailOf(p)), metAt: DateTime.now());
        contacts[p.id] = c;
        return MockResponse(201, c.toApiJson());
      case 'PUT contacts/:id':
        final p = _person(seg[1]);
        if (p == null) return MockServer._error(404, 'not_found');
        final c = (contacts[p.id] ?? Contact(person: p.copyWith(email: _emailOf(p)), metAt: DateTime.now(), source: 'profile')).copyWith(note: body['note'] as String?);
        contacts[p.id] = c;
        return MockResponse(200, c.toApiJson());
      case 'DELETE contacts/:id':
        contacts.remove(seg[1]);
        return const MockResponse(200, {'ok': true});
      case 'GET contacts.vcf':
        return MockResponse(200, {'vcf': vcf()});

      // ---- inbox + pushes ----
      case 'GET inbox':
        return MockResponse(200, {'items': [for (final i in inbox) i.toApiJson()], 'unreadCount': inbox.where((i) => !i.read).length, 'nextCursor': null});
      case 'POST inbox/read':
        final ids = ((body['ids'] as List?) ?? const []).cast<String>();
        final all = body['all'] == true || ids.isEmpty;
        var marked = 0;
        for (var i = 0; i < inbox.length; i++) {
          if ((all || ids.contains(inbox[i].id)) && !inbox[i].read) {
            inbox[i] = inbox[i].copyWith(read: true);
            marked++;
          }
        }
        return MockResponse(200, {'marked': marked});
      case 'POST pushes/:id/opened':
        return const MockResponse(200, {'ok': true});
    }
    return MockServer._error(404, 'not_found', 'No mock route for $key');
  }

  // ---- meetings helpers ----

  MockResponse _requestMeeting(Map<String, Object?> body) {
    final p = _person((body['recipientId'] as String?) ?? '');
    if (p == null) return MockServer._error(404, 'not_found', 'Recipient not found');
    final startsAt = DateTime.tryParse((body['startsAt'] as String?) ?? '');
    final loc = _location(body['locationId'] as String?);
    if (startsAt == null || loc == null) return MockServer._error(400, ApiErrorCodes.validationFailed, 'startsAt and locationId are required');
    final start = EventDate.minutesOfDay(startsAt);
    final hours = _meetingHours();
    if (start < hours.$1 || start > hours.$2 || (start - hours.$1) % hours.$3 != 0) {
      return MockServer._error(400, ApiErrorCodes.validationFailed, 'Pick a time between ${hhmm(hours.$1)} and ${hhmm(hours.$2)}', {'path': 'startsAt'});
    }
    final open = _openMeetingWith(p.id);
    if (open != null) return MockServer._error(409, ApiErrorCodes.pairHasOpenMeeting, 'You already have a meeting with ${p.firstName}', {'meetingId': open.id});
    final free = tablesFree(loc, start);
    if (free <= 0) return MockServer._error(409, ApiErrorCodes.tableUnavailable, 'No table left at ${loc.shortLabel} then');
    final m = MockMeeting(
      id: 'mt-${p.id}-${DateTime.now().millisecondsSinceEpoch}',
      requesterId: MockServer.mockAccountId,
      recipientId: p.id,
      status: MeetingStatus.pending,
      startMin: start,
      locationId: loc.id,
      tableNo: loc.tables - free + 1,
      note: ((body['note'] as String?) ?? '').trim(),
    );
    meetings.add(m);
    scheduleAccept(m.id, const Duration(seconds: 5));
    return MockResponse(201, _meetingJson(m));
  }

  MockResponse _transition(String id, String action, Map<String, Object?> body) {
    final m = _mine(id);
    if (m == null) return MockServer._error(404, 'not_found');
    const me = MockServer.mockAccountId;
    switch (action) {
      case 'accept':
      case 'decline':
        if (m.recipientId != me) return MockServer._error(403, ApiErrorCodes.forbidden, 'Only the recipient can $action');
        if (m.status != MeetingStatus.pending) return MockServer._error(409, ApiErrorCodes.conflict, 'Meeting is ${m.status.apiName}');
        m.status = action == 'accept' ? MeetingStatus.accepted : MeetingStatus.declined;
      case 'cancel':
        if (!m.isOpen) return MockServer._error(409, ApiErrorCodes.conflict, 'Meeting is ${m.status.apiName}');
        m.status = MeetingStatus.cancelled;
      case 'propose':
        if (!m.isOpen) return MockServer._error(409, ApiErrorCodes.conflict, 'Meeting is ${m.status.apiName}');
        final startsAt = DateTime.tryParse((body['startsAt'] as String?) ?? '');
        final loc = _location(body['locationId'] as String?);
        if (startsAt == null || loc == null) return MockServer._error(400, ApiErrorCodes.validationFailed, 'startsAt and locationId are required');
        final start = EventDate.minutesOfDay(startsAt);
        if (tablesFree(loc, start) <= 0) return MockServer._error(409, ApiErrorCodes.tableUnavailable, 'No table left at ${loc.shortLabel} then');
        m.history.add({'startsAt': Meeting.startsAtIsoFor(m.startMin), 'locationId': m.locationId, 'proposedBy': m.requesterId});
        final wasTheirs = m.requesterId != me;
        final other = m.otherOf(me);
        m
          ..requesterId = me
          ..recipientId = other
          ..status = MeetingStatus.pending
          ..startMin = start
          ..locationId = loc.id;
        scheduleAccept(m.id, Duration(milliseconds: wasTheirs ? 2500 : 5000));
    }
    return MockResponse(200, _meetingJson(m));
  }

  /// Prototype `tablesFree`: lounge B is full at 12:30; otherwise a wobble from
  /// the time so the numbers vary per slot.
  int tablesFree(MeetingLocation l, int startMin) {
    if (locations.length > 1 && l.id == locations[1].id && startMin == MockServer._mins('12:30')) return 0;
    return max(0, l.tables - 3 - ((startMin ~/ 5 + l.tables) % 6));
  }

  List<int> _suggestedSlots() {
    final raw = docs['event_config']?['suggestedSlots'] as List?;
    return raw == null || raw.isEmpty ? lists.meetingSlots : [for (final s in raw) MockServer._mins(s as String)];
  }

  (int, int, int) _meetingHours() {
    final h = (docs['event_config']?['meetingHours'] as Map?)?.cast<String, Object?>();
    return (MockServer._mins((h?['from'] as String?) ?? '08:00'), MockServer._mins((h?['to'] as String?) ?? '18:30'), (h?['stepMin'] as num?)?.toInt() ?? 5);
  }

  bool _busyForMe(int start, {String? exceptPerson}) {
    final end = start + meetingDurationMinutes;
    for (final e in agenda.entries) {
      if (e.value == AgendaKind.waitlisted) continue;
      final s = sessions.where((x) => x.id == e.key).firstOrNull;
      if (s != null && overlaps(EventDate.at(start), EventDate.at(end), s.startsAt, s.endsAt)) return true;
    }
    return meetings.any((m) => m.status == MeetingStatus.accepted && m.otherOf(MockServer.mockAccountId) != exceptPerson && overlapsMinutes(start, end, m.startMin, m.startMin + meetingDurationMinutes));
  }

  MockMeeting? _mine(String id) => meetings.where((m) => m.id == id && m.involves(MockServer.mockAccountId)).firstOrNull;

  MockMeeting? _openMeetingWith(String personId) => meetings.where((m) => m.isOpen && m.involves(personId)).firstOrNull;

  String _roleOf(MockMeeting m) => m.requesterId == MockServer.mockAccountId ? 'requester' : 'recipient';

  Map<String, Object?> _meetingJson(MockMeeting m) {
    final other = _person(m.otherOf(MockServer.mockAccountId));
    final unread = messages.where((x) => x['meetingId'] == m.id && x['senderId'] != MockServer.mockAccountId && x['readAt'] == null).length;
    return {
      'id': m.id,
      'status': m.status.apiName,
      'startsAt': Meeting.startsAtIsoFor(m.startMin),
      'endsAt': Meeting.startsAtIsoFor(m.startMin + meetingDurationMinutes),
      'durationMin': meetingDurationMinutes,
      'location': _location(m.locationId)?.toApiJson(),
      'tableNo': m.tableNo,
      'note': m.note.isEmpty ? null : m.note,
      'requesterId': m.requesterId,
      'recipientId': m.recipientId,
      'role': _roleOf(m),
      'otherParty': other?.toApiJson(),
      'lastProposedBy': m.requesterId,
      'proposalHistory': m.history,
      'declineReason': null,
      'respondedAt': null,
      'unreadCount': unread,
      'createdAt': m.createdAt.toUtc().toIso8601String(),
      'updatedAt': DateTime.now().toUtc().toIso8601String(),
    };
  }

  Map<String, Object?> _message(String meetingId, String senderId, String body, String kind) => {
    'id': 'msg-${DateTime.now().microsecondsSinceEpoch}',
    'meetingId': meetingId,
    'senderId': senderId,
    'kind': kind == 'quick' ? 'quick' : 'text',
    'body': body,
    'createdAt': DateTime.now().toUtc().toIso8601String(),
    'readAt': null,
  };

  // ---- people helpers ----

  Person? _person(String id) => people.where((p) => p.id == id).firstOrNull;
  MeetingLocation? _location(String? id) => locations.where((l) => l.id == id).firstOrNull;

  String _emailOf(Person p) => '${p.firstName.toLowerCase().replaceAll(RegExp('[^a-z]'), '')}@${p.companyLabel.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '')}.example';

  /// `GET /contacts.vcf` body built like the API's (`domain/vcard`).
  String vcf() => buildVcf([
    for (final c in contacts.values)
      VcardContact(name: c.person.name, title: c.person.title, company: c.person.company, email: c.person.email, photoUrl: c.person.photoUrl, note: c.note),
  ]);
}
