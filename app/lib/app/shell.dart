import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/inbox/data/cached_inbox_repository.dart';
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

/// Partner strip + branch navigator + tab bar around the five stateful branches.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.ms;
    final location = GoRouterState.of(context).uri.toString();
    final showStrip = stripVisibleFor(location);
    final unread = ref.watch(inboxUnreadProvider).value ?? 0;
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
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeTop: showStrip,
              child: navigationShell,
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
