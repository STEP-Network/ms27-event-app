import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../data/notification_prefs_repository.dart';
import '../domain/prefs_diff.dart';

Future<void> _withdraw(BuildContext context, WidgetRef ref, SharedCompany co) async {
  final l10n = AppLocalizations.of(context);
  final repo = ref.read(notificationPrefsRepositoryProvider);
  final toast = ref.read(toastControllerProvider.notifier);
  final yes = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.sharedWithWithdrawTitle),
      content: Text(l10n.sharedWithWithdrawBody(co.name)),
      actions: [
        TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.cancel)),
        TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.sharedWithWithdrawConfirm)),
      ],
    ),
  );
  if (yes != true) return;
  await repo.withdrawShare(co);
  toast.show(l10n.sharedWithWithdrawn);
}

/// vSettings "Notifications": the reminders toggle plus the category mutes
/// from `GET/PUT /me/prefs` (meetings, chat, broadcasts, sponsored, rating
/// prompts). Critical organiser messages bypass every mute, and the copy says so.
class NotificationsSection extends ConsumerWidget {
  const NotificationsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final prefs = ref.watch(notificationPrefsProvider).value ?? defaultNotificationPrefs;
    final remindersOn = ref.watch(profileProvider).value?.remindersOn ?? prefs['reminders'] ?? true;
    final repo = ref.read(notificationPrefsRepositoryProvider);
    final rows = <(String, String, String)>[
      ('reminders', l10n.sessionReminders, l10n.sessionRemindersSub),
      ('meetings', l10n.prefMeetings, l10n.prefMeetingsSub),
      ('chat', l10n.prefChat, l10n.prefChatSub),
      ('broadcasts', l10n.prefBroadcasts, l10n.prefBroadcastsSub),
      ('sponsored', l10n.prefSponsored, l10n.prefSponsoredSub),
      ('programme', l10n.prefProgramme, l10n.prefProgrammeSub),
      ('ratingPrompts', l10n.prefRatingPrompts, l10n.prefRatingPromptsSub),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            children: [
              for (final (i, (key, title, sub)) in rows.indexed)
                Container(
                  decoration: BoxDecoration(border: Border(top: i == 0 ? BorderSide.none : BorderSide(color: c.line))),
                  child: MsToggleRow(
                    title: title,
                    subtitle: sub,
                    value: key == 'reminders' ? remindersOn : (prefs[key] ?? true),
                    onChanged: (v) => repo.set(key, on: v),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(l10n.prefCriticalNote, style: MsText.small.copyWith(color: c.dim)),
      ],
    );
  }
}

/// vSettings "Shared with": the stands that hold my details, and when I
/// agreed (`GET /me/shared-with`).
///
/// The standing switch that used to head this section left on 2026-12-16. A
/// yes given here, weeks before the event and to nobody in particular, was
/// never a yes to the stand actually asking — so a stand now asks at the
/// moment it scans, and she answers that stand on her own phone
/// (More → Requests). Art. 7(3) is served there rather than here: the thing
/// she can still withdraw is a request she has not answered.
///
/// What this screen is for is the part she can act on afterwards: seeing who
/// holds her details and when she said yes. It retracts nothing, and the
/// note says so — the snapshot is taken at approval, and a sponsor keeps
/// what it lawfully received.
class SharedWithSection extends ConsumerWidget {
  const SharedWithSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final companies = ref.watch(sharedWithProvider).value ?? const <SharedCompany>[];
    final locale = ref.watch(uiLanguageCodeProvider);
    // The standing "stands may have my details" switch left on 2026-12-16.
    // A yes given here, weeks before the event and to nobody in particular,
    // is not a yes to the stand actually asking — so a stand now asks, and
    // she answers that stand. What remains on this screen is the list of who
    // she has already said yes to, which is the part she can act on.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(l10n.leadSharingPerScan, style: MsText.small.copyWith(color: c.dim)),
        ),
        if (companies.isEmpty)
          MsCard(child: Text(l10n.sharedWithEmpty, style: MsText.body.copyWith(color: c.mut)))
        else
          MsCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              children: [
                for (final (i, co) in companies.indexed)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(border: Border(top: i == 0 ? BorderSide.none : BorderSide(color: c.line))),
                    child: Row(
                      children: [
                        MsAvatar(name: co.name, color: c.surf2, foreground: c.tx),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(co.name, style: MsText.bold15.copyWith(color: c.tx)),
                              Text(
                                co.standNo == null
                                    ? l10n.sharedWithScannedAt(EventFormat.time(co.sharedAt, locale))
                                    : l10n.sharedWithStandScannedAt(co.standNo!, EventFormat.time(co.sharedAt, locale)),
                                style: MsText.small.copyWith(color: c.dim),
                              ),
                            ],
                          ),
                        ),
                        if (co.leadId.isNotEmpty)
                          TextButton(
                            key: ValueKey('withdrawShare-${co.leadId}'),
                            onPressed: () => _withdraw(context, ref, co),
                            child: Text(l10n.sharedWithWithdraw, style: MsText.small.copyWith(color: c.accent, fontWeight: FontWeight.w700)),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Text(l10n.sharedWithNote, style: MsText.small.copyWith(color: c.dim)),
      ],
    );
  }
}
