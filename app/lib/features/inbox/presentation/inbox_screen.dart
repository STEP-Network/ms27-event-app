import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../app/theme/ms_theme.dart';
import '../../../core/deeplinks/payload_router.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../data/cached_inbox_repository.dart';

/// vInbox, simple list for now: reminders, seat updates and organiser notes,
/// unread dot, tap marks read and follows the row's deep link.
class InboxScreen extends ConsumerWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final items = ref.watch(inboxItemsProvider).value ?? const <InboxItem>[];
    final repo = ref.read(inboxRepositoryProvider);
    final bottom = MediaQuery.paddingOf(context).bottom + 40;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            BackHeader(
              title: l10n.inbox,
              trailing: items.any((i) => !i.read)
                  ? MsButton.small(label: l10n.markAllRead, variant: MsButtonVariant.ghost, onPressed: repo.markAllRead)
                  : null,
            ),
            Expanded(
              child: items.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(36, 44, 36, 16),
                      child: Column(
                        children: [
                          MsIcon('inbox', size: 40, color: c.dim),
                          const SizedBox(height: 8),
                          Text(l10n.inboxEmpty, style: MsText.style(size: 17, weight: 700, color: c.tx)),
                          const SizedBox(height: 8),
                          Text(l10n.inboxEmptyBody, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.fromLTRB(20, 0, 20, bottom),
                      itemCount: items.length,
                      itemBuilder: (_, i) => _Row(item: items[i], onTap: () => _open(context, repo, items[i])),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, dynamic repo, InboxItem item) {
    repo.markRead(item.id);
    final link = item.deepLink == null ? null : PayloadRouter.resolveLink(item.deepLink!);
    if (link != null) {
      context.go(link);
    } else if (item.sessionId != null) {
      context.push(Routes.session(item.sessionId!, branch: '/${GoRouterState.of(context).uri.pathSegments.first}'));
    }
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.item, required this.onTap});
  final InboxItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final icon = switch (item.kind) {
      InboxKind.reminder => 'day',
      InboxKind.seat => 'ticket',
      InboxKind.request || InboxKind.accepted => 'meet',
      InboxKind.rate => 'star',
      InboxKind.chat => 'chat',
      InboxKind.critical => 'alert',
      _ => 'inbox',
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: MsCard(
        radius: MsRadius.tile,
        padding: const EdgeInsets.all(14),
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MsAvatar(color: c.surf2, child: MsIcon(icon, color: c.tx)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: MsText.bold15.copyWith(color: c.tx)),
                  Text(item.body, style: MsText.small.copyWith(color: c.mut)),
                  const SizedBox(height: 2),
                  Text(item.atLabel, style: MsText.small.copyWith(color: c.dim)),
                ],
              ),
            ),
            if (!item.read)
              Container(width: 10, height: 10, margin: const EdgeInsets.only(top: 6), decoration: const BoxDecoration(color: MsBrand.cyan, shape: BoxShape.circle)),
          ],
        ),
      ),
    );
  }
}
