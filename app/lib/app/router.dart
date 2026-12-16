import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/deeplinks/payload_router.dart';
import '../features/agenda/presentation/my_day_screen.dart';
import '../features/auth/data/auth_repository_impl.dart';
import '../features/checkin/presentation/checkin_screen.dart';
import '../features/contacts/presentation/people_i_met_screen.dart';
import '../features/content/data/cached_content_repository.dart';
import '../features/content/presentation/forced_update_screen.dart';
import '../features/dev/gallery_screen.dart';
import '../features/inbox/presentation/inbox_screen.dart';
import '../features/info/presentation/practical_info_screen.dart';
import '../features/kit/presentation/kit_screen.dart';
import '../features/leads/presentation/lead_requests_screen.dart';
import '../features/leads/presentation/leads_screen.dart';
import '../features/meet/presentation/chat_screen.dart';
import '../features/meet/presentation/meet_screen.dart';
import '../features/meet/presentation/person_screen.dart';
import '../features/more/presentation/more_screen.dart';
import '../features/more/presentation/settings_screen.dart';
import '../features/onboarding/presentation/consent_screen.dart';
import '../features/onboarding/presentation/onboard_screen.dart';
import '../features/onboarding/presentation/setup_screen.dart';
import '../features/partners/presentation/partners_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/program/presentation/program_screen.dart';
import '../features/program/presentation/session_screen.dart';
import '../features/safety/presentation/blocked_screen.dart';
import '../features/ticket/presentation/ticket_screen.dart';
import '../features/venue/presentation/venue_map_screen.dart';
import 'env.dart';
import 'shell.dart';

part 'router.g.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Route names shared with deep links (`ms27://` mirrors these paths) and push
/// payloads. Only these are navigable; anything else falls back to `/program`.
abstract final class Routes {
  static const onboard = '/onboard';
  static const consent = '/consent';
  static const setup = '/setup';
  static const program = '/program';
  static const day = '/day';
  static const ticket = '/ticket';
  static const meet = '/meet';
  static const more = '/more';
  static const gallery = '/dev/gallery';
  static const profile = '$more/profile';
  static const kit = '$more/kit';
  static const partners = '$more/partners';
  static const info = '$more/info';
  static const inbox = '$more/inbox';
  static const settings = '$more/settings';
  static const blocked = '$more/blocked';
  static const leads = '$more/leads';
  /// Her side of a lead scan: the stands waiting for an answer.
  static const requests = '$more/requests';
  static const checkin = '$more/checkin';
  static const update = '/update';
  static const met = '$meet/met';

  static String session(String id, {String branch = program}) => '$branch/session/$id';
  static String person(String id, {String branch = meet}) => '$branch/person/$id';
  static String chat(String personId, {String branch = meet}) => '$branch/chat/$personId';
  static String map({String branch = program, String? loc}) => '$branch/map${loc == null ? '' : '?loc=$loc'}';
}

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final refresh = ValueNotifier(0);
  ref.listen(appGateProvider, (_, _) => refresh.value++);
  ref.listen(forcedUpdateRequiredProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.program,
    refreshListenable: refresh,
    debugLogDiagnostics: kDebugMode,
    redirect: (context, state) {
      // `ms27://…` from the OS (Flutter's built-in deep linking) arrives as the
      // full URI; translate it to the in-app route first, then gate as usual.
      if (state.uri.scheme == PayloadRouter.scheme) return PayloadRouter.resolve(state.uri) ?? Routes.program;
      final gate = ref.read(appGateProvider);
      final path = state.uri.path;
      // Below `feature_flags.minAppVersion`: nothing but the update screen.
      if (ref.read(forcedUpdateRequiredProvider)) return path == Routes.update ? null : Routes.update;
      if (path == Routes.update) return Routes.program;
      if (gate == null) return null;
      if (path.startsWith('/dev') && !Env.showDevTools) return Routes.program;
      if (!gate.bound) return path == Routes.onboard ? null : Routes.onboard;
      // The consent screen comes before "Make it yours": the buttons there
      // mean one thing only, and a saved interest must not share a tap with a
      // given consent.
      if (!gate.consentAnswered) return path == Routes.consent ? null : Routes.consent;
      if (!gate.onboarded) return path == Routes.setup ? null : Routes.setup;
      if (path == Routes.onboard || path == Routes.consent || path == Routes.setup) return Routes.program;
      // Spec §11 lists 1:1 chat as the second thing to cut under timeline
      // pressure, "feature flags, no code change". Hiding the Message button is
      // not enough: an inbox row, a push payload and an `ms27://` link all
      // arrive here instead. Closing the route closes every door at once.
      if (chatRouteBlocked(state.uri, chatEnabled: ref.read(featureFlagProvider('chat')))) return Routes.meet;
      return null;
    },
    onException: (_, state, router) => router.go(Routes.program),
    routes: [
      GoRoute(path: Routes.onboard, builder: (_, _) => const OnboardScreen()),
      GoRoute(path: Routes.consent, builder: (_, _) => const ConsentScreen()),
      GoRoute(path: Routes.setup, builder: (_, _) => const SetupScreen()),
      GoRoute(path: Routes.gallery, builder: (_, _) => const GalleryScreen()),
      GoRoute(path: Routes.update, builder: (_, _) => const ForcedUpdateScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.program,
                builder: (_, _) => const ProgramScreen(),
                routes: [..._sessionRoutes(), _mapRoute(), _inboxRoute()],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.day,
                builder: (_, _) => const MyDayScreen(),
                // `_chatRoute()` because the person screen lives here too, and
                // its Message button pushes into the branch it was opened from
                // (`meeting_actions._branch`). Without it, Message from My day
                // hit no route and `onException` threw the user to /program.
                routes: [..._sessionRoutes(), _personRoute(), _chatRoute(), _mapRoute()],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.ticket,
                builder: (_, _) => const TicketScreen(),
                routes: [_mapRoute(), _infoRoute()],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.meet,
                builder: (_, _) => const MeetScreen(),
                routes: [_personRoute(), _chatRoute(), _metRoute()],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.more,
                builder: (_, _) => const MoreScreen(),
                routes: [
                  _inboxRoute(),
                  _mapRoute(),
                  GoRoute(path: 'partners', builder: (_, s) => PartnersScreen(openId: s.uri.queryParameters['id'])),
                  _infoRoute(),
                  GoRoute(path: 'profile', builder: (_, _) => const ProfileScreen()),
                  GoRoute(path: 'kit', builder: (_, _) => const KitScreen()),
                  GoRoute(path: 'leads', builder: (_, _) => const LeadsScreen()),
                  // `?lead=<id>` names one request to open on arrival; the
                  // screen falls back to the list when it is already answered.
                  GoRoute(
                    path: 'requests',
                    builder: (_, state) => LeadRequestsScreen(openLeadId: state.uri.queryParameters['lead']),
                  ),
                  GoRoute(path: 'checkin', builder: (_, _) => const CheckinScreen()),
                  _metRoute(),
                  GoRoute(path: 'settings', builder: (_, _) => const SettingsScreen()),
                  GoRoute(path: 'blocked', builder: (_, _) => const BlockedScreen()),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

/// Whether this navigation is into 1:1 chat while `feature_flags.chat` is off.
///
/// Chat hangs off `/meet` and `/day` as `<branch>/chat/:id`, and it is reached
/// four ways: the Message button, an inbox row, a push payload and an `ms27://`
/// link. The flag has to answer for all four, so the rule lives here and the
/// redirect is its only caller.
bool chatRouteBlocked(Uri uri, {required bool chatEnabled}) {
  if (chatEnabled) return false;
  final s = uri.pathSegments;
  return s.length >= 2 && s[1] == 'chat';
}

List<GoRoute> _sessionRoutes() => [
  GoRoute(path: 'session/:id', builder: (_, s) => SessionScreen(id: s.pathParameters['id']!)),
];

GoRoute _personRoute() => GoRoute(path: 'person/:id', builder: (_, s) => PersonScreen(id: s.pathParameters['id']!));

GoRoute _chatRoute() => GoRoute(path: 'chat/:id', builder: (_, s) => ChatScreen(id: s.pathParameters['id']!));

GoRoute _metRoute() => GoRoute(path: 'met', builder: (_, _) => const PeopleIMetScreen());

GoRoute _mapRoute() => GoRoute(path: 'map', builder: (_, s) => VenueMapScreen(loc: s.uri.queryParameters['loc']));

GoRoute _infoRoute() => GoRoute(path: 'info', builder: (_, _) => const PracticalInfoScreen());

GoRoute _inboxRoute() => GoRoute(path: 'inbox', builder: (_, _) => const InboxScreen());
