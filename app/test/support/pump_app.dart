import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:ms27_app/app/l10n/app_localizations.dart';
import 'package:ms27_app/app/l10n/locale_setting.dart';
import 'package:ms27_app/app/theme/ms_theme.dart';
import 'package:ms27_app/core/clock/clock_providers.dart';
import 'package:ms27_app/core/clock/event_clock.dart';
import 'package:ms27_app/core/clock/event_date.dart';
import 'package:ms27_app/core/logic/time.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_overlays.dart';
import 'package:ms27_app/features/agenda/data/cached_agenda_repository.dart';
import 'package:ms27_app/features/agenda/domain/agenda_repository.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/contacts/data/cached_contact_repository.dart';
import 'package:ms27_app/features/contacts/domain/contact_repository.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:ms27_app/features/inbox/data/cached_inbox_repository.dart';
import 'package:ms27_app/features/inbox/domain/inbox_repository.dart';
import 'package:ms27_app/features/leads/data/lead_repository.dart';
import 'package:ms27_app/features/leads/data/lead_request_repository.dart';
import 'package:ms27_app/features/live/data/qa_repository.dart';
import 'package:ms27_app/features/meet/data/cached_directory_repository.dart';
import 'package:ms27_app/features/meet/data/cached_meeting_repository.dart';
import 'package:ms27_app/features/meet/data/chat_repository_impl.dart';
import 'package:ms27_app/features/meet/domain/chat_repository.dart';
import 'package:ms27_app/features/meet/domain/meeting_repository.dart';
import 'package:ms27_app/features/more/data/notification_prefs_repository.dart';
import 'package:ms27_app/features/more/domain/prefs_diff.dart';
import 'package:ms27_app/features/nps/data/nps_repository.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';
import 'package:ms27_app/features/profile/domain/profile_repository.dart';
import 'package:ms27_app/features/program/data/cached_program_repository.dart';
import 'package:ms27_app/features/program/presentation/program_cards.dart';
import 'package:ms27_app/features/ratings/data/rating_repository.dart';
import 'package:ms27_app/features/safety/data/safety_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;
import 'package:timezone/data/latest_all.dart' as tzdata;

bool _tzReady = false;

void ensureTimeZones() {
  if (_tzReady) return;
  tzdata.initializeTimeZones();
  _tzReady = true;
}

Session makeSession(
  String id,
  String t,
  String e, {
  SessionKind kind = SessionKind.main,
  String title = '',
  String who = 'Speaker to be announced',
  List<String> interests = const [],
  String? track,
  String? room,
  int? capacity,
  int? base,
  /// Midnight (event zone) of the day the `HH:MM` strings refer to.
  DateTime? day,
}) {
  ensureTimeZones();
  final anchor = day == null ? EventDate.midnight : EventDate.dayOf(day);
  return Session(
  id: id,
  kind: kind,
  title: title.isEmpty ? id : title,
  who: who,
  startsAt: EventDate.onDay(anchor, t),
  endsAt: EventDate.onDay(anchor, e),
  loc: 'main',
  interests: interests,
  track: track,
  room: room,
  capacity: capacity,
  baseBooked: base,
);
}

const testLists = EventLists(
  tracks: [LabelledId(id: 'pm', label: 'Insights, Growth & Innovation'), LabelledId(id: 'dt', label: 'Data, Tech & Measurement')],
  interests: [LabelledId(id: 'data', label: 'Data & measurement'), LabelledId(id: 'prog', label: 'Programmatic'), LabelledId(id: 'retail', label: 'Retail media')],
  workTypes: [LabelledId(id: 'adv', label: 'Advertiser')],
  groups: [LabelledId(id: 'all', label: 'Everyone'), LabelledId(id: 'adv', label: 'Advertisers'), LabelledId(id: 'agency', label: 'Agencies'), LabelledId(id: 'speaker', label: 'Speakers')],
  quickReplies: ['On my way', 'Running 5 min late', "I'm at the table"],
  meetingSlots: [645, 675, 750, 840, 900, 975],
  locations: [
    MeetingLocation(id: 'loc-1', name: 'Meeting lounge A, expo floor', tables: 12),
    MeetingLocation(id: 'loc-2', name: 'Meeting lounge B, expo floor', tables: 8),
    MeetingLocation(id: 'loc-3', name: 'Coffee bar by the Main Stage', tables: 6),
  ],
);

/// The prototype's people the social tests use.
const testPeople = [
  Person(id: 'p1', name: 'Mette Holm', role: 'Head of Media, Carat', group: 'agency', colorHex: '#1E5AC8', interests: ['prog', 'data'], busyMinutes: [840], title: 'Head of Media', company: 'Carat'),
  Person(id: 'p2', name: 'Jonas Sørensen', role: 'CMO, Nordic Retail Group', group: 'adv', colorHex: '#A069B4', interests: ['retail', 'eff'], busyMinutes: [645, 900]),
  Person(id: 'p3', name: 'Daniel Knapp', role: 'Chief Economist, IAB Europe', group: 'speaker', colorHex: '#3E7F72', interests: ['pub'], busyMinutes: [675]),
  Person(id: 'p4', name: 'Line Andersen', role: 'Programmatic Lead, Mindshare', group: 'agency', colorHex: '#6C4796', interests: ['prog', 'ai'], busyMinutes: [675, 975]),
  Person(id: 'p9', name: 'Camilla Friis', role: 'Head of Digital, Matas', group: 'adv', colorHex: '#3E7F72', interests: ['retail', 'data'], busyMinutes: [975]),
];

const testEventConfig = <String, Object?>{
  'meetingHours': {'from': '08:00', 'to': '18:30', 'stepMin': 5},
  'suggestedSlots': ['10:45', '11:15', '12:30', '14:00', '15:00', '16:15'],
  'ratingWindowClosesAt': '2027-02-04T23:59:00+01:00',
};

/// Flags for screen tests: engagement on, the kit card (needs prefs) off.
const testFeatureFlags = <String, Object?>{'kit': false, 'ratings': true, 'qa': true, 'polls': true, 'nps': true, 'leads': true, 'strip': true};

/// Riverpod overrides that make a screen fully testable without Drift or the mock
/// server. [agendaRepo] receives the writes (mock it with mocktail).
List<Override> screenOverrides({
  required List<Session> sessions,
  List<AgendaItem> agenda = const [],
  Map<String, MasterclassAvailability> availability = const {},
  Profile profile = const Profile(name: 'Ulrik Kristensen', onboarded: true),
  String now = '09:28',
  CachedAgendaRepository? agendaRepo,
  List<Person> people = const [],
  List<Meeting> meetings = const [],
  List<Contact> contacts = const [],
  List<InboxItem> inbox = const [],
  List<Recommendation> recommendations = const [],
  Map<String, List<ChatMessage>> chats = const {},
  MeetingRepository? meetingRepo,
  ChatRepository? chatRepo,
  ContactRepository? contactRepo,
  InboxRepository? inboxRepo,
  List<Rating> ratings = const [],
  Map<String, SessionLive> live = const {},
  NpsAnswer? nps,
  Map<String, bool> prefs = defaultNotificationPrefs,
  List<SharedCompany> sharedWith = const [],
  List<Lead> leads = const [],
  Map<String, Object?> flags = testFeatureFlags,
  CachedRatingRepository? ratingRepo,
  QaRepository? qaRepo,
  NpsRepository? npsRepo,
  LeadRepository? leadRepo,
  NotificationPrefsRepository? prefsRepo,
  ProfileRepository? profileRepo,
  SafetyRepository? safetyRepo,
  LeadRequestRepository? leadRequestRepo,
  List<BlockedPerson> blocked = const [],
  AuthSession? session,
  /// The app's own language setting, which is what `appText` keys off; pass
  /// `pumpScreen(locale:)` alongside it to move the ARB strings too.
  String language = 'en',
}) {
  ensureTimeZones();
  final clock = OverridableEventClock(initial: EventDate.at(mins(now)));
  return [
    sessionsProvider.overrideWith((_) => Stream.value(sessions)),
    eventListsProvider.overrideWith((_) => Stream.value(testLists)),
    agendaItemsProvider.overrideWith((_) => Stream.value(agenda)),
    availabilityProvider.overrideWith((_) => Stream.value(availability)),
    peopleProvider.overrideWith((_) => Stream.value(people)),
    meetingsProvider.overrideWith((_) => Stream.value(meetings)),
    contactsProvider.overrideWith((_) => Stream.value(contacts)),
    inboxItemsProvider.overrideWith((_) => Stream.value(inbox)),
    inboxUnreadProvider.overrideWith((_) => Stream.value(inbox.where((i) => !i.read).length)),
    serverRecommendationsProvider.overrideWith((_) => Stream.value(recommendations)),
    meetingLocationsProvider.overrideWith((_) => Stream.value(const <MeetingLocation>[])),
    eventConfigDocProvider.overrideWith((_) => Stream.value(testEventConfig)),
    featureFlagsDocProvider.overrideWith((_) => Stream.value(flags)),
    // The kit card reads shared_preferences; screens under test never show it.
    kitCardDismissedProvider.overrideWith(() => _DismissedKitCard()),
    ratingsProvider.overrideWith((_) => Stream.value(ratings)),
    ratingFailuresProvider.overrideWith((_) => const Stream<RatingFailure>.empty()),
    liveStateProvider.overrideWith((ref, id) => live[id] == null ? const Stream<SessionLive>.empty() : Stream.value(live[id]!)),
    npsAnswerProvider.overrideWith((_) => Stream.value(nps)),
    notificationPrefsProvider.overrideWith((_) => Stream.value(prefs)),
    sharedWithProvider.overrideWith((_) => Stream.value(sharedWith)),
    leadsProvider.overrideWith((_) => Stream.value(leads)),
    if (ratingRepo != null) ratingRepositoryProvider.overrideWithValue(ratingRepo),
    if (qaRepo != null) qaRepositoryProvider.overrideWithValue(qaRepo),
    if (npsRepo != null) npsRepositoryProvider.overrideWithValue(npsRepo),
    if (leadRepo != null) leadRepositoryProvider.overrideWithValue(leadRepo),
    if (prefsRepo != null) notificationPrefsRepositoryProvider.overrideWithValue(prefsRepo),
    meetingFailuresProvider.overrideWith((_) => const Stream<MeetingFailure>.empty()),
    chatPollerProvider.overrideWith((ref, id, {every = const Duration(seconds: 5)}) => const Stream<void>.empty()),
    chatMessagesProvider.overrideWith((ref, id) => Stream.value(chats[id] ?? const <ChatMessage>[])),
    if (meetingRepo != null) meetingRepositoryProvider.overrideWithValue(meetingRepo),
    if (chatRepo != null) chatRepositoryProvider.overrideWithValue(chatRepo),
    if (contactRepo != null) contactRepositoryProvider.overrideWithValue(contactRepo),
    if (inboxRepo != null) inboxRepositoryProvider.overrideWithValue(inboxRepo),
    profileProvider.overrideWith((_) => Stream.value(profile)),
    if (profileRepo != null) profileRepositoryProvider.overrideWithValue(profileRepo),
    if (safetyRepo != null) safetyRepositoryProvider.overrideWithValue(safetyRepo),
    if (leadRequestRepo != null) leadRequestRepositoryProvider.overrideWithValue(leadRequestRepo),
    blockedPeopleProvider.overrideWith((_) => Stream.value(blocked)),
    if (session != null) authSessionProvider.overrideWith((_) => Stream.value(session)),
    uiLanguageCodeProvider.overrideWithValue(language),
    eventClockProvider.overrideWithValue(clock),
    nowProvider.overrideWith((_) => Stream.value(EventDate.at(mins(now)))),
    agendaFailuresProvider.overrideWith((_) => const Stream<AgendaFailure>.empty()),
    if (agendaRepo != null) cachedAgendaRepositoryProvider.overrideWithValue(agendaRepo),
  ];
}

class _DismissedKitCard extends KitCardDismissed {
  @override
  bool build() => true;
}

/// [locale] forces the app's UI language, for a test that checks a Danish
/// string actually exists rather than falling through to English. Null keeps
/// the platform default, which is what every other test wants.
///
/// [size] and [textScale] exist for the responsive sweep (2026-12-18): the
/// defaults — the widest phone on an artificially tall canvas, at 100% text —
/// are deliberately the one combination where nothing can overflow, which is
/// why every screen test can assert behaviour without fighting layout. A test
/// that wants to prove a screen SURVIVES a small phone or a large accessibility
/// text size passes them explicitly.
Future<void> pumpScreen(
  WidgetTester tester,
  Widget screen, {
  required List<Override> overrides,
  Locale? locale,
  // Tall phone so lazily built slivers are all on screen.
  Size size = const Size(430, 2600),
  double textScale = 1.0,
}) async {
  ensureTimeZones();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(routes: [GoRoute(path: '/', builder: (_, _) => screen)]);
  await tester.pumpWidget(
    // A fresh key forces a new container; ProviderScope ignores changed overrides
    // when the element is merely updated.
    ProviderScope(
      key: UniqueKey(),
      overrides: overrides,
      child: MaterialApp.router(
        theme: msLightTheme(),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          // Linear, like the a11y drive's TEXT_SCALE: the sweep's findings must
          // not depend on the platform's nonlinear curve.
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
          child: MsOverlayHost(child: child!),
        ),
      ),
    ),
  );
  // Not pumpAndSettle: the live badge pulses forever.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}
