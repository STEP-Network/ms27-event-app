import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/notifications/reminder_scheduler.dart';
import '../../../core/push/device_registration.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import '../../content/presentation/privacy_policy.dart';
import '../../profile/data/cached_profile_repository.dart';

/// vSetup: "I work at", interests, visibility toggle, CTA that reads
/// "Show my program" once anything is chosen and "Skip for now" otherwise.
///
/// Also the only place the app tells a new attendee what it does with their
/// data, and the only place it explains notifications before the operating
/// system asks (2026-11-24). Both texts come from `app_texts` so the wording
/// can be corrected without a release, and the policy URL from `event_config`.
/// The permission is awaited BEFORE `onboarded` is written: setting it first
/// let the router move to the programme, so the system dialog used to appear
/// over a screen that had never mentioned notifications.
class SetupScreen extends ConsumerWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final repo = ref.read(profileRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final chosen = profile.interests.isNotEmpty || profile.workType.isNotEmpty;

    Widget h2(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(0, 26, 0, 10),
      child: Text(text, style: MsText.h2.copyWith(color: Colors.white)),
    );

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const GradientHero(
            padding: EdgeInsets.zero,
            blobs: [VecPlacement(size: 560, right: -260, top: -160, opacity: .6)],
            child: SizedBox.expand(),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
              children: [
                Text(l10n.setupStep, style: MsText.small.copyWith(color: const Color(0xD9FFFFFF), fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(l10n.setupTitle, style: MsText.display.copyWith(color: Colors.white)),
                const SizedBox(height: 8),
                Text(l10n.setupIntro, style: MsText.body.copyWith(color: const Color(0xD9FFFFFF))),
                h2(l10n.setupWorkAt),
                MsChipWrap(
                  children: [
                    for (final w in lists.workTypes)
                      MsChip(
                        label: w.label,
                        onHero: true,
                        selected: profile.workType == w.id,
                        onTap: () => repo.update((p) => p.copyWith(workType: p.workType == w.id ? '' : w.id)),
                      ),
                  ],
                ),
                h2(l10n.setupInterestedIn),
                MsChipWrap(
                  children: [
                    for (final i in lists.interests)
                      MsChip(
                        label: i.label,
                        onHero: true,
                        selected: profile.interests.contains(i.id),
                        onTap: () => repo.update(
                          (p) => p.copyWith(
                            interests: p.interests.contains(i.id) ? [for (final x in p.interests) if (x != i.id) x] : [...p.interests, i.id],
                          ),
                        ),
                      ),
                  ],
                ),
                h2(l10n.setupPrivacy),
                MsCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: DefaultTextStyle(
                    style: MsText.body.copyWith(color: c.tx),
                    child: MsToggleRow(
                      title: l10n.visibleTitle,
                      subtitle: l10n.visibleSubtitle,
                      value: profile.visible,
                      onChanged: (v) {
                        repo.update((p) => p.copyWith(visible: v));
                        toast.show(v ? l10n.toastVisible : l10n.toastHidden);
                      },
                    ),
                  ),
                ),
                // Plain text on the hero rather than a card: the screen was
                // already long enough that the call to action sits below the
                // fold, and two more cards pushed it out of the list's build
                // range entirely. Headings plus white text is this screen's
                // own language; cards are for things you touch.
                h2(l10n.setupNotificationsTitle),
                Text(l10n.setupNotificationsBody, style: MsText.body.copyWith(color: const Color(0xD9FFFFFF))),
                const SizedBox(height: 18),
                Text(
                  ref.watch(appTextProvider('legal.notice', l10n.legalNotice)),
                  style: MsText.small.copyWith(color: const Color(0xB3FFFFFF)),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: MsButton.ghost(
                    label: ref.watch(appTextProvider('legal.policyLink', l10n.legalPolicyLink)),
                    onHero: true,
                    onPressed: () => unawaited(openPrivacyPolicy(ref)),
                  ),
                ),
                const SizedBox(height: 18),
                MsButton(
                  label: chosen ? l10n.setupShowMyProgram : l10n.setupSkip,
                  onHero: true,
                  onPressed: () async {
                    final reminders = ref.read(reminderSchedulerProvider);
                    final devices = ref.read(deviceRegistrationProvider);
                    // Ask while this screen is still on top, and only then let
                    // the router move on. A null answer means no prompt was
                    // shown (a drive sets `promptEnabled = false`), which must
                    // not be read as "the attendee said no".
                    final granted = await reminders.requestPermission();
                    if (granted == false) await repo.update((p) => p.copyWith(remindersOn: false));
                    await repo.update((p) => p.copyWith(onboarded: true));
                    await devices.register();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
