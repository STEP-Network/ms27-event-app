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
                        // The "show me in the attendee list" switch left on
                        // 2026-12-16. Being listed under name, company and
                        // job title is covered by the ticket terms, which
                        // cannot be declined and still buy a ticket, so it
                        // was never hers to turn off — and offering a switch
                        // that the server ignores is worse than offering
                        // none. Somebody who genuinely must be taken out
                        // asks the organisers, who can do it in the portal.
                        //
                        // What stays is what her card SHOWS, which is a
                        // different question and still hers. No `enabled:`
                        // gate now: there is nothing to be hidden from.
                        MsToggleRow(
                          key: const ValueKey('fieldTitle'),
                          title: l10n.fieldTitleTitle,
                          subtitle: l10n.fieldTitleSubtitle,
                          value: profile.showTitle,
                          onChanged: (v) => repo.update((p) => p.copyWith(showTitle: v)),
                        ),
                        MsToggleRow(
                          key: const ValueKey('fieldCompany'),
                          title: l10n.fieldCompanyTitle,
                          subtitle: l10n.fieldCompanySubtitle,
                          value: profile.showCompany,
                          onChanged: (v) => repo.update((p) => p.copyWith(showCompany: v)),
                        ),
                        MsToggleRow(
                          key: const ValueKey('fieldPhoto'),
                          title: l10n.fieldPhotoTitle,
                          subtitle: l10n.fieldPhotoSubtitle,
                          value: profile.showPhoto,
                          onChanged: (v) => repo.update((p) => p.copyWith(showPhoto: v)),
                        ),
                        // Two more since 2026-12-17. Title, company and
                        // photo had switches; her trade and her interests
                        // did not, and they were published to every
                        // attendee all the same. The ticket text covers
                        // name, company and title and says "ikke andre
                        // oplysninger fra tilmeldingen" — these two are not
                        // from the registration at all, she typed them into
                        // the app, so they are hers to take back.
                        MsToggleRow(
                          key: const ValueKey('fieldWorkType'),
                          title: l10n.fieldWorkTypeTitle,
                          subtitle: l10n.fieldWorkTypeSubtitle,
                          value: profile.showWorkType,
                          onChanged: (v) => repo.update((p) => p.copyWith(showWorkType: v)),
                        ),
                        MsToggleRow(
                          key: const ValueKey('fieldInterests'),
                          title: l10n.fieldInterestsTitle,
                          subtitle: l10n.fieldInterestsSubtitle,
                          value: profile.showInterests,
                          onChanged: (v) => repo.update((p) => p.copyWith(showInterests: v)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // The route the ticket text promises and the app did not
                  // have (2026-12-17). Being on the list is not hers to
                  // decline — the terms cover it — but art. 21 gives her the
                  // right to object afterwards, and the event's own text
                  // says so in writing: "Ønsker du ikke at fremgå af
                  // deltagerlisten, kan du skrive til info@mediasummit.io."
                  //
                  // A button, not a switch. It is one way, it is not
                  // instant for the half that matters most — telling the
                  // sponsors who already hold the list — and a switch would
                  // promise both.
                  const _DirectoryObjection(),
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


/// "Take me off the attendee list" — art. 21, and the sentence the event's
/// own ticket text puts in writing.
///
/// Once asked, the row stops being a button and becomes the receipt. There
/// is no undo here on purpose: the organisers owe the sponsors who already
/// received the list a correction, and a tap that could be taken back would
/// leave that correction chasing nothing.
class _DirectoryObjection extends ConsumerWidget {
  const _DirectoryObjection();

  Future<void> _ask(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(profileRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final confirmed = await showMsSheet<bool>(
      context,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MsSheetHeader(
            title: l10n.directoryObjectConfirmTitle,
            subtitle: l10n.directoryObjectConfirmBody,
            closeLabel: l10n.close,
          ),
          const SizedBox(height: 18),
          MsButton(
            key: const ValueKey('directoryObjectConfirm'),
            label: l10n.directoryObjectConfirm,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
          const SizedBox(height: 10),
          MsButton.ghost(label: l10n.cancel, onPressed: () => Navigator.of(ctx).pop(false)),
        ],
      ),
    );
    if (confirmed != true) return;
    await repo.objectToDirectory();
    toast.show(l10n.directoryObjectDone);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final objected = ref.watch(profileProvider).value?.directoryObjectionAt != null;
    return MsCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(objected ? l10n.directoryObjectDone : l10n.directoryObjectTitle, style: MsText.bold15.copyWith(color: c.tx)),
          const SizedBox(height: 4),
          Text(
            objected ? l10n.directoryObjectDoneBody : l10n.directoryObjectSubtitle,
            style: MsText.small.copyWith(color: c.dim),
          ),
          if (!objected) ...[
            const SizedBox(height: 12),
            MsButton.ghost(
              key: const ValueKey('directoryObject'),
              label: l10n.directoryObjectTitle,
              onPressed: () => unawaited(_ask(context, ref)),
            ),
          ],
        ],
      ),
    );
  }
}
