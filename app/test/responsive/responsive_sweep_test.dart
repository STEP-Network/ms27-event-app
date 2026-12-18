import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/app/current_location.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/storage/prefs.dart';
import 'package:ms27_app/core/widgets/ms_sheet.dart';
import 'package:ms27_app/features/agenda/presentation/my_day_screen.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/auth/domain/auth_repository.dart';
import 'package:ms27_app/features/checkin/data/checkin_repository.dart';
import 'package:ms27_app/features/checkin/presentation/checkin_screen.dart';
import 'package:ms27_app/features/contacts/presentation/people_i_met_screen.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:ms27_app/features/content/presentation/app_text.dart';
import 'package:ms27_app/features/inbox/presentation/inbox_screen.dart';
import 'package:ms27_app/features/info/presentation/practical_info_screen.dart';
import 'package:ms27_app/features/leads/data/lead_request_repository.dart';
import 'package:ms27_app/features/leads/presentation/lead_requests_screen.dart';
import 'package:ms27_app/features/leads/presentation/leads_screen.dart';
import 'package:ms27_app/features/meet/presentation/chat_screen.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';
import 'package:ms27_app/features/meet/presentation/person_screen.dart';
import 'package:ms27_app/features/more/presentation/more_providers.dart';
import 'package:ms27_app/features/more/presentation/more_screen.dart';
import 'package:ms27_app/features/more/presentation/settings_account.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/nps/presentation/nps_sheet.dart';
import 'package:ms27_app/features/onboarding/application/auth_flow_controller.dart';
import 'package:ms27_app/features/onboarding/presentation/consent_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_screen.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';
import 'package:ms27_app/features/partners/presentation/partners_screen.dart';
import 'package:ms27_app/features/profile/presentation/profile_screen.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';
import 'package:ms27_app/features/safety/presentation/blocked_screen.dart';
import 'package:ms27_app/features/ticket/presentation/ticket_screen.dart';
import 'package:ms27_app/features/venue/presentation/venue_map_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../support/pump_app.dart';

class _AuthRepo extends Mock implements AuthRepository {}

class _CheckinRepo extends Mock implements CheckinRepository {}

/// The responsive sweep: every reachable screen, on every phone the stores
/// still sell, at the text sizes iOS and Android actually offer.
///
/// Every other widget test runs on ONE canvas — 430 × 2600 at 100% text —
/// where nothing can overflow (`pumpScreen`'s default, by design). This file
/// is the counterweight. It asserts nothing about behaviour; a RenderFlex /
/// RenderConstrainedOverflowBox overflow throws through FlutterError.onError,
/// and flutter_test fails the test on its own. A screen passes when it merely
/// LAYS OUT everywhere.
///
/// Sizes: iPhone SE 1st gen (320×568, the narrowest iOS target), the compact
/// Android baseline (360×640), iPhone SE 2/3 (375×667), iPhone 15/16 (390×844)
/// and Pro Max (430×932). Text scales: 1.3 ("Large" on both platforms) and 2.0
/// (the a11y drive's setting) on the two narrowest, where room runs out first.
void main() {
  const phones = <String, Size>{
    '320x568': Size(320, 568),
    '360x640': Size(360, 640),
    '375x667': Size(375, 667),
    '390x844': Size(390, 844),
    '430x932': Size(430, 932),
  };
  const scaled = <(String, Size, double)>[
    ('320x568 @1.3x', Size(320, 568), 1.3),
    ('320x568 @2.0x', Size(320, 568), 2.0),
    ('375x667 @1.3x', Size(375, 667), 1.3),
    ('375x667 @2.0x', Size(375, 667), 2.0),
  ];

  // ---- the richest fixture that renders every card variant at once ----
  final sessions = [
    makeSession('m1', '09:00', '09:30', title: 'Welcome to Media Summit', who: 'Hosts'),
    makeSession('m3', '09:40', '10:10', title: 'Attention is the new currency — measurement after the cookie', who: 'Karen Nelson-Field, Amplified Intelligence', interests: ['data']),
    makeSession('b2', '10:30', '11:00', kind: SessionKind.breakout, title: 'Retail media networks in the Nordics', track: 'pm', interests: ['retail']),
    makeSession('mc2', '11:15', '12:15', kind: SessionKind.masterclass, title: 'Attention metrics in practice', room: 'Charlie', capacity: 49, base: 37),
  ];
  const agenda = [AgendaItem(sessionId: 'm1', kind: AgendaKind.added), AgendaItem(sessionId: 'm3', kind: AgendaKind.added), AgendaItem(sessionId: 'mc2', kind: AgendaKind.booked)];
  const availability = {'mc2': MasterclassAvailability(sessionId: 'mc2', capacity: 49, bookedByOthers: 37)};
  const session = AuthSession(accountId: 'acc', email: 'maria.skovgaard@stepnetwork.dk', qrPayload: 'MS27|04817|MOCKMOCKMOCKMOCK', ticketType: 'Summit pass');
  const profile = Profile(name: 'Ulrik Kristensen', company: 'STEP Network', title: 'Commercial Director, Publishing', onboarded: true, interests: ['data', 'prog', 'retail']);
  const meeting = Meeting(id: 'mt-p1', personId: 'p1', direction: MeetingDirection.outgoing, status: MeetingStatus.accepted, startMin: 840, location: 'Meeting lounge A, expo floor');
  final chats = {
    'mt-p1': [
      ChatMessage(id: 'a', meetingId: 'mt-p1', fromMe: true, body: 'On my way — the keynote ran a few minutes over', createdAt: DateTime(2027, 1, 28, 13, 50)),
      ChatMessage(id: 'b', meetingId: 'mt-p1', fromMe: false, body: 'No stress, I grabbed the corner table by the window', createdAt: DateTime(2027, 1, 28, 13, 51)),
    ],
  };
  final inbox = [
    InboxItem(id: 'sp1', kind: InboxKind.sponsored, sponsor: 'Adform', title: 'Meet Adform at the expo — live attention demos all day', body: 'Drop by stand 14 for a demo.', createdAt: DateTime(2027, 1, 28, 9), deepLink: 'ms27://more/inbox', pushId: 'push-sp1'),
    InboxItem(id: 'n3', kind: InboxKind.request, title: 'Jonas Sørensen wants to meet', body: 'Proposed 12:30 at the coffee bar.', createdAt: DateTime(2027, 1, 27, 18), personId: 'p2', deepLink: 'ms27://meet/person/p2'),
    InboxItem(id: 'n2', kind: InboxKind.seat, title: 'Seat booked', body: 'Charlie at 11:15.', createdAt: DateTime(2027, 1, 27, 12), read: true, sessionId: 'mc2'),
  ];
  final contacts = [Contact(person: testPeople[0], metAt: DateTime(2027, 1, 28, 9, 28)), Contact(person: testPeople[1], metAt: DateTime(2027, 1, 28, 10, 2), note: 'Follow up on the retail media panel')];
  final leads = [
    Lead(
      id: 'lead-1',
      ticketId: '6f1a2b3c-0000-4000-8000-000000000000',
      decision: LeadDecision.approved,
      consentGranted: true,
      sharedFields: const LeadSharedFields(name: 'Mette Holm', title: 'Head of Media', company: 'Carat', email: 'mette@carat.example'),
      rating: 'hot',
      scannedAt: DateTime(2027, 1, 28, 9, 12),
    ),
    Lead(id: 'lead-2', ticketId: 'abcdef12-1111-4000-8000-000000000000', attendeeId: 'a2', scannedAt: DateTime(2027, 1, 28, 9, 15)),
  ];
  final leadRequest = LeadRequest(
    id: 'lead-9',
    companyId: 'c1',
    companyName: 'Adform',
    scannedAt: DateTime(2027, 1, 28, 10, 15),
    willShare: const LeadSharedFields(name: 'Mette Holm', title: 'Head of Media', company: 'DR', email: 'mette@dr.dk'),
  );
  final practicalInfo = PracticalInfo.fromJson({
    'hero': {
      'date': {'en': 'Thursday 28 January 2027'},
      'venue': {'en': 'The Hangar, Comfort Hotel Copenhagen Airport'},
      'doors': {'en': 'Doors open 08:00. Programme starts 09:00.'},
    },
    'sections': [
      {
        'title': {'en': 'Getting there'},
        'rows': [
          {'icon': 'map', 'title': {'en': 'Metro and train'}, 'body': {'en': 'Take the M2 metro towards the airport and get off at Femøren.'}, 'action': {'type': 'url', 'value': 'https://example.com'}},
          {'icon': 'day', 'title': {'en': 'By car'}, 'body': {'en': 'Parking details to be confirmed.'}},
        ],
      },
    ],
    'note': {'en': 'Items marked "to be confirmed" are filled in by the organisers.'},
  });
  final venueMap = VenueMap.fromJson({
    'floors': [
      {
        'id': 'expo',
        'name': {'en': 'Expo floor'},
        'aspect': 1.4,
        'areas': [
          {'id': 'main', 'name': {'en': 'Main Stage'}, 'kind': 'stage', 'x': 0.05, 'y': 0.05, 'w': 0.4, 'h': 0.3},
          {'id': 'lounge-a', 'name': {'en': 'Meeting lounge A'}, 'kind': 'lounge', 'x': 0.55, 'y': 0.1, 'w': 0.3, 'h': 0.2},
          {'id': 'stand-14', 'name': {'en': 'Adform'}, 'sub': {'en': 'Stand 14'}, 'kind': 'stand', 'x': 0.1, 'y': 0.55, 'w': 0.2, 'h': 0.2},
        ],
      },
    ],
    'note': {'en': 'Temporary plan — stands may still move.'},
  });
  final partners = PartnerCatalog.fromApi({
    'partners': [
      {'id': 'c1', 'name': 'Adform', 'group': 'main', 'sortOrder': 1, 'blurb': {'en': 'Global ad platform with a Nordic home.'}, 'websiteUrl': 'https://example.com', 'standNo': '14'},
      {'id': 'c2', 'name': 'Nordic Retail Group', 'group': 'partners', 'sortOrder': 2},
      {'id': 'c3', 'name': 'Amplified Intelligence', 'group': 'partners', 'sortOrder': 3},
    ],
  });

  late SharedPreferences prefs;
  late _AuthRepo authRepo;
  late _CheckinRepo checkinRepo;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    authRepo = _AuthRepo();
    checkinRepo = _CheckinRepo();
    when(() => checkinRepo.stats()).thenAnswer((_) async => const CheckinStats(tickets: 1180, checkedIn: 412, bound: 864));
  });

  List<Override> common() => [
    ...screenOverrides(
      sessions: sessions,
      agenda: agenda,
      availability: availability,
      people: testPeople,
      profile: profile,
      meetings: const [meeting],
      chats: chats,
      contacts: contacts,
      inbox: inbox,
      leads: leads,
      session: session,
      nps: const NpsAnswer(score: 9, comment: 'More retail media'),
    ),
    currentLocationProvider.overrideWith(_ProgramLocation.new),
    packageInfoProvider.overrideWith((_) async => PackageInfo(appName: 'ms27', packageName: 'dk.stepnetwork.ms27_app', version: '1.0.0', buildNumber: '1')),
    appTextsDocProvider.overrideWith((_) => Stream.value(null)),
    practicalInfoProvider.overrideWith((_) => Stream.value(practicalInfo)),
    venueMapProvider.overrideWith((_) => Stream.value(venueMap)),
    partnerCatalogProvider.overrideWith((_) => Stream.value(partners)),
    leadRequestsProvider.overrideWith((_) => Stream.value([leadRequest])),
    peopleMetCountProvider.overrideWith((_) => Stream.value(2)),
    ratedSessionsCountProvider.overrideWith((_) => Stream.value(1)),
    prefsProvider.overrideWithValue(prefs),
  ];

  // Screens that only need the shared fixture.
  final screens = <String, Widget Function()>{
    'Program': () => const ProgramScreen(),
    'Session (masterclass)': () => const SessionScreen(id: 'mc2'),
    'Session (keynote)': () => const SessionScreen(id: 'm3'),
    'My day': () => const MyDayScreen(),
    'Ticket': () => const TicketScreen(),
    'Meet': () => const MeetScreen(),
    'Person': () => const PersonScreen(id: 'p1'),
    'Chat': () => const ChatScreen(id: 'p1'),
    'Inbox': () => const InboxScreen(),
    'More': () => const MoreScreen(),
    'Settings': () => const SettingsScreen(),
    'Profile': () => const ProfileScreen(),
    'Partners': () => const PartnersScreen(),
    'Venue map': () => const VenueMapScreen(),
    'Practical info': () => const PracticalInfoScreen(),
    'Requests': () => const LeadRequestsScreen(),
    'People I met': () => const PeopleIMetScreen(),
    'Leads': () => const LeadsScreen(),
    'Blocked people': () => const BlockedScreen(),
    'Consent notice': () => const ConsentScreen(),
    'Setup': () => const SetupScreen(),
  };

  Future<void> sweep(WidgetTester tester, Widget screen, {required Size size, double textScale = 1.0, List<Override> extra = const []}) async {
    await pumpScreen(tester, screen, overrides: [...common(), ...extra], size: size, textScale: textScale);
    // A second frame so post-layout builders (scroll bars, availability
    // chips) get their chance to overflow too.
    await tester.pump(const Duration(milliseconds: 300));
  }

  for (final entry in screens.entries) {
    for (final phone in phones.entries) {
      testWidgets('${entry.key} lays out at ${phone.key}', (tester) async {
        await sweep(tester, entry.value(), size: phone.value);
      });
    }
    for (final (label, size, scale) in scaled) {
      testWidgets('${entry.key} lays out at $label', (tester) async {
        await sweep(tester, entry.value(), size: size, textScale: scale);
      });
    }
  }

  // ---- the screens and sheets that need their own harness ----

  Future<void> onboard(WidgetTester tester, Size size, double scale) => pumpScreen(
    tester,
    const OnboardScreen(),
    overrides: [
      authRepositoryProvider.overrideWithValue(authRepo),
      authFlowClockProvider.overrideWithValue(() => DateTime(2027, 1, 28, 8)),
      ...common(),
    ],
    size: size,
    textScale: scale,
  );

  Future<void> checkin(WidgetTester tester, Size size, double scale) => sweep(
    tester,
    CheckinScreen(scanner: (_, {required title, required hint}) async => null),
    size: size,
    textScale: scale,
    extra: [checkinRepositoryProvider.overrideWithValue(checkinRepo)],
  );

  Future<void> npsSheet(WidgetTester tester, Size size, double scale) async {
    await pumpScreen(
      tester,
      Scaffold(body: Builder(builder: (ctx) => TextButton(onPressed: () => showMsSheet<void>(ctx, builder: (_) => const NpsSheet()), child: const Text('open')))),
      overrides: common(),
      size: size,
      textScale: scale,
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  final harnessed = <String, Future<void> Function(WidgetTester, Size, double)>{'Onboarding': onboard, 'Check-in': checkin, 'NPS sheet': npsSheet};
  for (final entry in harnessed.entries) {
    for (final phone in phones.entries) {
      testWidgets('${entry.key} lays out at ${phone.key}', (tester) async {
        await entry.value(tester, phone.value, 1.0);
      });
    }
    for (final (label, size, scale) in scaled) {
      testWidgets('${entry.key} lays out at $label', (tester) async {
        await entry.value(tester, size, scale);
      });
    }
  }
}

class _ProgramLocation extends CurrentLocation {
  @override
  String build() => '/program';
}
