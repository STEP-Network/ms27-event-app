import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/api_exception.dart';
import '../logic/seats.dart';
import '../models/models.dart';

part 'mock_server.g.dart';
part 'mock_server_routes.dart';

/// Response of a simulated request.
class MockResponse {
  const MockResponse(this.status, [this.body = const {}]);
  final int status;
  final Map<String, Object?> body;

  bool get isError => status >= 400;

  ApiException toException() {
    final err = body['error'] as Map<String, Object?>? ?? const {};
    return ApiException(
      statusCode: status,
      code: (err['code'] as String?) ?? 'error',
      message: (err['message'] as String?) ?? '',
      details: err['details'],
    );
  }
}

/// In-memory stand-in for the portal API, seeded from `assets/mock/*.json` (the
/// prototype's constants). Routes and payloads mirror `docs/attendee-api.openapi.json`
/// so the HTTP and mock seams are interchangeable. Simulates latency; the
/// prototype's scripted events (accept after 5 s, sponsored push, …) arrive in a
/// later phase.
class MockServer {
  MockServer({
    AssetBundle? bundle,
    Random? random,
    this.minLatency = const Duration(milliseconds: 250),
    this.maxLatency = const Duration(milliseconds: 600),
    this.alreadyBoundEmail = 'bound@example.com',
    this.alreadyBoundQr = '9000001',
  }) : _bundle = bundle ?? rootBundle,
       _random = random ?? Random();

  /// The one code the mock accepts (`POST /auth/verify`).
  static const validCode = '123456';

  final AssetBundle _bundle;
  final Random _random;
  final Duration minLatency;
  final Duration maxLatency;

  /// Email / confirmation QR that behave as "ticket already bound to another
  /// device" (409 `rebind_verification_required` on the scan path).
  final String alreadyBoundEmail;
  final String alreadyBoundQr;

  bool _loaded = false;
  late List<Session> sessions;
  late List<Person> people;
  late EventLists lists;
  late KitTemplates kit;
  final Map<String, Map<String, Object?>> docs = {};

  /// Raw `GET /partners` / `GET /partner-slots` bodies (plan shape).
  late Map<String, Object?> partners;
  late Map<String, Object?> partnerSlots;

  /// Idempotency keys already accepted by `POST /analytics/batch`.
  final Set<String> analyticsKeys = {};
  int analyticsCounters = 0;
  int analyticsEvents = 0;

  /// Server-side seat counts excluding the mock attendee.
  final Map<String, int> bookedByOthers = {};
  final Map<String, int> waitlistCounts = {};

  /// Personal state of the one mock account.
  final Map<String, AgendaKind> agenda = {};
  final List<Meeting> meetings = [];
  final List<InboxItem> inbox = [];
  Profile profile = const Profile();
  AuthSession? session;
  bool onboardingCompleted = false;
  final Map<String, bool> prefs = {'reminders': true, 'meetings': true, 'chat': true, 'broadcasts': true, 'sponsored': true, 'ratingPrompts': true};

  /// `POST /auth/start` bookkeeping: email → wrong attempts so far.
  final Map<String, int> codeAttempts = {};
  final Set<String> codesIssued = {};

  static const mockAccountId = 'acc-ulrik';
  static const mockQrPayload = 'MS27|04817|MOCKMOCKMOCKMOCK';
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
    partners = await read<Map<String, Object?>>('partners');
    partnerSlots = await read<Map<String, Object?>>('partner_slots');
    kit = KitTemplates.fromPrototypeJson(
      await read('kit'),
      grads: await read<List<Object?>>('grads'),
      acc: await read<List<Object?>>('acc'),
    );
    for (final key in const ['feature_flags', 'event_config', 'venue_map', 'practical_info']) {
      docs[key] = await read<Map<String, Object?>>(key);
    }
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
    onboardingCompleted = false;
    codeAttempts.clear();
    codesIssued.clear();
  }

  Future<void> latency() => Future<void>.delayed(
    Duration(milliseconds: minLatency.inMilliseconds + _random.nextInt(max(1, maxLatency.inMilliseconds - minLatency.inMilliseconds))),
  );

  List<MasterclassAvailability> availability() => [
    for (final s in sessions)
      if (s.isMasterclass) availabilityOf(s),
  ];

  MasterclassAvailability availabilityOf(Session s) => MasterclassAvailability(
    sessionId: s.id,
    capacity: s.capacity ?? 0,
    bookedByOthers: bookedByOthers[s.id] ?? 0,
    waitlistCount: waitlistCounts[s.id] ?? 0,
    myStatus: switch (agenda[s.id]) {
      AgendaKind.booked => 'booked',
      AgendaKind.waitlisted => 'waitlisted',
      _ => null,
    },
  );

  /// Simulated endpoint. Paths mirror the portal API (plan C4).
  Future<MockResponse> handle(String method, String path, Map<String, Object?>? body) async {
    await ensureLoaded();
    await latency();
    final uri = Uri.parse(path);
    final seg = uri.path.split('/').where((s) => s.isNotEmpty).toList();
    final key = '$method ${_pattern(seg)}';
    return _route(key, seg, body ?? const {});
  }

  static String _pattern(List<String> seg) {
    if (seg.isEmpty) return '';
    final out = <String>[seg[0]];
    for (var i = 1; i < seg.length; i++) {
      final isId =
          (seg[0] == 'sessions' || seg[0] == 'meetings') && i == 1 ||
          seg[0] == 'me' && seg.length > 2 && i == 2 && (seg[1] == 'agenda' || seg[1] == 'devices') ||
          seg[0] == 'content' && i == 1 && seg[1] != 'manifest';
      out.add(isId ? ':id' : seg[i]);
    }
    return out.join('/');
  }

  static MockResponse _error(int status, String code, [String message = '', Map<String, Object?>? details]) => MockResponse(status, {
    'error': {'code': code, 'message': message, 'details': ?details},
  });

  static int _mins(String t) {
    final p = t.split(':');
    return int.parse(p[0]) * 60 + int.parse(p[1]);
  }
}

@Riverpod(keepAlive: true)
MockServer mockServer(Ref ref) => MockServer();
