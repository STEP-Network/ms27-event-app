import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/api_exception.dart';
import '../logic/seats.dart';
import '../models/models.dart';

part 'mock_server.g.dart';

/// Response of a simulated write.
class MockResponse {
  const MockResponse(this.status, [this.body = const {}]);
  final int status;
  final Map<String, Object?> body;
}

/// In-memory stand-in for the portal API, seeded from `assets/mock/*.json` (the
/// prototype's constants). Simulates latency; the prototype's scripted events
/// (accept after 5 s, sponsored push, lead share, critical) arrive in a later phase.
class MockServer {
  MockServer({AssetBundle? bundle, Random? random, this.minLatency = const Duration(milliseconds: 250), this.maxLatency = const Duration(milliseconds: 600)})
    : _bundle = bundle ?? rootBundle,
      _random = random ?? Random();

  final AssetBundle _bundle;
  final Random _random;
  final Duration minLatency;
  final Duration maxLatency;

  bool _loaded = false;
  late List<Session> sessions;
  late List<Person> people;
  late EventLists lists;
  late List<PromoGroup> promo;
  late KitTemplates kit;

  /// Server-side seat counts excluding the mock attendee.
  final Map<String, int> bookedByOthers = {};
  final Map<String, int> waitlistCounts = {};

  /// Personal state of the one mock account.
  final Map<String, AgendaKind> agenda = {};
  final List<Meeting> meetings = [];
  final List<InboxItem> inbox = [];
  Profile profile = const Profile();
  AuthSession? session;

  static const mockAccount = AuthSession(accountId: 'acc-ulrik', email: 'ulrik@stepnetwork.dk', ticketNumber: 'MS27-04817');
  static const mockProfile = Profile(name: 'Ulrik Kristensen', company: 'STEP Network');

  Future<void> ensureLoaded() async {
    if (_loaded) return;
    Future<T> read<T>(String name) async => jsonDecode(await _bundle.loadString('assets/mock/$name.json')) as T;

    sessions = [for (final j in await read<List<Object?>>('s')) Session.fromPrototypeJson(j! as Map<String, Object?>)];
    people = [for (final j in await read<List<Object?>>('p')) Person.fromPrototypeJson(j! as Map<String, Object?>)];
    lists = EventLists(
      tracks: LabelledId.listFromPrototypeMap(await read('tracks')),
      interests: LabelledId.listFromPrototypeMap(await read('interests')),
      groups: LabelledId.listFromPrototypeMap(await read('groups')),
      workTypes: LabelledId.listFromPrototypeMap(await read('work')),
      ratingTags: (await read<List<Object?>>('rtags')).cast<String>(),
      meetingSlots: [for (final s in await read<List<Object?>>('slots')) _mins(s! as String)],
      locations: [for (final j in await read<List<Object?>>('locs')) MeetingLocation.fromPrototypeJson(j! as Map<String, Object?>)],
      clocks: [for (final j in await read<List<Object?>>('clocks')) ClockPreset.fromPrototypeJson(j! as List<Object?>)],
    );
    promo = [for (final j in await read<List<Object?>>('promo')) PromoGroup.fromPrototypeJson(j! as Map<String, Object?>)];
    kit = KitTemplates.fromPrototypeJson(
      await read('kit'),
      grads: await read<List<Object?>>('grads'),
      acc: await read<List<Object?>>('acc'),
    );
    for (final s in sessions) {
      if (s.isMasterclass) {
        bookedByOthers[s.id] = s.baseBooked ?? 0;
        waitlistCounts[s.id] = 4;
      }
    }
    _resetPersonal();
    _loaded = true;
  }

  /// Prototype `fresh()` personal state.
  void _resetPersonal() {
    agenda
      ..clear()
      ..addAll({'m1': AgendaKind.added, 'm3': AgendaKind.added, 'm6': AgendaKind.added, 'b5': AgendaKind.added, 'mc6': AgendaKind.booked});
    meetings
      ..clear()
      ..add(
        Meeting.fromPrototypeJson('p2', {
          'dir': 'in',
          'status': 'pending',
          'time': '12:30',
          'loc': lists.locations[2].name,
          'note': 'Would be great to catch up over lunch.',
        }),
      );
    final now = DateTime.now();
    inbox
      ..clear()
      ..addAll([
        InboxItem.fromPrototypeJson(
          {'id': 'n1', 'kind': 'org', 'title': 'Welcome to the MS27 app', 'body': 'Your ticket is in the middle of the tab bar. Add sessions with the plus.', 'at': '08:02'},
          createdAt: now.subtract(const Duration(hours: 1)),
          read: true,
        ),
        InboxItem.fromPrototypeJson(
          {'id': 'n2', 'kind': 'seat', 'title': 'Seat booked', 'body': 'Building a first-party data strategy. Charlie at 15:15.', 'at': 'Yesterday', 'link': 'mc6'},
          createdAt: now.subtract(const Duration(days: 1)),
          read: true,
        ),
        InboxItem.fromPrototypeJson(
          {'id': 'n3', 'kind': 'req', 'title': 'Jonas Sørensen wants to meet', 'body': 'Proposed 12:30 at the coffee bar.', 'at': 'Yesterday', 'pid': 'p2'},
          createdAt: now.subtract(const Duration(days: 1, minutes: 5)),
        ),
      ]);
    profile = mockProfile;
    session = null;
  }

  Future<void> latency() => Future<void>.delayed(
    Duration(milliseconds: minLatency.inMilliseconds + _random.nextInt(max(1, maxLatency.inMilliseconds - minLatency.inMilliseconds))),
  );

  List<MasterclassAvailability> availability() => [
    for (final s in sessions)
      if (s.isMasterclass)
        MasterclassAvailability(
          sessionId: s.id,
          capacity: s.capacity ?? 0,
          bookedByOthers: bookedByOthers[s.id] ?? 0,
          waitlistCount: waitlistCounts[s.id] ?? 0,
        ),
  ];

  /// Simulated write endpoint. Paths mirror the portal API (plan C4).
  Future<MockResponse> handle(String method, String path, Map<String, Object?>? body) async {
    await ensureLoaded();
    await latency();
    final seg = path.split('/').where((s) => s.isNotEmpty).toList();
    final key = '$method ${_pattern(seg)}';
    switch (key) {
      case 'POST auth/bind':
        final email = (body?['email'] as String?)?.trim() ?? '';
        if (!RegExp(r'.+@.+\..+').hasMatch(email)) {
          return _error(422, ApiErrorCodes.validationFailed, 'Enter a valid email');
        }
        session = mockAccount.copyWith(email: email);
        return MockResponse(201, {
          'token': 'ms27_mock_${_random.nextInt(1 << 30)}',
          'account': session!.toJson(),
          'profile': profile.toJson(),
          'onboardingRequired': true,
        });
      case 'POST auth/logout':
        _resetPersonal();
        return const MockResponse(200);
      case 'PATCH me':
        profile = Profile.fromJson({...profile.toJson(), ...?body});
        return MockResponse(200, profile.toJson());
      case 'PUT me/agenda/:id':
        agenda.putIfAbsent(seg[2], () => AgendaKind.added);
        return const MockResponse(200);
      case 'DELETE me/agenda/:id':
        agenda.remove(seg[2]);
        return const MockResponse(200);
      case 'POST sessions/:id/book':
        final s = sessions.where((x) => x.id == seg[1]).firstOrNull;
        if (s == null || !s.isMasterclass) return _error(404, 'not_found');
        if (agenda[s.id] == AgendaKind.booked) return const MockResponse(200);
        final full = isFull(capacity: s.capacity ?? 0, bookedByOthers: bookedByOthers[s.id] ?? 0, mine: false);
        if (full) return _error(409, ApiErrorCodes.sessionFull, 'No seats left');
        agenda[s.id] = AgendaKind.booked;
        return const MockResponse(201);
      case 'DELETE sessions/:id/book':
        agenda.remove(seg[1]);
        return const MockResponse(200);
      case 'POST sessions/:id/waitlist':
        agenda[seg[1]] = AgendaKind.waitlisted;
        return MockResponse(202, {'position': (waitlistCounts[seg[1]] ?? 0) + 1});
      case 'DELETE sessions/:id/waitlist':
        agenda.remove(seg[1]);
        return const MockResponse(200);
      case 'POST inbox/read':
        final ids = ((body?['ids'] as List?) ?? const []).cast<String>();
        for (var i = 0; i < inbox.length; i++) {
          if (ids.isEmpty || ids.contains(inbox[i].id)) inbox[i] = inbox[i].copyWith(read: true);
        }
        return const MockResponse(200);
      case 'POST meetings/:id/accept':
      case 'POST meetings/:id/decline':
      case 'POST meetings/:id/cancel':
        final i = meetings.indexWhere((m) => m.id == seg[1]);
        if (i < 0) return _error(404, 'not_found');
        final status = switch (seg[2]) {
          'accept' => MeetingStatus.accepted,
          'decline' => MeetingStatus.declined,
          _ => MeetingStatus.cancelled,
        };
        meetings[i] = meetings[i].copyWith(status: status);
        return const MockResponse(200);
      case 'POST analytics/batch':
        return const MockResponse(202);
    }
    return _error(404, 'not_found', 'No mock route for $method $path');
  }

  static String _pattern(List<String> seg) {
    if (seg.isEmpty) return '';
    final out = <String>[seg[0]];
    for (var i = 1; i < seg.length; i++) {
      final isId = (seg[0] == 'sessions' || seg[0] == 'meetings') && i == 1 || seg[0] == 'me' && seg.length > 2 && i == 2;
      out.add(isId ? ':id' : seg[i]);
    }
    return out.join('/');
  }

  static MockResponse _error(int status, String code, [String message = '']) => MockResponse(status, {
    'error': {'code': code, 'message': message},
  });

  static int _mins(String t) {
    final p = t.split(':');
    return int.parse(p[0]) * 60 + int.parse(p[1]);
  }
}

@Riverpod(keepAlive: true)
MockServer mockServer(Ref ref) => MockServer();
