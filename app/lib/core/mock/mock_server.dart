import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart' show ValueNotifier, debugPrint;
import 'package:flutter/services.dart' show AssetBundle, rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../clock/clock_providers.dart';
import '../clock/event_date.dart';
import '../clock/timezones.dart';
import '../data/api_exception.dart';
import '../logic/clash.dart';
import '../logic/recommendations.dart';
import '../logic/seats.dart';
import '../logic/time.dart';
import '../logic/vcard.dart';
import '../models/models.dart';

part 'mock_server.g.dart';
part 'mock_server_routes.dart';
part 'mock_social_routes.dart';
part 'mock_scripted.dart';
part 'mock_engagement_routes.dart';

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

/// What a push would carry: the mock server emits one for every scripted event
/// (meeting accepted, chat reply, sponsored, critical…). [banner] false = inbox
/// row only (the prototype's lead note).
class MockPush {
  const MockPush({required this.item, this.banner = true, this.source = 'MS27', this.title, this.body});
  final InboxItem item;
  final bool banner;
  final String source;
  final String? title;
  final String? body;
}

/// In-memory stand-in for the portal API, seeded from `assets/mock/*.json` (the
/// prototype's constants). Routes and payloads mirror `docs/attendee-api.openapi.json`
/// so the HTTP and mock seams are interchangeable. Simulates latency and the
/// prototype's scripted events (accept after 5 s, chat reply after 2.2 s,
/// sponsored push 22 s, lead note 40 s, critical 60 s), surfaced on [pushes].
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

  /// `GET /content/manifest` versions. Bump a key when its fixture changes so
  /// installs that cached the old document (ETag) pull the new one.
  static const manifestVersions = {
    'program': 1,
    'speakers': 1,
    'lists': 1,
    'share_templates': 1,
    'practical_info': 1,
    'app_texts': 2,
    'venue_map': 1,
    'feature_flags': 2,
    'event_config': 1,
  };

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

  /// Simulated loss of network: while set, every call fails with a transport
  /// error (`ApiException.network`) after the usual latency, so sync marks the
  /// app offline and the outbox keeps its rows. Toggled from the dev controls
  /// or started that way with `--dart-define=MOCK_OFFLINE=true`.
  final ValueNotifier<bool> offlineListenable = ValueNotifier<bool>(Env.mockOffline);
  bool get offline => offlineListenable.value;
  set offline(bool v) => offlineListenable.value = v;

  /// Responses already given for an `Idempotency-Key` (outbox row id): a replayed
  /// write returns the stored response instead of acting twice.
  final Map<String, MockResponse> _idempotent = {};

  /// Every write that reached a route (`POST /sessions/mc2/book`), in order; the
  /// offline tests assert the outbox replays in sequence without duplicates.
  final List<String> writeLog = [];

  /// Idempotency keys already accepted by `POST /analytics/batch`.
  final Set<String> analyticsKeys = {};
  int analyticsCounters = 0;
  int analyticsEvents = 0;

  /// Server-side seat counts excluding the mock attendee.
  final Map<String, int> bookedByOthers = {};
  final Map<String, int> waitlistCounts = {};

  /// "Now" as the app sees it (the dev clock), so live state, rating windows
  /// and Q&A gates follow the prototype's clock chips.
  DateTime Function() clockNow = () => EventDate.at(9 * 60 + 28);

  /// Minutes of the event day for [clockNow] (meeting-window arithmetic).
  int clockMinutes() => EventDate.minutesOfDay(clockNow());

  /// Phase-4 personal state: ratings, Q&A votes, poll votes, NPS, leads,
  /// check-ins, "shared with", and the role of the bound account.
  final Map<String, Map<String, Object?>> ratings = {};
  final Map<String, List<Map<String, Object?>>> questions = {};
  final Set<String> questionVotes = {};
  final Map<String, String> pollVotes = {};
  final Map<String, int> liveVersion = {};
  final Map<String, int> questionRate = {};
  Map<String, Object?>? nps;
  final List<Map<String, Object?>> leads = [];
  final Map<String, DateTime> checkedIn = {};
  final List<Map<String, Object?>> sharedWith = [];
  /// Reports filed in this session, and who I have blocked. The reports list
  /// is write-only from the app's side — there is nothing to read back, by
  /// design — and exists here only so a drive can assert one was filed.
  final List<Map<String, Object?>> reportsFiled = [];
  final List<String> blockedIds = [];
  String role = 'attendee';

  /// Personal state of the one mock account.
  final Map<String, AgendaKind> agenda = {};
  final List<MockMeeting> meetings = [];
  final List<Map<String, Object?>> messages = [];
  final Map<String, Contact> contacts = {};
  final List<InboxItem> inbox = [];
  late List<MeetingLocation> locations;

  /// Scripted-event bookkeeping (prototype `sponsorSent`, `cr1`, timers).
  final Set<String> scriptedSent = {};
  final List<Timer> _timers = [];
  bool _scriptedStarted = false;
  final _pushes = StreamController<MockPush>.broadcast();

  /// Simulated pushes; the app shows a banner and refreshes from them.
  Stream<MockPush> get pushes => _pushes.stream;
  Profile profile = const Profile();
  AuthSession? session;
  bool onboardingCompleted = false;
  final Map<String, bool> prefs = {
    'reminders': true,
    'meetings': true,
    'chat': true,
    'broadcasts': true,
    'sponsored': true,
    'programme': true,
    'ratingPrompts': true,
  };

  /// `POST /auth/start` bookkeeping: email → wrong attempts so far.
  final Map<String, int> codeAttempts = {};
  final Set<String> codesIssued = {};

  static const mockAccountId = 'acc-ulrik';
  static const mockQrPayload = 'MS27|04817|MOCKMOCKMOCKMOCK';
  static const mockContactCode = 'MSULRIK';
  static const mockProfile = Profile(name: 'Ulrik Kristensen', company: 'STEP Network');

  Future<void> ensureLoaded() async {
    if (_loaded) return;
    ensureTimeZonesLoaded();
    Future<T> read<T>(String name) async => jsonDecode(await _bundle.loadString('assets/mock/$name.json')) as T;

    for (final key in const ['feature_flags', 'event_config', 'venue_map', 'practical_info', 'app_texts']) {
      docs[key] = await read<Map<String, Object?>>(key);
    }
    // Fixture times are `HH:MM` on event_config.eventDate (Europe/Copenhagen).
    final eventDay = EventDate.dayFromIso(docs['event_config']?['eventDate'] as String?);
    sessions = [for (final j in await read<List<Object?>>('s')) Session.fromPrototypeJson(j! as Map<String, Object?>, day: eventDay)];
    people = [for (final j in await read<List<Object?>>('p')) Person.fromPrototypeJson(j! as Map<String, Object?>)];
    lists = EventLists(
      tracks: LabelledId.listFromPrototypeMap(await read('tracks')),
      interests: LabelledId.listFromPrototypeMap(await read('interests')),
      groups: LabelledId.listFromPrototypeMap(await read('groups')),
      workTypes: LabelledId.listFromPrototypeMap(await read('work')),
      ratingTags: (await read<List<Object?>>('rtags')).cast<String>(),
      quickReplies: (await read<List<Object?>>('quick_replies')).cast<String>(),
      meetingSlots: [for (final s in await read<List<Object?>>('slots')) _mins(s! as String)],
      locations: [for (final (i, j) in (await read<List<Object?>>('locs')).indexed) MeetingLocation.fromPrototypeJson(j! as Map<String, Object?>, id: 'loc-${i + 1}')],
      clocks: [for (final j in await read<List<Object?>>('clocks')) ClockPreset.fromPrototypeJson(j! as List<Object?>)],
    );
    partners = await read<Map<String, Object?>>('partners');
    partnerSlots = await read<Map<String, Object?>>('partner_slots');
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
    locations = lists.locations;
    _resetPersonal();
    _loaded = true;
  }

  /// Prototype `fresh()` personal state.
  void _resetPersonal() {
    agenda
      ..clear()
      ..addAll({'m1': AgendaKind.added, 'm3': AgendaKind.added, 'm6': AgendaKind.added, 'b5': AgendaKind.added, 'mc6': AgendaKind.booked});
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
    _scriptedStarted = false;
    scriptedSent.clear();
    messages.clear();
    contacts.clear();
    meetings
      ..clear()
      ..add(
        MockMeeting(
          id: 'mt-p2',
          requesterId: 'p2',
          recipientId: MockServer.mockAccountId,
          status: MeetingStatus.pending,
          startMin: _mins('12:30'),
          locationId: locations[2].id,
          tableNo: 1,
          note: 'Would be great to catch up over lunch.',
          createdAt: DateTime.now().subtract(const Duration(days: 1, minutes: 5)),
        ),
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
        ).copyWith(deepLink: 'ms27://program/session/mc6'),
        InboxItem.fromPrototypeJson(
          {'id': 'n3', 'kind': 'req', 'title': 'Jonas Sørensen wants to meet', 'body': 'Proposed 12:30 at the coffee bar.', 'at': 'Yesterday', 'pid': 'p2'},
          createdAt: now.subtract(const Duration(days: 1, minutes: 5)),
        ).copyWith(deepLink: 'ms27://meet/person/p2'),
      ]);
    profile = mockProfile;
    session = null;
    onboardingCompleted = false;
    role = 'attendee';
    ratings.clear();
    questions.clear();
    questionVotes.clear();
    pollVotes.clear();
    liveVersion.clear();
    questionRate.clear();
    nps = null;
    leads.clear();
    checkedIn.clear();
    sharedWith.clear();
    reportsFiled.clear();
    blockedIds.clear();
    codeAttempts.clear();
    codesIssued.clear();
    _idempotent.clear();
  }

  /// Base-32-style contact code per seeded person (`CODEAA`, `CODEAB`, …); the
  /// dev scan sheet's "tap to simulate" list sends these.
  String contactCodeOf(Person p) {
    final i = people.indexOf(p);
    return 'CODE${String.fromCharCode(65 + i ~/ 26)}${String.fromCharCode(65 + i % 26)}';
  }

  Future<void> latency() async {
    await Future<void>.delayed(
      Duration(milliseconds: minLatency.inMilliseconds + _random.nextInt(max(1, maxLatency.inMilliseconds - minLatency.inMilliseconds))),
    );
    if (offline) throw const ApiException.network('mock offline');
  }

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

  /// Simulated endpoint. Paths mirror the portal API (plan C4). With an
  /// [idempotencyKey] (the outbox row id) a repeated write returns the first
  /// response, like the real API's `Idempotency-Key` handling.
  Future<MockResponse> handle(String method, String path, Map<String, Object?>? body, {String? idempotencyKey}) async {
    await ensureLoaded();
    await latency();
    if (idempotencyKey != null) {
      final seen = _idempotent[idempotencyKey];
      if (seen != null) return seen;
    }
    final res = await _dispatch(method, path, body);
    if (method != 'GET') writeLog.add('$method ${Uri.parse(path).path}');
    if (idempotencyKey != null && method != 'GET' && res.status < 500) _idempotent[idempotencyKey] = res;
    return res;
  }

  Future<MockResponse> _dispatch(String method, String path, Map<String, Object?>? body) async {
    final uri = Uri.parse(path);
    final seg = uri.path.split('/').where((s) => s.isNotEmpty).toList();
    final key = '$method ${_pattern(seg)}';
    var res = await _route(key, seg, body ?? const {});
    if (_unrouted(res, key)) res = await _socialRoute(key, seg, body ?? const {}, uri.queryParameters);
    if (_unrouted(res, key)) res = await _engagementRoute(key, seg, body ?? const {});
    return res;
  }

  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    _pushes.close();
    offlineListenable.dispose();
  }

  static bool _unrouted(MockResponse res, String key) => res.status == 404 && (res.body['error'] as Map?)?['message'] == 'No mock route for $key';

  static String _pattern(List<String> seg) {
    if (seg.isEmpty) return '';
    final out = <String>[seg[0]];
    for (var i = 1; i < seg.length; i++) {
      final isId =
          (seg[0] == 'sessions' || seg[0] == 'directory' || seg[0] == 'pushes' || seg[0] == 'questions' || seg[0] == 'polls') && i == 1 ||
          seg[0] == 'leads' && i == 1 && seg[1] != 'scan' ||
          seg[0] == 'meetings' && i == 1 && seg[1] != 'availability' ||
          seg[0] == 'contacts' && i == 1 && seg[1] != 'scan' ||
          seg[0] == 'me' && seg.length > 2 && i == 2 && (seg[1] == 'agenda' || seg[1] == 'devices' || seg[1] == 'blocks' || seg[1] == 'leads') ||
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

/// Server-side meeting record; [toJson] renders the API `Meeting` for me.
class MockMeeting {
  MockMeeting({
    required this.id,
    required this.requesterId,
    required this.recipientId,
    required this.status,
    required this.startMin,
    required this.locationId,
    required this.tableNo,
    this.note = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  final String id;
  String requesterId;
  String recipientId;
  MeetingStatus status;
  int startMin;
  String locationId;
  int tableNo;
  String note;
  final DateTime createdAt;
  final List<Map<String, Object?>> history = [];

  bool get isOpen => status.isOpen;
  bool involves(String accountId) => requesterId == accountId || recipientId == accountId;
  String otherOf(String accountId) => requesterId == accountId ? recipientId : requesterId;
}

@Riverpod(keepAlive: true)
MockServer mockServer(Ref ref) {
  final server = MockServer()..clockNow = () => ref.read(eventClockProvider).now();
  ref.onDispose(server.dispose);
  return server;
}
