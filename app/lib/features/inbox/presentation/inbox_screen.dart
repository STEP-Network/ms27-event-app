import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/deeplinks/payload_router.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import '../../meet/data/cached_directory_repository.dart';
import '../../meet/data/cached_meeting_repository.dart';
import '../../meet/presentation/meeting_actions.dart';
import '../../nps/presentation/nps_sheet.dart';
import '../../ratings/presentation/rate_sheet.dart';
import '../data/cached_inbox_repository.dart';
import 'inbox_row.dart';

/// Where an inbox tap goes (prototype `note`): a session link, the chat, the
/// person, the rate sheet, settings for lead notes, or nowhere. Pure, so the
/// routing is unit-tested; [branch] is the tab the inbox was opened from.
sealed class InboxTarget {
  const InboxTarget();
}

class InboxGo extends InboxTarget {
  const InboxGo(this.location);
  final String location;
}

class InboxPush extends InboxTarget {
  const InboxPush(this.location);
  final String location;
}

class InboxRate extends InboxTarget {
  const InboxRate(this.sessionId);
  final String? sessionId;
}

class InboxNps extends InboxTarget {
  const InboxNps();
}

class InboxStay extends InboxTarget {
  const InboxStay();
}

/// [chatEnabled] follows `feature_flags.chat`. The router closes the chat route
/// when it is off, so a stale row would land on Meet rather than break — but
/// the person screen is the better answer, and it keeps the two in step.
InboxTarget inboxTargetFor(InboxItem item, {required String branch, bool chatEnabled = true}) {
  if (item.kind == InboxKind.rate) return InboxRate(item.sessionId);
  if (item.kind == InboxKind.nps) return const InboxNps();
  // A stand asking for her details goes to the request, not to Settings
  // (2026-12-16). It pointed at Settings while the answer was a standing
  // switch there; that switch is gone, so the row led nowhere useful —
  // which made the scan unanswerable from the one place it was announced.
  if (item.kind == InboxKind.lead) {
    final target = item.deepLink == null ? null : PayloadRouter.resolveLink(item.deepLink!);
    return InboxGo(target ?? Routes.requests);
  }
  if (item.sessionId != null) return InboxPush(Routes.session(item.sessionId!, branch: branch));
  if (item.kind == InboxKind.chat && item.personId != null && chatEnabled) return InboxGo(Routes.chat(item.personId!));
  if (item.personId != null) return InboxGo(Routes.person(item.personId!));
  final link = item.deepLink == null ? null : PayloadRouter.resolveLink(item.deepLink!);
  if (link != null && link != Routes.inbox && !link.endsWith('/inbox')) return InboxGo(link);
  return const InboxStay();
}

/// vInbox: kind icons/colours, sponsored eyebrow, unread dot, Mark all read,
/// tap routing, inline Accept / Other time for pending incoming requests.
class InboxScreen extends ConsumerWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final items = ref.watch(inboxItemsProvider).value ?? const <InboxItem>[];
    final people = ref.watch(peopleByIdProvider);
    final meetings = ref.watch(meetingByPersonProvider);
    final repo = ref.read(inboxRepositoryProvider);
    // Inbox rows carry real timestamps, so they are labelled against the wall
    // clock (the dev event clock would turn every fresh row into a date).
    ref.watch(nowProvider);
    final now = DateTime.now();
    final locale = ref.watch(uiLanguageCodeProvider);
    final actions = MeetingActions(ref, l10n);

    void open(InboxItem item) {
      repo.markRead(item.id);
      if (item.pushId != null) repo.pushOpened(item.pushId!);
      final first = GoRouterState.of(context).uri.pathSegments.firstOrNull;
      final branch = first == null || first.isEmpty ? Routes.more : '/$first';
      switch (inboxTargetFor(item, branch: branch, chatEnabled: ref.read(featureFlagProvider('chat')))) {
        case InboxGo(:final location):
          context.go(location);
        case InboxPush(:final location):
          context.push(location);
        case InboxRate(:final sessionId):
          if (sessionId != null) {
            showRateSheet(context, sessionId);
          } else {
            context.go(Routes.program);
          }
        case InboxNps():
          showNpsSheet(context);
        case InboxStay():
          break;
      }
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            BackHeader(
              title: l10n.inbox,
              trailing: items.any((i) => !i.read)
                  ? TextButton(onPressed: repo.markAllRead, child: Text(l10n.markAllRead, style: MsText.style(size: 13, weight: 700, color: c.accent)))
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
                          Text(ref.watch(appTextProvider('empty.inboxTitle', l10n.inboxEmpty)), style: MsText.style(size: 17, weight: 700, color: c.tx)),
                          const SizedBox(height: 8),
                          Text(ref.watch(appTextProvider('empty.inboxBody', l10n.inboxEmptyBody)), textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.fromLTRB(20, 0, 20, context.scrollBottomInset),
                      itemCount: items.length,
                      itemBuilder: (_, i) {
                        final item = items[i];
                        final person = item.personId == null ? null : people[item.personId];
                        final m = item.personId == null ? null : meetings[item.personId];
                        final pending = item.kind.isMeeting && m != null && m.isIncomingRequest ? m : null;
                        return InboxRow(
                          item: item,
                          timeLabel: inboxTimeLabel(item, now, l10n, locale),
                          person: person,
                          pendingRequest: pending,
                          onTap: () => open(item),
                          onAccept: pending == null ? null : () => actions.accept(pending),
                          onOtherTime: pending == null || person == null ? null : () => actions.request(context, person, existing: pending),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
