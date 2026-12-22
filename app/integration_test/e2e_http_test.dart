import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ms27_app/app/app.dart';
import 'package:ms27_app/app/bootstrap.dart';
import 'package:ms27_app/app/env.dart';
import 'package:ms27_app/app/l10n/app_localizations.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/clock/clock_providers.dart';
import 'package:ms27_app/core/clock/event_clock.dart';
import 'package:ms27_app/core/data/api_providers.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/notifications/reminder_scheduler.dart';
import 'package:ms27_app/core/storage/secure_storage.dart';
import 'package:ms27_app/core/sync/sync_engine.dart';
import 'package:ms27_app/core/widgets/ms_avatar.dart';
import 'package:ms27_app/core/widgets/ms_button.dart';
import 'package:ms27_app/core/widgets/ms_chip.dart';
import 'package:ms27_app/core/widgets/ms_stars.dart';
import 'package:ms27_app/core/widgets/ms_tag.dart';
import 'package:ms27_app/core/widgets/ms_toggle.dart';
import 'package:ms27_app/features/agenda/data/cached_agenda_repository.dart';
import 'package:ms27_app/features/agenda/presentation/my_day_screen.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/contacts/data/cached_contact_repository.dart';
import 'package:ms27_app/features/contacts/presentation/people_i_met_screen.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:ms27_app/features/inbox/data/cached_inbox_repository.dart';
import 'package:ms27_app/features/inbox/presentation/inbox_screen.dart';
import 'package:ms27_app/features/leads/data/lead_request_repository.dart';
import 'package:ms27_app/features/leads/presentation/lead_requests_screen.dart';
import 'package:ms27_app/features/meet/data/cached_directory_repository.dart';
import 'package:ms27_app/features/meet/data/cached_meeting_repository.dart';
import 'package:ms27_app/features/meet/data/chat_repository_impl.dart';
import 'package:ms27_app/features/meet/presentation/chat_screen.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';
import 'package:ms27_app/features/meet/presentation/meeting_request_sheet.dart';
import 'package:ms27_app/features/meet/presentation/person_screen.dart';
import 'package:ms27_app/features/more/data/notification_prefs_repository.dart';
import 'package:ms27_app/features/more/presentation/settings_notifications.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/nps/presentation/nps_sheet.dart';
import 'package:ms27_app/features/onboarding/presentation/code_input.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';
import 'package:ms27_app/features/program/data/cached_program_repository.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';
import 'package:ms27_app/features/ratings/data/rating_repository.dart';
import 'package:ms27_app/features/ratings/presentation/rate_sheet.dart';
import 'package:ms27_app/features/ratings/presentation/rating_block.dart';
import 'package:ms27_app/features/ticket/presentation/ticket_screen.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show ProviderListenable;

/// End-to-end flow against the REAL portal API (`--dart-define=BACKEND=http`,
/// `API_BASE_URL=http://localhost:3300/api/v1` on the iOS simulator,
/// `http://10.0.2.2:3300/api/v1` on the Android emulator) running on the Neon
/// dev branch. `tool/e2e_http.sh` starts the server, creates the `ZZ-TEST-E2E`
/// fixtures and answers the code hand-off below with the portal's dev-only
/// `scripts/app-e2e-code.ts`.
///
/// Steps: onboard by email + code → setup → programme from the API → add a
/// session → book a masterclass (availability moves) → My day → Ticket (server
/// QR payload) → Meet lists the second account (signed in here with
/// `POST /auth/verify`, opted in via `PATCH /me`) → request a meeting → the
/// second account accepts → chat both ways → contact scan with the second
/// account's contact code → People I met → inbox → rating of the ended
/// `ZZ-TEST-E2E` session → NPS → notification mutes round-trip → sign out →
/// sign in again with a fresh code on the same device (the session rotates,
/// setup is skipped, everything comes back from the server) → the account's
/// test data is removed through the API.
///
/// Codes: the server only honours the NEWEST unconsumed code per email, and the
/// UI's "Send code" mints one, so a code cannot be known before the drive. The
/// test prints `E2E NEED_CODE <email> <nonce> start|nostart` and polls
/// `E2E_CODE_URL/<nonce>` (a file server on the host, `nostart` = read the code
/// the UI just requested, `start` = mint one first) until the wrapper has written
/// the six digits there. `E2E_SECOND_CODE` may pre-supply the second account's
/// code (no UI start happens for it); `E2E_CODE` may pre-supply the first one,
/// in which case the first sign-in goes through the repository instead of the
/// email step (the step's own request would make the code stale).
///
/// Dart-defines: `E2E_EMAIL`, `E2E_SECOND_EMAIL`, `E2E_ENDED_SESSION_ID`,
/// `E2E_CODE_URL`, optional `E2E_CODE`, `E2E_SECOND_CODE`.
const _email = String.fromEnvironment('E2E_EMAIL');
const _code = String.fromEnvironment('E2E_CODE');
const _secondEmail = String.fromEnvironment('E2E_SECOND_EMAIL');
const _secondCode = String.fromEnvironment('E2E_SECOND_CODE');
/// Her check-in QR, handed over by the fixture so the stand can really scan it.
const _scanQr = String.fromEnvironment('E2E_SCAN_QR');
const _endedSessionId = String.fromEnvironment('E2E_ENDED_SESSION_ID');
const _talkId = String.fromEnvironment('E2E_TALK_ID');
const _masterclassId = String.fromEnvironment('E2E_MASTERCLASS_ID');
const _codeUrl = String.fromEnvironment('E2E_CODE_URL');
const _fixturePrefix = 'ZZ-TEST';

Future<void> _waitFor(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 20)}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
  expect(finder, findsWidgets);
}

Future<void> _waitUntil(WidgetTester tester, Future<bool> Function() check, {Duration timeout = const Duration(seconds: 30), String? reason}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (await check()) return;
  }
  fail('${reason ?? 'condition'} not met within $timeout');
}

Future<void> _settle(WidgetTester tester, [int frames = 15]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _shot(IntegrationTestWidgetsFlutterBinding binding, String name) async {
  debugPrint('SHOT $name');
  await Future<void>.delayed(const Duration(milliseconds: 2500));
  if (!Platform.isAndroid) await binding.takeScreenshot(name);
}

/// Direct calls to the API from the test (no app interceptors): the second
/// account's session, and read-backs with the app's own token.
class _Api {
  _Api({required this.token, required this.deviceId})
    : dio = Dio(BaseOptions(baseUrl: Env.apiBaseUrl, headers: {'Accept': 'application/json'}, validateStatus: (_) => true));

  final Dio dio;
  final String token;
  final String deviceId;

  Future<Response<Object?>> call(String method, String path, {Object? body, Map<String, Object?>? query, bool idempotent = false}) =>
      dio.request<Object?>(
        path,
        data: body,
        queryParameters: query,
        options: Options(
          method: method,
          headers: {
            'Authorization': 'Bearer $token',
            'X-Device-Id': deviceId,
            if (idempotent) 'Idempotency-Key': 'e2e-${DateTime.now().microsecondsSinceEpoch}',
          },
        ),
      );

  Future<Map<String, Object?>> json(String method, String path, {Object? body, Map<String, Object?>? query, bool idempotent = false, List<int> expect = const [200]}) async {
    final res = await call(method, path, body: body, query: query, idempotent: idempotent);
    if (!expect.contains(res.statusCode)) fail('$method $path → HTTP ${res.statusCode}: ${res.data}');
    final data = res.data;
    return data is Map ? data.cast<String, Object?>() : const {};
  }
}

/// Asks the host for a code (see the file header) and waits for it.
Future<String> _obtainCode(String email, {required bool start}) async {
  if (_codeUrl.isEmpty) fail('E2E_CODE_URL is not set and no pre-minted code applies for $email');
  final nonce = '${email.split('@').first.replaceAll('.', '-')}-${DateTime.now().millisecondsSinceEpoch}';
  debugPrint('E2E NEED_CODE $email $nonce ${start ? 'start' : 'nostart'}');
  // ignore: avoid_redundant_argument_values — `_codeUrl` is empty without the dart-define
  final dio = Dio(BaseOptions(baseUrl: _codeUrl, validateStatus: (_) => true, responseType: ResponseType.plain));
  final end = DateTime.now().add(const Duration(seconds: 120));
  while (DateTime.now().isBefore(end)) {
    final res = await dio.get<String>('/$nonce');
    final body = (res.data ?? '').trim();
    if (res.statusCode == 200 && RegExp(r'^\d{6}$').hasMatch(body)) return body;
    await Future<void>.delayed(const Duration(seconds: 1));
  }
  fail('no code for $email arrived at $_codeUrl/$nonce within 120 s');
}

/// `POST /auth/verify` for the second demo account on its own device id.
Future<({_Api api, String accountId, String contactCode, String displayName})> _signInSecond() async {
  final code = _secondCode.isNotEmpty ? _secondCode : await _obtainCode(_secondEmail, start: true);
  final deviceId = 'e2e-second-${DateTime.now().millisecondsSinceEpoch}';
  final dio = Dio(BaseOptions(baseUrl: Env.apiBaseUrl, validateStatus: (_) => true));
  final res = await dio.post<Object?>(
    '/auth/verify',
    data: {
      'email': _secondEmail,
      'code': code,
      'device': {'id': deviceId, 'platform': 'ios', 'locale': 'en', 'appVersion': 'e2e'},
    },
  );
  if (res.statusCode != 201) fail('second account verify → HTTP ${res.statusCode}: ${res.data}');
  final body = (res.data! as Map).cast<String, Object?>();
  final account = (body['account']! as Map).cast<String, Object?>();
  final display = (account['displayName'] as String?)?.trim();
  return (
    api: _Api(token: body['token']! as String, deviceId: deviceId),
    accountId: account['id']! as String,
    contactCode: account['contactCode']! as String,
    displayName: display != null && display.isNotEmpty ? display : '${account['firstName']} ${account['lastName']}'.trim(),
  );
}

/// The bound account's token out of secure storage, for server read-backs.
Future<_Api> _mine(ProviderContainer container) async {
  final store = container.read(secureStoreProvider);
  return _Api(token: (await store.readToken())!, deviceId: await store.deviceId());
}

/// Removes everything a drive writes for the account, through the API only.
Future<void> _clearServerState(_Api me) async {
  final agenda = await me.json('GET', '/me/agenda');
  for (final b in (agenda['bookings']! as List).cast<Map<Object?, Object?>>()) {
    await me.json('DELETE', '/sessions/${b['sessionId']}/book', expect: const [200, 204, 404]);
  }
  for (final i in (agenda['items']! as List).cast<Map<Object?, Object?>>()) {
    await me.json('DELETE', '/me/agenda/${i['sessionId']}', expect: const [200, 204, 404]);
  }
  final meetings = await me.json('GET', '/meetings');
  for (final m in (meetings['meetings']! as List).cast<Map<Object?, Object?>>()) {
    if (m['status'] == 'requested' || m['status'] == 'accepted') await me.json('POST', '/meetings/${m['id']}/cancel', idempotent: true, expect: const [200, 409]);
  }
  final contacts = await me.json('GET', '/contacts');
  for (final c in (contacts['contacts']! as List).cast<Map<Object?, Object?>>()) {
    await me.json('DELETE', '/contacts/${(c['person']! as Map)['id']}', expect: const [200, 204, 404]);
  }
  // Until 2026-12-17 this helper PUT `{'sponsored': true}` here — restoring
  // what was then the default, in case an earlier run had switched it off in
  // settings. The default flipped when partner messages became an opt-in, and
  // the line flipped with it: from restoring the clean state to quietly
  // GRANTING a marketing consent two seconds before the drive asserts that
  // nobody has. Clean now means NOT consented, and the fixture's
  // `--reset-account` puts the row there; nothing to do here.
}

/// Email → "Send code" → the code the server just minted (hand-off) → verify.
Future<void> _signInThroughUi(WidgetTester tester, {required String email}) async {
  await _waitFor(tester, find.byType(OnboardScreen));
  await _settle(tester);
  await tester.tap(find.byType(MsButton).at(1));
  await _waitFor(tester, find.byType(TextField));
  await tester.enterText(find.byType(TextField).first, email);
  await tester.pump();
  FocusManager.instance.primaryFocus?.unfocus();
  await _settle(tester, 5);
  await tester.ensureVisible(find.byType(MsButton).first);
  await tester.tap(find.byType(MsButton).first);
  await _waitFor(tester, find.byType(CodeInput), timeout: const Duration(seconds: 30));
  await _settle(tester, 5);
  final code = await _obtainCode(email, start: false);
  await tester.enterText(find.byType(TextField).first, code);
}

Future<void> _drained(WidgetTester tester, AppDatabase db, {String? reason}) =>
    _waitUntil(tester, () async => await db.outboxDao.watchPendingCount().first == 0, reason: reason ?? 'outbox drained', timeout: const Duration(seconds: 45));

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('attendee flow against ${Env.apiBaseUrl}', (tester) async {
    expect(Env.backend, 'http', reason: 'run with --dart-define=BACKEND=http');
    expect(_email, isNotEmpty, reason: 'E2E_EMAIL');
    expect(_secondEmail, isNotEmpty, reason: 'E2E_SECOND_EMAIL');
    expect(_endedSessionId, isNotEmpty, reason: 'E2E_ENDED_SESSION_ID');
    final container = await bootstrap();
    container.read(reminderSchedulerProvider).promptEnabled = false;
    final db = container.read(appDatabaseProvider);
    final router = container.read(routerProvider);
    // Stream providers only resolve while something listens; keep the ones the
    // test reads back alive for the whole drive (a screen would do this in use).
    for (final provider in <ProviderListenable<Object?>>[
      sessionsProvider,
      agendaItemsProvider,
      peopleProvider,
      meetingsProvider,
      contactsProvider,
      inboxItemsProvider,
      ratingsProvider,
      profileProvider,
      eventListsProvider,
    ]) {
      container.listen(provider, (_, _) {});
    }

    // Clean start: no session, no personal rows (the shared content cache stays).
    await container.read(authRepositoryProvider).logout();
    container.read(syncEngineProvider).resetPersonal();
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const Ms27App()));
    await _waitFor(tester, find.byType(OnboardScreen));
    await _settle(tester);
    await _shot(binding, 'e2e-onboard');

    // ---- 1. Email + code (first bind → setup is required) ----
    if (_code.isNotEmpty) {
      // Pre-minted code: the email step's own request would supersede it.
      await container.read(authRepositoryProvider).verify(_email, _code);
      await container.read(syncEngineProvider).syncAfterBind();
    } else {
      await _signInThroughUi(tester, email: _email);
    }
    await _waitFor(tester, find.byType(ConsentScreen), timeout: const Duration(seconds: 30));
    await _settle(tester, 10);
    final deviceId = await container.read(secureStoreProvider).deviceId();
    final firstToken = (await container.read(secureStoreProvider).readToken())!;
    debugPrint('E2E DEVICE $deviceId');
    // The wrapper's fixture step reset this account (onboarding open, blank profile).
    final me = await _mine(container);
    expect(container.read(profileProvider).value!.workType, isEmpty, reason: 'app-e2e-fixtures.ts create --reset-account');
    // An aborted earlier run may have left agenda rows, a booking, an open meeting or a contact behind.
    await _clearServerState(me);
    await container.read(syncEngineProvider).syncAfterBind();
    await _settle(tester, 5);
    await _shot(binding, 'e2e-consent');

    // ---- 1b. The notice: nothing to answer, and no way past without it ----
    // Still a gate, for a different reason (2026-12-16). It asked two
    // questions until today; the ticket terms turned out to settle both, so
    // what is left is art. 13 — the duty to inform — and a notice nobody can
    // skip is the only kind that has been read.
    expect(find.byType(ProgramScreen), findsNothing, reason: 'the notice stands in front of the app');
    expect(
      find.descendant(of: find.byType(ConsentScreen), matching: find.byType(MsToggle)),
      findsNothing,
      reason: 'there is nothing here for her to decide any more',
    );
    // The five-sentence notice of 2026-12-17, not December 16th's four: the
    // footnote names the data controller, and no earlier wording did. This
    // is the line that catches a stale published app_texts document putting
    // the old text on screen under the new version's name.
    expect(find.textContaining('STEP A/S'), findsOneWidget, reason: 'the current notice names the controller');
    final ack = find.byKey(const ValueKey('consentAcknowledge'));
    await tester.dragUntilVisible(ack, find.byType(ListView).last, const Offset(0, -200));
    await _settle(tester, 3);
    await tester.tap(ack);
    await _waitFor(tester, find.byType(SetupScreen));
    await _drained(tester, db, reason: 'PATCH /me with the notice acknowledgement');
    final consented = (((await me.json('GET', '/me'))['account'])! as Map).cast<String, Object?>();
    // Everyone is in the attendee list: the terms cover name, company and
    // job title, and taking somebody out is an organiser action.
    expect(consented['directoryVisible'], isTrue);
    expect(consented.containsKey('leadSharingConsent'), isFalse, reason: 'a standing yes to lead sharing no longer exists — the column is gone (0049)');
    // Art. 13 leaves behind a record that she was told, and art. 5(2) asks
    // the organisers to be able to show it. This is the assertion that would
    // have caught the stamp going missing.
    expect(consented['consentAnsweredAt'], isNotNull, reason: 'the organisers must be able to show when she was told');
    expect(consented['consentVersion'], '2026-12-c', reason: 'and which wording was on screen — the current one');
    await _settle(tester, 5);
    await _shot(binding, 'e2e-setup');

    // ---- 2. Setup: work type (interests left the app 2026-12-22) ----
    final setupChips = find.descendant(of: find.byType(SetupScreen), matching: find.byType(MsChip));
    await _waitFor(tester, setupChips);
    await tester.tap(setupChips.at(0));
    await _settle(tester, 3);
    final lists = container.read(eventListsProvider).value!;
    expect(lists.workTypes.length, greaterThan(0), reason: 'GET /lists companyTypes');
    final l10n = AppLocalizations.of(rootNavigatorKey.currentContext!);
    // ONE switch on this screen since 2026-12-17, and it is the one real
    // question here: partner messages are marketing, so they are an opt-IN.
    // It must start OFF — a pre-ticked consent is no consent — and this
    // drive answers yes, so the whole consent chain is exercised: the tap,
    // the outbox, the stamp on the server.
    final partnerToggle = find.byKey(const ValueKey('setupPartnerMessages'));
    await tester.ensureVisible(partnerToggle);
    await _settle(tester, 2);
    expect(
      tester.widget<MsToggleRow>(partnerToggle).value,
      isFalse,
      reason: 'marketing starts off; nobody has said yes yet',
    );
    await tester.tap(find.descendant(of: partnerToggle, matching: find.byType(MsToggle)));
    await _settle(tester, 3);
    await _shot(binding, 'e2e-setup-filled');
    await tester.ensureVisible(find.byType(MsButton).last);
    await tester.tap(find.byType(MsButton).last);
    await _waitFor(tester, find.byType(ProgramScreen));
    await _drained(tester, db, reason: 'PATCH /me + POST /me/onboarding/complete');
    final meBody = await me.json('GET', '/me');
    final meAccount = (meBody['account']! as Map).cast<String, Object?>();
    expect(meBody['onboardingCompleted'], isTrue);
    expect(meAccount['directoryVisible'], isTrue);
    expect(meAccount['workType'], lists.workTypes.first.id);
    expect(meAccount['interests'], isEmpty, reason: 'retired 2026-12-22; the key stays on the wire, always empty');
    // Her yes to partner messages, read back from the server. The moment and
    // the wording are stamped server-side (consent-text.int.test.ts proves
    // that); what the drive proves is the live chain from a thumb on the
    // switch to a flag the push pipeline will honour.
    final setupPrefs = await me.json('GET', '/me/prefs');
    expect(setupPrefs['sponsored'], isTrue, reason: 'the opt-in she gave on setup reached the server');

    // ---- 3. Programme from the API: this drive's own fixtures ----
    // It used to assert `seeded.length == 24` against the demo programme. The
    // demo sessions were removed on 2026-12-15 and the real programme is
    // maintained in the portal, so a count is no longer a fact about anything
    // — and an empty list made the `every(...)` below pass vacuously. The
    // drive now asserts on the three rows app-e2e-fixtures.ts creates for it.
    await _waitUntil(tester, () async => (container.read(sessionsProvider).value ?? const []).isNotEmpty, reason: 'programme');
    final sessions = container.read(sessionsProvider).value!;
    final fixtures = sessions.where((s) => s.title.startsWith(_fixturePrefix)).toList();
    // One at a time rather than a set literal: the three ids are
    // `String.fromEnvironment` constants, so a set of them reads as duplicates
    // to the analyzer when the drive is analysed without its dart-defines.
    for (final id in <String>[_endedSessionId, _talkId, _masterclassId]) {
      expect(fixtures.any((s) => s.id == id), isTrue, reason: 'GET /program carries the fixture $id');
    }
    expect(fixtures, hasLength(3), reason: 'exactly this drive\'s own fixtures, nothing left behind');
    expect(fixtures.every((s) => s.title.isNotEmpty && s.endsAt.isAfter(s.startsAt)), isTrue);
    // Whatever else is published must still be coherent: a real programme is
    // the normal case now, and an empty one is worth failing on.
    expect(sessions.length, greaterThanOrEqualTo(fixtures.length), reason: 'GET /program sessions');
    expect(sessions.every((s) => s.title.isNotEmpty && s.endsAt.isAfter(s.startsAt)), isTrue);
    await _settle(tester, 10);
    await _shot(binding, 'e2e-program');

    // ---- 4. Add a main-stage session ----
    // Only upcoming sessions can be added (the dev clock sits at 09:28 on event day).
    final now = container.read(eventNowProvider);
    final talk = fixtures.firstWhere((s) => s.id == _talkId);
    expect(talk.startsAt.isAfter(now), isTrue, reason: 'the fixture talk must still be upcoming on the drive clock');
    expect(talk.capacity, isNull, reason: 'a main-stage talk is added, not booked');
    unawaited(router.push(Routes.session(talk.id)));
    await _waitFor(tester, find.byType(SessionScreen));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.addToMyDay));
    await tester.tap(find.widgetWithText(MsButton, l10n.addToMyDay));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.inMyDay));
    await _drained(tester, db, reason: 'PUT /me/agenda');
    final agenda1 = await me.json('GET', '/me/agenda');
    expect((agenda1['items']! as List).any((i) => (i as Map)['sessionId'] == talk.id), isTrue, reason: 'agenda lists ${talk.title}');
    await _shot(binding, 'e2e-session-added');
    router.go(Routes.program);
    await _settle(tester, 5);

    // ---- 5. Book a masterclass and watch the availability move ----
    final masterclass = fixtures.firstWhere((s) => s.id == _masterclassId);
    expect(masterclass.isMasterclass, isTrue);
    expect(masterclass.startsAt.isAfter(now), isTrue, reason: 'the fixture masterclass must still be bookable');
    expect((masterclass.capacity ?? 0) - (masterclass.baseBooked ?? 0), greaterThan(0), reason: 'free seats');
    final before = await me.json('GET', '/sessions/${masterclass.id}/availability');
    expect(before['myStatus'], isNull);
    unawaited(router.push(Routes.session(masterclass.id)));
    await _waitFor(tester, find.byType(SessionScreen));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.bookASeat));
    await tester.tap(find.widgetWithText(MsButton, l10n.bookASeat));
    await _waitFor(tester, find.text(l10n.yourSeatIsBooked));
    await _drained(tester, db, reason: 'POST /sessions/:id/book');
    final after = await me.json('GET', '/sessions/${masterclass.id}/availability');
    expect(after['myStatus'], 'booked');
    expect(after['booked'], (before['booked']! as num) + 1);
    expect(after['seatsLeft'], (before['seatsLeft']! as num) - 1);
    await container.read(cachedProgramRepositoryProvider).refreshAllAvailability();
    await _settle(tester, 10);
    expect(find.text(l10n.yourSeatIsBooked), findsOneWidget);
    await _shot(binding, 'e2e-session-booked');

    // ---- 6. My day shows both ----
    router.go(Routes.day);
    await _waitFor(tester, find.byType(MyDayScreen));
    await _waitFor(tester, find.textContaining(talk.title.split(' ').take(3).join(' ')));
    await _waitFor(tester, find.textContaining(masterclass.title.split(' ').take(3).join(' ')));
    await _settle(tester, 5);
    await _shot(binding, 'e2e-day');

    // ---- 7. Ticket: the server-minted QR payload ----
    router.go(Routes.ticket);
    await _waitFor(tester, find.byType(TicketScreen));
    await _waitFor(tester, find.byType(QrImageView));
    final session = (await container.read(authRepositoryProvider).currentSession())!;
    final serverQr = ((meBody['ticket']! as Map)['qrPayload'] as String?) ?? '';
    expect(serverQr, startsWith('MS27|'));
    expect(session.qrPayload, serverQr, reason: 'the Ticket tab renders the payload from /auth/verify or /me');
    expect(find.text(session.ticketNumber), findsWidgets);
    await _settle(tester, 5);
    await _shot(binding, 'e2e-ticket');

    // ---- 8. The second account signs in on its own device, and is listed ----
    // No opt-in step any more (2026-12-16): binding a ticket puts her in the
    // attendee list, because the terms cover name, company and job title.
    // The PATCH that used to be here would be a no-op the server ignores.
    final second = await _signInSecond();
    await container.read(directoryRepositoryProvider).refresh();
    router.go(Routes.meet);
    await _waitFor(tester, find.byType(MeetScreen));
    await _waitFor(tester, find.byType(MsAvatar));
    await _waitUntil(tester, () async => (container.read(peopleProvider).value ?? const []).any((p) => p.id == second.accountId), reason: 'directory lists ${second.displayName}');
    await _settle(tester, 5);
    await _shot(binding, 'e2e-meet');

    // ---- 9. Request a meeting (slot + a note; no lounges, 2026-12-21) ----
    // Clear an open meeting between the pair left by an aborted earlier run.
    final mine0 = await me.json('GET', '/meetings');
    for (final m in (mine0['meetings']! as List).cast<Map<Object?, Object?>>()) {
      final other = m['otherParty'] as Map?;
      final otherId = other?['id'] ?? (m['role'] == 'requester' ? m['recipientId'] : m['requesterId']);
      if (otherId == second.accountId && (m['status'] == 'requested' || m['status'] == 'accepted')) {
        await me.json('POST', '/meetings/${m['id']}/cancel', idempotent: true);
      }
    }
    await container.read(meetingRepositoryProvider).refresh();
    unawaited(router.push(Routes.person(second.accountId)));
    await _waitFor(tester, find.byType(PersonScreen));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.requestAMeeting));
    await _settle(tester, 5);
    await tester.tap(find.widgetWithText(MsButton, l10n.requestAMeeting));
    await _waitFor(tester, find.byType(MeetingRequestSheet));
    await _waitFor(tester, find.byType(MsChip));
    await _settle(tester, 10);
    // The note is the "where" now — prove it survives the round trip.
    await tester.enterText(find.descendant(of: find.byType(MeetingRequestSheet), matching: find.byType(TextField)).last, 'E2E: see you by the coffee bar');
    await _settle(tester, 3);
    await _shot(binding, 'e2e-request');
    final send = find.descendant(of: find.byType(MeetingRequestSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(send);
    await _settle(tester, 3);
    await tester.tap(send);
    await _waitFor(tester, find.text(l10n.requestSent));
    await _drained(tester, db, reason: 'POST /meetings');
    final requested = (container.read(meetingsProvider).value ?? const <Meeting>[]).where((m) => m.personId == second.accountId).single;
    expect(requested.id, isNot(startsWith('local-')), reason: 'the server id replaced the optimistic one');
    expect(requested.status, MeetingStatus.pending);
    expect(requested.tableNo, isNull, reason: 'no location was sent, so no table was held');
    expect(requested.location, isEmpty);
    expect(requested.note, 'E2E: see you by the coffee bar');
    await _settle(tester, 5);
    await _shot(binding, 'e2e-request-sent');

    // ---- 10. The second account accepts; the app sees the confirmed meeting ----
    final theirs = await second.api.json('GET', '/meetings');
    final incoming = (theirs['meetings']! as List).cast<Map<Object?, Object?>>().firstWhere((m) => m['id'] == requested.id);
    expect(incoming['role'], 'recipient');
    expect(incoming['status'], 'requested');
    final accepted = await second.api.json('POST', '/meetings/${requested.id}/accept', idempotent: true);
    expect(accepted['status'], 'accepted');
    await container.read(meetingRepositoryProvider).refresh();
    await _waitFor(tester, find.descendant(of: find.byType(PersonScreen), matching: find.byType(MsTag)));
    await _waitFor(tester, find.widgetWithText(MsButton, l10n.message));
    await _settle(tester, 5);
    await _shot(binding, 'e2e-person-accepted');

    // ---- 11. Chat both ways ----
    unawaited(router.push(Routes.chat(second.accountId)));
    await _waitFor(tester, find.byType(ChatScreen));
    final quick = find.descendant(of: find.byType(ChatScreen), matching: find.byType(MsChip));
    await _waitFor(tester, quick);
    await _settle(tester, 5);
    await tester.tap(quick.first);
    await _drained(tester, db, reason: 'POST /meetings/:id/messages');
    final theirView = await second.api.json('GET', '/meetings/${requested.id}/messages');
    final theirMessages = (theirView['messages']! as List).cast<Map<Object?, Object?>>();
    expect(theirMessages.where((m) => m['kind'] == 'quick').length, 1, reason: 'the quick reply reached the server once');
    const reply = 'Hello from the second account';
    await second.api.json('POST', '/meetings/${requested.id}/messages', body: {'body': reply}, idempotent: true, expect: const [201]);
    await container.read(chatRepositoryProvider).refresh(requested.id);
    await _waitFor(tester, find.text(reply));
    container.listen(chatMessagesProvider(requested.id), (_, _) {});
    await _settle(tester, 5);
    final bubbles = container.read(chatMessagesProvider(requested.id)).value!;
    expect(bubbles.where((m) => m.fromMe).length, 1);
    expect(bubbles.where((m) => !m.fromMe && m.body == reply).length, 1);
    await _settle(tester, 5);
    await _shot(binding, 'e2e-chat');

    // ---- 12. Contact exchange with the second account's code → People I met ----
    final contact = await container.read(contactRepositoryProvider).scan('ms27://c/${second.contactCode}');
    expect(contact.person.id, second.accountId);
    router.go(Routes.meet);
    await _settle(tester, 5);
    unawaited(router.push(Routes.met));
    await _waitFor(tester, find.byType(PeopleIMetScreen));
    await _waitFor(tester, find.textContaining(second.displayName.split(' ').first));
    await _settle(tester, 5);
    await _shot(binding, 'e2e-met');

    // ---- 13. Inbox: the acceptance (and the chat ping) ----
    final inboxEnd = DateTime.now().add(const Duration(seconds: 60));
    var inboxOk = false;
    while (!inboxOk && DateTime.now().isBefore(inboxEnd)) {
      await container.read(inboxRepositoryProvider).refresh();
      await _settle(tester, 5);
      inboxOk = (container.read(inboxItemsProvider).value ?? const <InboxItem>[]).any((i) => i.kind.isMeeting);
    }
    if (!inboxOk) {
      final page = await container.read(inboxApiProvider).fetchInbox();
      debugPrint('E2E inbox api: ${[for (final i in page.items) '${i.kind.name}:${i.title}']}');
      debugPrint('E2E inbox provider: ${container.read(inboxItemsProvider)}');
      debugPrint('E2E inbox db: ${[for (final i in await db.inboxDao.watchAll().first) '${i.kind.name}:${i.title}']}');
      fail('inbox meeting item after the accept not seen within 60 s');
    }
    router.go(Routes.inbox);
    await _waitFor(tester, find.byType(InboxScreen));
    await _settle(tester, 8);
    await _shot(binding, 'e2e-inbox');

    // ---- 13b. A stand scans her badge, and she answers on her own phone ----
    /**
     * Both halves now (2026-12-17).
     *
     * The fixture used to plant the pending row, so no account in the whole
     * drive ever held `exhibitor_staff` and `POST /leads/scan` — where every
     * lead in the app begins, and the only place that role is enforced — was
     * never called here at all. The fixture now makes the stand and promotes
     * the SECOND account to its staff; the scan below is the real request,
     * made with that account's own token against her real check-in QR.
     */
    expect(_scanQr, isNotEmpty, reason: 'the fixture must hand over her check-in QR');
    final scanned = await second.api.json('POST', '/leads/scan', body: {'qrPayload': _scanQr}, idempotent: true, expect: [201]);
    expect(scanned['decision'], 'pending', reason: 'a scan asks the attendee; it does not take');
    expect(scanned['consentGranted'], false);
    expect(scanned['sharedFields'], isNull, reason: 'and it carries nothing of hers until she says yes');
    debugPrint('E2E SCAN ${scanned['id']} → ${scanned['decision']}');

    await container.read(leadRequestRepositoryProvider).refresh();
    await _settle(tester, 5);
    final waiting = container.read(leadRequestsProvider).value ?? const <LeadRequest>[];
    expect(waiting, hasLength(1), reason: 'GET /me/leads shows the stand waiting');
    final stand = waiting.first;

    // Nothing has reached the stand yet.
    final beforeYes = (await me.json('GET', '/me/shared-with'))['companies']! as List;
    expect(beforeYes.any((c) => (c! as Map)['id'] == stand.companyId), isFalse, reason: 'a scan shares nothing on its own');

    // The bar is the path that works with notifications switched off.
    router.go(Routes.program);
    await _waitFor(tester, find.byType(ProgramScreen));
    await _settle(tester, 5);
    await _waitFor(tester, find.byKey(const ValueKey('leadRequestBar')));
    await _shot(binding, 'e2e-lead-bar');
    await tester.tap(find.byKey(const ValueKey('leadRequestBar')));
    await _waitFor(tester, find.byType(LeadRequestsScreen));
    await _settle(tester, 5);
    await tester.tap(find.byKey(ValueKey('leadRequest-${stand.id}')));
    await _settle(tester, 5);
    // The stand is named and every field it would get is on screen, which is
    // what makes the yes an informed one.
    expect(find.text(stand.companyName), findsWidgets);
    expect(find.text(stand.willShare.email), findsOneWidget);
    await _shot(binding, 'e2e-lead-request');
    await tester.tap(find.byKey(const ValueKey('leadRequestApprove')));
    await _settle(tester, 5);
    await _drained(tester, db, reason: 'POST /me/leads/{id}/decision');

    final afterYes = (await me.json('GET', '/me/shared-with'))['companies']! as List;
    expect(afterYes.any((c) => (c! as Map)['id'] == stand.companyId), isTrue, reason: 'her yes is what releases the address');
    await container.read(leadRequestRepositoryProvider).refresh();
    await _settle(tester, 3);
    expect(container.read(leadRequestsProvider).value, isEmpty, reason: 'and the request leaves her list');
    expect(find.byKey(const ValueKey('leadRequestBar')), findsNothing);

    // ---- 13c. And she takes the yes back (art. 7(3), 2026-12-22) ----
    final sharedLeadId = ((afterYes.firstWhere((c) => (c! as Map)['id'] == stand.companyId)! as Map))['leadId'] as String;
    await container.read(notificationPrefsRepositoryProvider).refresh();
    router.go(Routes.settings);
    await _waitFor(tester, find.byType(SettingsScreen));
    final withdrawBtn = find.byKey(ValueKey('withdrawShare-$sharedLeadId'));
    await _waitFor(tester, withdrawBtn);
    await tester.ensureVisible(withdrawBtn);
    await _settle(tester, 3);
    await _shot(binding, 'e2e-shared-with');
    await tester.tap(withdrawBtn);
    await _settle(tester, 3);
    await _shot(binding, 'e2e-withdraw-dialog');
    await tester.tap(find.text(l10n.sharedWithWithdrawConfirm));
    await _drained(tester, db, reason: 'DELETE /me/leads/{id}/consent');
    final afterWithdraw = (await me.json('GET', '/me/shared-with'))['companies']! as List;
    expect(afterWithdraw.any((c) => (c! as Map)['id'] == stand.companyId), isFalse, reason: 'the withdrawal empties her list');
    // The stand's own list loses her details the same moment.
    final standLeads = (await second.api.json('GET', '/leads'))['leads']! as List;
    expect(standLeads.any((l) => (l! as Map)['id'] == sharedLeadId), isFalse, reason: "and the sponsor's list loses the row");
    router.go(Routes.program);
    await _waitFor(tester, find.byType(ProgramScreen));

    // ---- 14. Rating of the ended ZZ-TEST-E2E session ----
    await container.read(agendaRepositoryProvider).add(_endedSessionId);
    await _drained(tester, db, reason: 'PUT /me/agenda (ended session)');
    final clock = container.read(eventClockProvider) as OverridableEventClock;
    clock.setEventDayTime(mins('24:00'));
    router.go(Routes.program);
    await _settle(tester, 5);
    unawaited(router.push(Routes.session(_endedSessionId)));
    await _waitFor(tester, find.byType(SessionScreen));
    final rateCta = find.descendant(of: find.byType(SessionRatingBlock), matching: find.byType(MsButton));
    await _waitFor(tester, rateCta);
    await tester.ensureVisible(rateCta);
    await tester.tap(rateCta);
    await _waitFor(tester, find.byType(RateSheet));
    await _settle(tester, 8);
    await tester.tap(find.bySemanticsLabel(l10n.rateNStars(5)));
    await _settle(tester, 3);
    await tester.tap(find.descendant(of: find.byType(RateSheet), matching: find.byType(MsChip)).first);
    await _settle(tester, 3);
    await _shot(binding, 'e2e-rate-sheet');
    final sendRating = find.descendant(of: find.byType(RateSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(sendRating);
    await tester.tap(sendRating);
    await _drained(tester, db, reason: 'PUT /sessions/:id/rating');
    final ratings = await me.json('GET', '/me/ratings');
    final mineRating = (ratings['ratings']! as List).cast<Map<Object?, Object?>>().firstWhere((r) => r['sessionId'] == _endedSessionId);
    expect(mineRating['stars'], 5);
    expect((mineRating['tags']! as List).length, 1);
    await container.read(ratingRepositoryProvider).refresh();
    await _waitFor(tester, find.byType(MsStars));
    await _settle(tester, 5);
    await _shot(binding, 'e2e-session-rated');

    // ---- 15. NPS ----
    router.go(Routes.more);
    await _settle(tester, 5);
    unawaited(showNpsSheet(rootNavigatorKey.currentContext!));
    await _waitFor(tester, find.byType(NpsSheet));
    await _settle(tester, 8);
    await tester.tap(find.descendant(of: find.byType(NpsSheet), matching: find.text('9')));
    await _settle(tester, 3);
    final sendNps = find.descendant(of: find.byType(NpsSheet), matching: find.byType(MsButton)).last;
    await tester.ensureVisible(sendNps);
    await tester.tap(sendNps);
    await _drained(tester, db, reason: 'PUT /me/nps');
    expect(find.byType(NpsSheet), findsNothing);
    final nps = await me.json('GET', '/me/nps');
    expect((nps['nps']! as Map)['score'], 9);

    // ---- 16. Settings: mute sponsored pushes → PUT /me/prefs → read back ----
    router.go(Routes.settings);
    await _waitFor(tester, find.byType(SettingsScreen));
    final toggles = find.descendant(of: find.byType(NotificationsSection), matching: find.byType(MsToggle));
    await _waitFor(tester, toggles);
    final sponsoredToggle = toggles.at(4);
    await tester.ensureVisible(sponsoredToggle);
    await _settle(tester, 5);
    final wasOn = (await container.read(notificationPrefsRepositoryProvider).current())['sponsored'] ?? true;
    await tester.tap(sponsoredToggle);
    await _drained(tester, db, reason: 'PUT /me/prefs');
    final prefs = await me.json('GET', '/me/prefs');
    expect(prefs['sponsored'], !wasOn);
    expect(prefs['meetings'], isTrue);
    await container.read(notificationPrefsRepositoryProvider).refresh();
    await _settle(tester, 5);
    expect((await container.read(notificationPrefsRepositoryProvider).current())['sponsored'], !wasOn, reason: 'the local copy follows the server');
    await _shot(binding, 'e2e-settings');

    // ---- 17. Sign out (the second account too) ----
    await second.api.json('POST', '/auth/logout', expect: const [200, 204]);
    await container.read(authRepositoryProvider).logout();
    container.read(syncEngineProvider).resetPersonal();
    await _waitFor(tester, find.byType(OnboardScreen));
    expect((await container.read(secureStoreProvider).readToken()) ?? '', isEmpty);
    expect(container.read(agendaItemsProvider).value ?? const [], isEmpty, reason: 'personal rows are cleared on sign-out');
    await _settle(tester, 5);
    await _shot(binding, 'e2e-signed-out');

    // ---- 18. Sign in again on the same device: the session rotates, setup is skipped, data comes back ----
    await _signInThroughUi(tester, email: _email);
    await _waitFor(tester, find.byType(ProgramScreen), timeout: const Duration(seconds: 30));
    expect(find.byType(SetupScreen), findsNothing, reason: 'onboarding was completed earlier');
    expect(await container.read(secureStoreProvider).deviceId(), deviceId, reason: 'same device');
    final secondToken = (await container.read(secureStoreProvider).readToken())!;
    expect(secondToken, isNot(firstToken), reason: 're-bind rotates the session token');
    final rotated = _Api(token: firstToken, deviceId: deviceId);
    expect((await rotated.call('GET', '/me')).statusCode, 401, reason: 'the old token is revoked');
    await container.read(syncEngineProvider).syncAfterBind();
    final me2 = await _mine(container);
    expect((await me2.json('GET', '/me'))['onboardingCompleted'], isTrue);
    final profile = container.read(profileProvider).value!;
    expect(profile.onboarded, isTrue);
    await _waitUntil(tester, () async => (container.read(agendaItemsProvider).value ?? const []).length >= 3, reason: 'agenda from the server (added + booked + ended)');
    final agenda = container.read(agendaItemsProvider).value!;
    expect(agenda.where((a) => a.kind == AgendaKind.booked).map((a) => a.sessionId), [masterclass.id]);
    expect(agenda.where((a) => a.kind == AgendaKind.added).map((a) => a.sessionId).toSet(), {talk.id, _endedSessionId});
    await _settle(tester, 10);
    await _shot(binding, 'e2e-relogin-program');
    router.go(Routes.day);
    await _waitFor(tester, find.byType(MyDayScreen));
    await _settle(tester, 8);
    await _shot(binding, 'e2e-relogin-day');
    final meetings = container.read(meetingsProvider).value ?? const <Meeting>[];
    expect(meetings.where((m) => m.id == requested.id && m.status == MeetingStatus.accepted).length, 1, reason: 'the accepted meeting survived');
    final contacts = container.read(contactsProvider).value ?? const <Contact>[];
    expect(contacts.map((c) => c.personId), contains(second.accountId), reason: 'People I met survived the re-bind');
    final ratings2 = container.read(ratingsProvider).value ?? const <Rating>[];
    expect(ratings2.where((r) => r.sessionId == _endedSessionId && r.stars == 5).length, 1);
    expect((await container.read(notificationPrefsRepositoryProvider).current())['sponsored'], !wasOn);
    unawaited(router.push(Routes.met));
    await _waitFor(tester, find.byType(PeopleIMetScreen));
    await _settle(tester, 8);
    await _shot(binding, 'e2e-relogin-met');

    // ---- 19. Leave the branch as we found it (the account stays bound, like a real device) ----
    await _clearServerState(me2);
    final left = await me2.json('GET', '/me/agenda');
    expect(left['items'], isEmpty);
    expect(left['bookings'], isEmpty);
  });
}
