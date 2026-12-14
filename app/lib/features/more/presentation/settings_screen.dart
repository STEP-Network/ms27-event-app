import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../app/theme/ms_theme.dart';
import '../../../app/theme/theme_mode_provider.dart';
import '../../../core/models/models.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import '../../content/presentation/privacy_policy.dart';
import '../../profile/data/cached_profile_repository.dart';
import 'settings_account.dart';
import 'settings_notifications.dart';

/// vSettings: appearance, language, work type, interests, reminders, visibility,
/// "Shared with", account (sign out / delete) and the version footer.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final mode = ref.watch(themeModeSettingProvider);
    final locale = ref.watch(localeSettingProvider);
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final repo = ref.read(profileRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final bottom = context.scrollBottomInset;

    Widget h2(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(0, 26, 0, 10),
      child: Text(text, style: MsText.h2.copyWith(color: c.tx)),
    );

    Future<void> setLanguage(String? code) async {
      await ref.read(localeSettingProvider.notifier).set(code == null ? null : Locale(code));
      // Programme titles are cached in one language: pull them again.
      await ref.read(syncEngineProvider).resyncShared();
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            BackHeader(title: l10n.settingsAndPrivacy),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6, bottom: 10),
                    child: Text(l10n.appearance, style: MsText.h2.copyWith(color: c.tx)),
                  ),
                  MsSegmented(
                    stretch: true,
                    segments: [
                      MsSegment(ThemeMode.light, l10n.themeLight),
                      MsSegment(ThemeMode.dark, l10n.themeDark),
                      MsSegment(ThemeMode.system, l10n.themeSystem),
                    ],
                    value: mode,
                    onChanged: (m) => ref.read(themeModeSettingProvider.notifier).set(m),
                  ),
                  h2(l10n.language),
                  MsSegmented<String?>(
                    stretch: true,
                    segments: [
                      MsSegment(null, l10n.languageSystem),
                      MsSegment('en', l10n.languageEnglish),
                      MsSegment('da', l10n.languageDanish),
                    ],
                    value: locale?.languageCode,
                    onChanged: setLanguage,
                  ),
                  h2(l10n.setupWorkAt),
                  MsChipWrap(
                    children: [
                      for (final w in lists.workTypes)
                        MsChip(
                          label: w.label,
                          selected: profile.workType == w.id,
                          onTap: () => repo.update((p) => p.copyWith(workType: p.workType == w.id ? '' : w.id)),
                        ),
                    ],
                  ),
                  h2(l10n.interests),
                  MsChipWrap(
                    children: [
                      for (final i in lists.interests)
                        MsChip(
                          label: i.label,
                          selected: profile.interests.contains(i.id),
                          onTap: () => repo.update(
                            (p) => p.copyWith(
                              interests: p.interests.contains(i.id) ? [for (final x in p.interests) if (x != i.id) x] : [...p.interests, i.id],
                            ),
                          ),
                        ),
                    ],
                  ),
                  h2(l10n.notifications),
                  const NotificationsSection(),
                  h2(l10n.privacy),
                  MsCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Through `answerConsent`, not a plain save: this is
                        // the same decision the consent screen records, so
                        // changing it here has to carry the same evidence —
                        // this device's clock and the wording that was shown.
                        MsToggleRow(
                          key: const ValueKey('visible'),
                          title: l10n.visibleTitle,
                          subtitle: l10n.visibleSubtitle,
                          value: profile.visible,
                          onChanged: (v) {
                            repo.answerConsent(directoryVisible: v);
                            toast.show(v ? l10n.toastVisible : l10n.toastHidden);
                          },
                        ),
                        // §4.7: what the directory card shows. Nothing to choose
                        // while the profile is hidden from the list altogether.
                        MsToggleRow(
                          key: const ValueKey('fieldTitle'),
                          title: l10n.fieldTitleTitle,
                          subtitle: l10n.fieldTitleSubtitle,
                          value: profile.showTitle,
                          enabled: profile.visible,
                          onChanged: (v) => repo.update((p) => p.copyWith(showTitle: v)),
                        ),
                        MsToggleRow(
                          key: const ValueKey('fieldCompany'),
                          title: l10n.fieldCompanyTitle,
                          subtitle: l10n.fieldCompanySubtitle,
                          value: profile.showCompany,
                          enabled: profile.visible,
                          onChanged: (v) => repo.update((p) => p.copyWith(showCompany: v)),
                        ),
                        MsToggleRow(
                          key: const ValueKey('fieldPhoto'),
                          title: l10n.fieldPhotoTitle,
                          subtitle: l10n.fieldPhotoSubtitle,
                          value: profile.showPhoto,
                          enabled: profile.visible,
                          onChanged: (v) => repo.update((p) => p.copyWith(showPhoto: v)),
                        ),
                        if (!profile.visible)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(l10n.fieldsHiddenNote, style: MsText.small.copyWith(color: c.dim)),
                          ),
                      ],
                    ),
                  ),
                  // Blocked people sits under Privacy, next to the switches,
                  // because that is where somebody looks for "who can reach
                  // me" — not under Account, which is about this account.
                  const SizedBox(height: 10),
                  MsCard(
                    radius: MsRadius.tile,
                    padding: const EdgeInsets.all(14),
                    onTap: () => context.push(Routes.blocked),
                    semanticLabel: l10n.safetyBlockedListTitle,
                    child: Row(
                      children: [
                        MsAvatar(color: c.surf2, child: MsIcon('alert', color: c.tx)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.safetyBlockedListTitle, style: MsText.bold15.copyWith(color: c.tx)),
                              Text(l10n.safetyBlockedListSub, style: MsText.small.copyWith(color: c.dim)),
                            ],
                          ),
                        ),
                        MsIcon('next', color: c.dim),
                      ],
                    ),
                  ),
                  h2(l10n.sharedWith),
                  const SharedWithSection(),
                  h2(l10n.account),
                  const AccountSection(),
                  // The policy lives on mediasummit.io and its address is
                  // editable in event_config; the setup screen shows the same
                  // notice, and this is where an attendee looks for it later.
                  const SizedBox(height: 18),
                  MsCard(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ref.watch(appTextProvider('legal.notice', l10n.legalNotice)), style: MsText.small.copyWith(color: c.mut)),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: MsButton.ghost(
                            label: ref.watch(appTextProvider('legal.policyLink', l10n.legalPolicyLink)),
                            onPressed: () => unawaited(openPrivacyPolicy(ref)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  const VersionFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
