import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/clock/clock_providers.dart';
import '../core/mock/mock_server.dart';
import '../features/content/data/cached_content_repository.dart';
import '../features/inbox/data/cached_inbox_repository.dart';
import '../features/leads/data/lead_request_repository.dart';
import 'env.dart';
import 'shell/lead_request_bar.dart';
import 'shell/ms_tab_bar.dart';
import 'shell/partner_strip.dart';
import 'theme/ms_colors.dart';

/// Strip rule from the prototype: shown on tab roots except Ticket, and on inbox,
/// info, met, settings and profile; hidden on session/person/chat detail, map,
/// partners and the share kit (and outside the app shell).
bool stripVisibleFor(String location) {
  final path = Uri.parse(location).path;
  final seg = path.split('/').where((s) => s.isNotEmpty).toList();
  if (seg.isEmpty) return false;
  if (seg.first == 'onboard' || seg.first == 'setup' || seg.first == 'dev' || seg.first == 'update') return false;
  if (seg.length == 1) return seg.first != 'ticket';
  if (seg.contains('session') || seg.contains('person') || seg.contains('chat')) return false;
  return !const {'map', 'partners', 'kit', 'checkin'}.contains(seg.last);
}

/// Whether to paint the strip: the route rule says WHERE it belongs, the
/// `strip` feature flag says whether it runs at all.
///
/// Without the flag, a sponsor pulling out or a wrong logo on the day could
/// only be answered with a store release — the same trap `chat` was in until
/// 2026-12-15. §11 lists the partner strip under "never cut", which is the
/// argument for the flag being an emergency brake rather than a planned cut:
/// it ships on, and an organiser can reach it from the portal in a minute.
bool stripShown({required String location, required bool stripEnabled}) => stripEnabled && stripVisibleFor(location);

/// Partner strip + branch navigator + tab bar around the five stateful branches.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.ms;
    final location = GoRouterState.of(context).uri.toString();
    final showStrip = stripShown(location: location, stripEnabled: ref.watch(featureFlagProvider('strip')));
    // Mock builds only: the end-of-day NPS prompt the real server would push.
    // It lives here rather than in `mockPushBridge` because `isAfterEvent`
    // watches the ticking clock and must stay autoDispose, and the bridge is
    // keepAlive. A widget is the right place to watch a clock from.
    if (Env.isMock) {
      ref.listen(isAfterEventProvider, (_, after) {
        if (after) ref.read(mockServerProvider).sendNpsPrompt();
      });
    }
    final unread = ref.watch(inboxUnreadProvider).value ?? 0;
    final waiting = ref.watch(leadRequestsProvider).value ?? const [];
    final showBar = waiting.isNotEmpty && leadRequestBarVisibleFor(location);
    return Scaffold(
      backgroundColor: c.app,
      extendBody: true,
      body: Column(
        children: [
          if (showStrip)
            Padding(
              padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
              child: const PartnerStrip(),
            ),
          // Only when something is actually waiting: an empty bar must not
          // claim the top inset, or every screen below it loses its padding.
          if (showBar)
            Padding(
              padding: EdgeInsets.only(top: showStrip ? 0 : MediaQuery.paddingOf(context).top),
              child: const LeadRequestBar(),
            ),
          Expanded(
            // Builder, not the shell's own context: removePadding rebuilds the
            // MediaQuery FROM the given context, and the shell's sits above the
            // Scaffold — using it threw away the bar-height bottom padding
            // extendBody injects, so every tab's last rows hid under the bar
            // (found by the owner on the new long session pages, 2026-12-22).
            child: Builder(
              builder: (body) => MediaQuery.removePadding(
                context: body,
                removeTop: showStrip || showBar,
                child: navigationShell,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: MsTabBar(
        currentIndex: navigationShell.currentIndex,
        moreBadge: unread,
        onTap: (i) => navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex),
      ),
    );
  }
}
