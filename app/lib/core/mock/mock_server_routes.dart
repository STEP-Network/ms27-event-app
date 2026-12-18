part of 'mock_server.dart';

/// Route handlers, split from the server state. Each returns the status + body
/// shape of `docs/attendee-api.openapi.json`.
extension _MockRoutes on MockServer {
  Future<MockResponse> _route(String key, List<String> seg, Map<String, Object?> body) async {
    switch (key) {
      // ---- auth (plan C3) ----
      case 'POST auth/start':
      case 'POST auth/staff/request-code':
        final email = _email(body);
        if (email == null) return MockServer._error(400, ApiErrorCodes.validationFailed, 'Enter a valid email');
        codesIssued.add(email);
        codeAttempts[email] = 0;
        return const MockResponse(202, {'accepted': true});
      case 'POST auth/verify':
      case 'POST auth/staff/verify':
        final staff = key.contains('staff');
        final email = _email(body);
        if (email == null) return MockServer._error(400, ApiErrorCodes.validationFailed, 'Enter a valid email');
        final attempts = codeAttempts[email] ?? 0;
        if (attempts >= 5) return MockServer._error(429, ApiErrorCodes.rateLimited, 'Too many attempts. Request a new code.');
        if (body['code'] != MockServer.validCode) {
          codeAttempts[email] = attempts + 1;
          return MockServer._error(400, ApiErrorCodes.invalidCode, 'That code is not right');
        }
        return _bind(email, staff: staff);
      case 'POST auth/bind-qr':
        final qr = (body['qr'] as String?)?.trim() ?? '';
        if (qr == alreadyBoundQr) {
          // Like the server: the code is already on its way to the ticket email.
          codesIssued.add(alreadyBoundEmail);
          codeAttempts[alreadyBoundEmail] = 0;
          return MockServer._error(409, ApiErrorCodes.rebindVerificationRequired, 'This ticket is in use on another device', {
            'emailHint': maskEmail(alreadyBoundEmail),
          });
        }
        if (!RegExp(r'^\d{5,12}$').hasMatch(qr)) return MockServer._error(404, ApiErrorCodes.ticketNotFound, 'We could not find that ticket');
        return _bind('ulrik@stepnetwork.dk');
      case 'POST auth/logout':
        _resetPersonal();
        return const MockResponse(200, {'ok': true});

      // ---- me ----
      case 'GET me':
        return MockResponse(200, _me());
      case 'PATCH me':
        profile = profile.copyWith(
          name: (body['displayName'] as String?) ?? profile.name,
          title: body.containsKey('title') ? (body['title'] as String?) ?? '' : profile.title,
          company: body.containsKey('company') ? (body['company'] as String?) ?? '' : profile.company,
          workType: body.containsKey('workType') ? (body['workType'] as String?) ?? '' : profile.workType,
          interests: body['interests'] is List ? (body['interests']! as List).cast<String>() : profile.interests,
          visible: body['directoryVisible'] is bool ? body['directoryVisible']! as bool : profile.visible,
          // `fieldVisibility` is merged, never replaced (as the API does).
          showTitle: _fieldFlag(body, 'title') ?? profile.showTitle,
          showCompany: _fieldFlag(body, 'company') ?? profile.showCompany,
          showPhoto: _fieldFlag(body, 'photo') ?? profile.showPhoto,
          showWorkType: _fieldFlag(body, 'workType') ?? profile.showWorkType,
          showInterests: _fieldFlag(body, 'interests') ?? profile.showInterests,
        );
        return MockResponse(200, _account());
      case 'POST me/onboarding/complete':
        onboardingCompleted = true;
        return MockResponse(200, _account());
      case 'GET me/prefs':
        return MockResponse(200, Map.of(prefs));
      case 'PUT me/prefs':
        for (final e in body.entries) {
          if (e.value is bool && prefs.containsKey(e.key)) prefs[e.key] = e.value! as bool;
        }
        profile = profile.copyWith(remindersOn: prefs['reminders'] ?? true);
        return MockResponse(200, Map.of(prefs));
      case 'PUT me/devices':
        return MockResponse(200, {...body, 'id': 'dev-1', 'lastSeenAt': DateTime.now().toUtc().toIso8601String()});
      case 'DELETE me/devices/:id':
        return const MockResponse(200, {'ok': true});
      case 'DELETE me':
        _resetPersonal();
        return const MockResponse(200, {'ok': true});
      case 'POST me/photo':
        final url = body['photoUrl'] as String?;
        if (url == null || url.isEmpty) return MockServer._error(400, ApiErrorCodes.validationFailed, 'Missing file');
        profile = profile.copyWith(photoUrl: url);
        return MockResponse(200, {'photoUrl': url});
      case 'DELETE me/photo':
        profile = profile.copyWith(photoUrl: null);
        return const MockResponse(200, {'ok': true});

      // ---- agenda + booking (plan C4 state machine) ----
      case 'GET me/agenda':
        return MockResponse(200, _agendaBody());
      case 'PUT me/agenda/:id':
        agenda.putIfAbsent(seg[2], () => AgendaKind.added);
        return MockResponse(200, _agendaItem(seg[2]));
      case 'DELETE me/agenda/:id':
        agenda.remove(seg[2]);
        return const MockResponse(200, {'ok': true});
      case 'POST sessions/:id/book':
        return _book(seg[1]);
      case 'DELETE sessions/:id/book':
        final was = agenda.remove(seg[1]);
        return was == AgendaKind.booked ? const MockResponse(200, {'promoted': null}) : const MockResponse(204);
      case 'GET sessions/:id/availability':
        final s = sessions.where((x) => x.id == seg[1]).firstOrNull;
        if (s == null || !s.isMasterclass) return MockServer._error(404, 'not_found');
        final a = availabilityOf(s);
        final booked = a.bookedByOthers + (a.myStatus == 'booked' ? 1 : 0);
        return MockResponse(200, {
          'capacity': a.capacity,
          'booked': booked,
          'seatsLeft': a.capacity - booked,
          'waitlistEnabled': a.waitlistEnabled,
          'waitlistLength': a.waitlistCount,
          'myStatus': a.myStatus,
        });

      // ---- content ----
      case 'GET content/manifest':
        return MockResponse(200, {'serverTime': DateTime.now().toUtc().toIso8601String(), 'versions': MockServer.manifestVersions});
      case 'GET content/:id':
        final doc = docs[seg[1]];
        if (doc == null) return MockServer._error(404, 'not_found');
        return MockResponse(200, {'key': seg[1], 'version': MockServer.manifestVersions[seg[1]] ?? 1, 'publishedAt': null, 'data': doc});

      // ---- partners + analytics ----
      case 'GET partners':
        return MockResponse(200, partners);
      case 'GET partner-slots':
        return MockResponse(200, {'serverTime': DateTime.now().toUtc().toIso8601String(), ...partnerSlots});
      case 'POST analytics/batch':
        final counters = (body['counters'] as List?) ?? const [];
        final events = (body['events'] as List?) ?? const [];
        if (counters.length > 200 || events.length > 100) return MockServer._error(400, ApiErrorCodes.validationFailed, 'Batch too large');
        final key = body['idempotencyKey'] as String?;
        if (key == null || analyticsKeys.add(key)) {
          analyticsCounters += counters.length;
          analyticsEvents += events.length;
        }
        return MockResponse(202, {'accepted': true, 'counters': counters.length, 'events': events.length});
    }
    return MockServer._error(404, 'not_found', 'No mock route for $key');
  }

  String? _email(Map<String, Object?> body) {
    final email = (body['email'] as String?)?.trim().toLowerCase() ?? '';
    return RegExp(r'^.+@.+\..+$').hasMatch(email) ? email : null;
  }

  /// Staff accounts (admin-created, ticket-less): an email with `organiser`
  /// in it becomes an organiser (door scan), anything else exhibitor staff at
  /// the Adform stand (leads). Attendees keep the ticket.
  MockResponse _bind(String email, {bool staff = false}) {
    role = !staff
        ? 'attendee'
        : email.contains('organiser') || email.contains('organizer')
        ? 'organiser'
        : 'exhibitor_staff';
    session = AuthSession(
      accountId: MockServer.mockAccountId,
      email: email,
      role: role,
      qrPayload: staff ? null : MockServer.mockQrPayload,
      ticketType: staff ? null : 'Attendee',
      contactCode: MockServer.mockContactCode,
      companyName: role == 'exhibitor_staff' ? mockCompany['name'] as String : null,
      standNo: role == 'exhibitor_staff' ? mockCompany['standNo'] as String : null,
      features: {'leads': role == 'exhibitor_staff', 'checkin': role == 'organiser'},
    );
    return MockResponse(201, {'token': 'ms27_mock_${_random.nextInt(1 << 30)}', 'account': _account(), 'onboardingRequired': !onboardingCompleted});
  }

  Map<String, Object?> _account() {
    final parts = profile.name.split(' ');
    return {
      'id': MockServer.mockAccountId,
      'role': role,
      'email': session?.email ?? 'ulrik@stepnetwork.dk',
      'firstName': parts.first,
      'lastName': parts.length > 1 ? parts.sublist(1).join(' ') : '',
      'displayName': profile.name,
      'title': profile.title.isEmpty ? null : profile.title,
      'company': profile.company.isEmpty ? null : profile.company,
      'photoUrl': profile.photoUrl,
      'workType': profile.workType.isEmpty ? null : profile.workType,
      'interests': profile.interests,
      'directoryVisible': profile.visible,
      'fieldVisibility': {
        'title': profile.showTitle,
        'company': profile.showCompany,
        'photo': profile.showPhoto,
        'workType': profile.showWorkType,
        'interests': profile.showInterests,
      },
      'locale': 'en',
      'contactCode': MockServer.mockContactCode,
      'onboardedAt': onboardingCompleted ? DateTime.now().toUtc().toIso8601String() : null,
      'createdAt': '2026-10-15T08:00:00.000Z',
    };
  }

  /// One `fieldVisibility` flag from a `PATCH /me` body, or null when the
  /// caller left it out.
  static bool? _fieldFlag(Map<String, Object?> body, String key) {
    final fields = body['fieldVisibility'];
    if (fields is! Map) return null;
    final value = fields[key];
    return value is bool ? value : null;
  }

  /// `maria@stepnetwork.dk` → `m***@stepnetwork.dk`.
  static String maskEmail(String email) {
    final at = email.indexOf('@');
    if (at <= 0) return '***';
    return '${email[0]}***${email.substring(at)}';
  }

  static const mockCompany = {'id': 'co-adform', 'name': 'Adform', 'standNo': '12'};

  Map<String, Object?> _me() => {
    'account': _account(),
    'role': role,
    'company': role == 'exhibitor_staff' ? mockCompany : null,
    'features': {
      ...{
        for (final e in (docs['feature_flags'] ?? const {}).entries)
          if (e.value is bool) e.key: e.value,
      },
      'leads': role == 'exhibitor_staff' && (docs['feature_flags']?['leads'] as bool? ?? true),
      'checkin': role == 'organiser',
    },
    // The ticket is unanswered, which is what every ticket bought since CEC
    // dropped the consent checkbox on 30 November 2026 looks like: the consent
    // screen asks, and until it does, nothing is shared (2026-12-14).
    'ticket': role == 'attendee'
        // No `shareConsent` / `leadConsentSource` (2026-12-16): there is no
        // standing answer to report, and the real API stopped sending them.
        ? {'type': 'Attendee', 'qrPayload': MockServer.mockQrPayload, 'checkedInAt': null}
        : null,
    'prefs': Map.of(prefs),
    'onboardingCompleted': onboardingCompleted,
  };

  Map<String, Object?> _agendaItem(String id) => {
    'sessionId': id,
    'kind': agenda[id]?.name ?? 'added',
    'waitlistPosition': agenda[id] == AgendaKind.waitlisted ? (waitlistCounts[id] ?? 0) + 1 : null,
    'createdAt': DateTime.now().toUtc().toIso8601String(),
  };

  Map<String, Object?> _agendaBody() => {
    'items': [
      for (final e in agenda.entries)
        if (e.value == AgendaKind.added) _agendaItem(e.key),
    ],
    'bookings': [
      for (final e in agenda.entries)
        if (e.value != AgendaKind.added)
          {
            'sessionId': e.key,
            'status': e.value.name,
            if (e.value == AgendaKind.waitlisted) 'position': (waitlistCounts[e.key] ?? 0) + 1,
            'createdAt': DateTime.now().toUtc().toIso8601String(),
            'promotedAt': null,
          },
    ],
  };

  MockResponse _book(String id) {
    final s = sessions.where((x) => x.id == id).firstOrNull;
    if (s == null) return MockServer._error(404, 'not_found');
    if (!s.isMasterclass) return MockServer._error(422, ApiErrorCodes.notBookable, 'Use PUT /me/agenda for this session');
    final others = bookedByOthers[id] ?? 0;
    final capacity = s.capacity ?? 0;
    if (agenda[id] == AgendaKind.booked) return MockResponse(201, {'kind': 'booked', 'seatsLeft': capacity - others - 1});
    if (agenda[id] == AgendaKind.waitlisted) return MockResponse(202, {'kind': 'waitlisted', 'position': (waitlistCounts[id] ?? 0) + 1});
    if (isFull(capacity: capacity, bookedByOthers: others, mine: false)) {
      final waitlistEnabled = (docs['event_config']?['waitlistEnabled'] as bool?) ?? true;
      if (!waitlistEnabled) {
        return MockServer._error(409, ApiErrorCodes.sessionFull, 'No seats left', {'waitlistEnabled': false, 'waitlistCount': waitlistCounts[id] ?? 0});
      }
      agenda[id] = AgendaKind.waitlisted;
      return MockResponse(202, {'kind': 'waitlisted', 'position': (waitlistCounts[id] ?? 0) + 1});
    }
    agenda[id] = AgendaKind.booked;
    return MockResponse(201, {'kind': 'booked', 'seatsLeft': capacity - others - 1});
  }
}
