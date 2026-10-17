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
import 'package:ms27_app/features/contacts/data/cached_contact_repository.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:ms27_app/features/inbox/data/cached_inbox_repository.dart';
import 'package:ms27_app/features/meet/data/cached_directory_repository.dart';
import 'package:ms27_app/features/meet/data/cached_meeting_repository.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';
import 'package:ms27_app/features/program/data/cached_program_repository.dart';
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
}) => Session(
  id: id,
  kind: kind,
  title: title.isEmpty ? id : title,
  who: who,
  startMin: mins(t),
  endMin: mins(e),
  loc: 'main',
  interests: interests,
  track: track,
  room: room,
  capacity: capacity,
  baseBooked: base,
);

const testLists = EventLists(
  tracks: [LabelledId(id: 'pm', label: 'Performance & Monetization'), LabelledId(id: 'dt', label: 'Data, Tech & Measurement')],
  interests: [LabelledId(id: 'data', label: 'Data & measurement'), LabelledId(id: 'prog', label: 'Programmatic')],
  workTypes: [LabelledId(id: 'adv', label: 'Advertiser')],
);

/// Riverpod overrides that make a screen fully testable without Drift or the mock
/// server. [agendaRepo] receives the writes (mock it with mocktail).
List<Override> screenOverrides({
  required List<Session> sessions,
  List<AgendaItem> agenda = const [],
  Map<String, MasterclassAvailability> availability = const {},
  Profile profile = const Profile(name: 'Ulrik Kristensen', onboarded: true),
  String now = '09:28',
  CachedAgendaRepository? agendaRepo,
}) {
  ensureTimeZones();
  final clock = OverridableEventClock(defaultMinutes: mins(now));
  return [
    sessionsProvider.overrideWith((_) => Stream.value(sessions)),
    eventListsProvider.overrideWith((_) => Stream.value(testLists)),
    agendaItemsProvider.overrideWith((_) => Stream.value(agenda)),
    availabilityProvider.overrideWith((_) => Stream.value(availability)),
    peopleProvider.overrideWith((_) => Stream.value(const <Person>[])),
    meetingsProvider.overrideWith((_) => Stream.value(const <Meeting>[])),
    contactsProvider.overrideWith((_) => Stream.value(const <Contact>[])),
    inboxUnreadProvider.overrideWith((_) => Stream.value(0)),
    profileProvider.overrideWith((_) => Stream.value(profile)),
    uiLanguageCodeProvider.overrideWithValue('en'),
    eventClockProvider.overrideWithValue(clock),
    nowProvider.overrideWith((_) => Stream.value(EventDate.at(mins(now)))),
    agendaFailuresProvider.overrideWith((_) => const Stream<AgendaFailure>.empty()),
    if (agendaRepo != null) cachedAgendaRepositoryProvider.overrideWithValue(agendaRepo),
  ];
}

Future<void> pumpScreen(WidgetTester tester, Widget screen, {required List<Override> overrides}) async {
  ensureTimeZones();
  // Tall phone so lazily built slivers are all on screen.
  tester.view.physicalSize = const Size(430, 2600);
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
        routerConfig: router,
        builder: (_, child) => MsOverlayHost(child: child!),
      ),
    ),
  );
  // Not pumpAndSettle: the live badge pulses forever.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}
