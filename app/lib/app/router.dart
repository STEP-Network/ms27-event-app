import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/deeplinks/payload_router.dart';
import '../features/agenda/presentation/my_day_screen.dart';
import '../features/auth/data/auth_repository_impl.dart';
import '../features/dev/gallery_screen.dart';
import '../features/inbox/presentation/inbox_screen.dart';
import '../features/meet/presentation/meet_screen.dart';
import '../features/more/presentation/more_screen.dart';
import '../features/more/presentation/placeholder_screen.dart';
import '../features/more/presentation/settings_screen.dart';
import '../features/onboarding/presentation/onboard_screen.dart';
import '../features/onboarding/presentation/setup_screen.dart';
import '../features/program/presentation/program_screen.dart';
import '../features/program/presentation/session_screen.dart';
import '../features/ticket/presentation/ticket_screen.dart';
import 'env.dart';
import 'shell.dart';

part 'router.g.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Route names shared with deep links (`ms27://` mirrors these paths) and push
/// payloads. Only these are navigable; anything else falls back to `/program`.
abstract final class Routes {
  static const onboard = '/onboard';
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

  static String session(String id, {String branch = program}) => '$branch/session/$id';
  static String person(String id, {String branch = meet}) => '$branch/person/$id';
  static String map({String branch = program, String? loc}) => '$branch/map${loc == null ? '' : '?loc=$loc'}';
}

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final refresh = ValueNotifier(0);
  ref.listen(appGateProvider, (_, _) => refresh.value++);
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
      if (gate == null) return null;
      if (path.startsWith('/dev') && !Env.showDevTools) return Routes.program;
      if (!gate.bound) return path == Routes.onboard ? null : Routes.onboard;
      if (!gate.onboarded) return path == Routes.setup ? null : Routes.setup;
      if (path == Routes.onboard || path == Routes.setup) return Routes.program;
      return null;
    },
    onException: (_, state, router) => router.go(Routes.program),
    routes: [
      GoRoute(path: Routes.onboard, builder: (_, _) => const OnboardScreen()),
      GoRoute(path: Routes.setup, builder: (_, _) => const SetupScreen()),
      GoRoute(path: Routes.gallery, builder: (_, _) => const GalleryScreen()),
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
                routes: [..._sessionRoutes(), _personRoute(), _mapRoute()],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.ticket,
                builder: (_, _) => const TicketScreen(),
                routes: [_mapRoute(), _simple('info', PlaceholderKind.info)],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.meet,
                builder: (_, _) => const MeetScreen(),
                routes: [
                  _personRoute(),
                  GoRoute(path: 'chat/:id', builder: (_, s) => PlaceholderScreen(kind: PlaceholderKind.chat, id: s.pathParameters['id'])),
                  _simple('met', PlaceholderKind.met),
                ],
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
                  _simple('partners', PlaceholderKind.partners),
                  _simple('info', PlaceholderKind.info),
                  _simple('profile', PlaceholderKind.profile),
                  _simple('kit', PlaceholderKind.kit),
                  _simple('leads', PlaceholderKind.leads),
                  _simple('met', PlaceholderKind.met),
                  GoRoute(path: 'settings', builder: (_, _) => const SettingsScreen()),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

List<GoRoute> _sessionRoutes() => [
  GoRoute(path: 'session/:id', builder: (_, s) => SessionScreen(id: s.pathParameters['id']!)),
];

GoRoute _personRoute() =>
    GoRoute(path: 'person/:id', builder: (_, s) => PlaceholderScreen(kind: PlaceholderKind.person, id: s.pathParameters['id']));

GoRoute _mapRoute() =>
    GoRoute(path: 'map', builder: (_, s) => PlaceholderScreen(kind: PlaceholderKind.map, id: s.uri.queryParameters['loc']));

GoRoute _inboxRoute() => GoRoute(path: 'inbox', builder: (_, _) => const InboxScreen());

GoRoute _simple(String path, PlaceholderKind kind) => GoRoute(path: path, builder: (_, _) => PlaceholderScreen(kind: kind));
