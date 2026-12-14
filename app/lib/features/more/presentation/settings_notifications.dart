import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../data/notification_prefs_repository.dart';
import '../domain/prefs_diff.dart';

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

/// vSettings "Shared with": the lead-sharing answer itself, then the stands
/// that hold my details after a consented scan (`GET /me/shared-with`), then
/// the note.
///
/// The switch is here because withdrawing has to be as easy as giving (GDPR
/// art. 7(3)), and since 2026-12-14 the app is where most people are asked —
/// CEC dropped the question from the registration form, so the ticket is
/// silent for everybody who signed up after 30 November. Where the purchase
/// DID answer, the row is read-only and says so: overwriting a decision taken
/// under the ticket terms is not ours to do from a settings screen.
///
/// What it does not do is retract anything. The lead snapshot is copied at
/// scan time, so a stand keeps what it lawfully received; turning the switch
/// off stops the next scan and nothing more, and the note says that in both
/// languages rather than leaving it to be discovered.
class SharedWithSection extends ConsumerWidget {
  const SharedWithSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final companies = ref.watch(sharedWithProvider).value ?? const <SharedCompany>[];
    final locale = ref.watch(uiLanguageCodeProvider);
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final repo = ref.read(profileRepositoryProvider);
    final fromTicket = ref.watch(authSessionProvider).value?.leadConsentFromTicket ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MsToggleRow(
                key: const ValueKey('leadSharing'),
                title: l10n.leadSharingTitle,
                subtitle: l10n.leadSharingSubtitle,
                value: profile.leadSharingConsent ?? false,
                enabled: !fromTicket,
                onChanged: (v) => repo.answerConsent(directoryVisible: profile.visible, leadSharing: v),
              ),
              if (fromTicket)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(l10n.leadSharingFromTicket, style: MsText.small.copyWith(color: c.dim)),
                )
              // "Not asked" is not "no": an organiser reading an empty export
              // and an attendee reading this row should see the same thing.
              else if (profile.leadSharingConsent == null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(l10n.leadSharingNotAsked, style: MsText.small.copyWith(color: c.dim)),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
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
