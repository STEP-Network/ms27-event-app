import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/env.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../app/theme/ms_theme.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/clock/event_clock.dart';
import '../../../core/mock/mock_server.dart';
import '../../../core/models/models.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../content/data/cached_content_repository.dart';
import '../../inbox/data/cached_inbox_repository.dart';
import '../../nps/data/nps_repository.dart';
import '../../nps/presentation/nps_sheet.dart';
import '../../profile/data/cached_profile_repository.dart';
import 'more_providers.dart';

/// vMore: profile row, LinkedIn kit, inbox, 2×2 tiles, NPS, settings and the
/// dev-only prototype controls (event clock + reset).
class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final unread = ref.watch(inboxUnreadProvider).value ?? 0;
    final met = ref.watch(peopleMetCountProvider).value ?? 0;
    final rated = ref.watch(ratedSessionsCountProvider).value ?? 0;
    final nps = ref.watch(npsAnswerProvider).value?.score;
    final npsOn = ref.watch(featureFlagProvider('nps'));
    final session = ref.watch(authSessionProvider).value;
    final rateSub = nps != null
        ? l10n.rateSummitThanks(nps)
        : rated > 0
            ? l10n.rateSummitOneMore(rated)
            : l10n.rateSummitSub;
    final bottom = context.scrollBottomInset;
    String p(String sub) => '${Routes.more}/$sub';

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.only(bottom: bottom),
        children: [
          SafeArea(bottom: false, child: PageHeader(title: l10n.moreTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Row(
                  leading: MsAvatar(name: profile.name, size: 52, radius: 16, gradient: MsBrand.summitGradient, imageUrl: profile.photoUrl),
                  title: profile.name,
                  subtitle: profile.photoUrl == null ? l10n.addPhotoToProfile : l10n.editProfile,
                  onTap: () => context.push(p('profile')),
                ),
                _Row(
                  leading: const MsAvatar(color: MsBrand.linkedIn, child: Text('in', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white))),
                  title: l10n.shareOnLinkedIn,
                  subtitle: l10n.shareOnLinkedInSub,
                  onTap: () => context.push(p('kit')),
                ),
                _Row(
                  leading: MsAvatar(color: c.surf2, child: MsIcon('inbox', color: c.tx)),
                  title: l10n.inbox,
                  subtitle: unread > 0 ? l10n.unreadCount(unread) : l10n.allCaughtUp,
                  badge: unread,
                  onTap: () => context.push(p('inbox')),
                ),
                // The prototype drew these as a fixed-aspect grid — exactly the
                // shape that cannot absorb a bigger text size: the cell keeps its
                // ratio while the two lines under the icon grow. Overflowed on
                // every phone narrower than 390 (responsive sweep, 2026-12-18).
                // Intrinsic-height rows keep the two-column look and let a tile
                // be as tall as its own text.
                ..._tileRows([
                  _Tile(icon: 'info', bg: const Color(0x26009FE3), fg: c.accent, title: l10n.practicalInfo, sub: l10n.practicalInfoSub, onTap: () => context.push(p('info'))),
                  _Tile(icon: 'map', bg: const Color(0x261E5AC8), fg: c.accent, title: l10n.venueMap, sub: l10n.venueMapSub, onTap: () => context.push(p('map'))),
                  _Tile(icon: 'meet', bg: const Color(0x4DA7E0D0), fg: c.ok, title: l10n.peopleIMet, sub: l10n.savedCount(met), onTap: () => context.push(p('met'))),
                  _Tile(icon: 'heart', bg: const Color(0x59F8C9DF), fg: c.warn, title: l10n.partners, sub: l10n.partnersSub, onTap: () => context.push(p('partners'))),
                ]),
                const SizedBox(height: 10),
                if (session?.feature('leads') == true && ref.watch(featureFlagProvider('leads')))
                  _Row(
                    leading: MsAvatar(color: const Color(0x26009FE3), child: MsIcon('scan', color: c.accent)),
                    title: l10n.leadsTitle,
                    subtitle: session?.companyName == null ? l10n.leadsSub : l10n.leadsSubCompany(session!.companyName!),
                    onTap: () => context.push(p('leads')),
                  ),
                if (session?.feature('checkin') == true)
                  _Row(
                    leading: MsAvatar(color: const Color(0x4DA7E0D0), child: MsIcon('ticket', color: c.ok)),
                    title: l10n.checkinTitle,
                    subtitle: l10n.checkinSub,
                    onTap: () => context.push(p('checkin')),
                  ),
                if (npsOn)
                  _Row(
                    leading: MsAvatar(color: const Color(0x2EF2C46B), child: MsIcon('star', color: c.gold)),
                    title: l10n.rateSummit,
                    subtitle: rateSub,
                    onTap: () => showNpsSheet(context),
                  ),
                _Row(
                  leading: MsAvatar(color: c.surf2, child: MsIcon('gear', color: c.tx)),
                  title: l10n.settingsAndPrivacy,
                  subtitle: l10n.settingsSub,
                  onTap: () => context.push(p('settings')),
                ),
                if (Env.showDevTools) const _DevControls(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.leading, required this.title, required this.subtitle, required this.onTap, this.badge = 0});

  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: MsCard(
        radius: MsRadius.tile,
        padding: const EdgeInsets.all(14),
        onTap: onTap,
        child: Row(
          children: [
            leading,
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: MsText.bold15.copyWith(color: c.tx)),
                  Text(subtitle, style: MsText.small.copyWith(color: c.dim)),
                ],
              ),
            ),
            if (badge > 0) Padding(padding: const EdgeInsets.only(right: 8), child: MsBadge(count: badge)),
            MsIcon('next', color: c.dim),
          ],
        ),
      ),
    );
  }
}

/// Two tiles per row, each row as tall as its tallest tile.
List<Widget> _tileRows(List<Widget> tiles) => [
  for (var i = 0; i < tiles.length; i += 2) ...[
    if (i > 0) const SizedBox(height: 10),
    IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: tiles[i]),
          const SizedBox(width: 10),
          Expanded(child: i + 1 < tiles.length ? tiles[i + 1] : const SizedBox.shrink()),
        ],
      ),
    ),
  ],
];

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.bg, required this.fg, required this.title, required this.sub, required this.onTap});

  final String icon;
  final Color bg;
  final Color fg;
  final String title;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return MsCard(
      radius: MsRadius.tile,
      padding: const EdgeInsets.all(14),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
            alignment: Alignment.center,
            child: MsIcon(icon, color: fg),
          ),
          // Minimum breathing room between icon and text; a taller neighbour
          // stretches the tile and spaceBetween spreads the rest.
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: MsText.bold15.copyWith(color: c.tx), maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(sub, style: MsText.small.copyWith(color: c.dim), maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ),
    );
  }
}

/// Prototype controls: the four clock chips and a reset button. Dev builds only.
class _DevControls extends ConsumerWidget {
  const _DevControls();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final clock = ref.watch(eventClockProvider);
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final now = ref.watch(eventNowProvider);
    return Padding(
      padding: const EdgeInsets.only(top: 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.prototypeControls, style: MsText.h2.copyWith(color: c.tx)),
          const SizedBox(height: 10),
          MsCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.eventClock, style: MsText.bold15.copyWith(color: c.tx)),
                const SizedBox(height: 2),
                Text(l10n.eventClockHint, style: MsText.small.copyWith(color: c.dim)),
                const SizedBox(height: 12),
                MsChipWrap(
                  children: [
                    for (final preset in lists.clocks)
                      MsChip(
                        label: preset.label,
                        selected: now.isAtSameMomentAs(preset.at),
                        onTap: clock is OverridableEventClock
                            ? () {
                                clock.setOverride(preset.at);
                                ref.read(toastControllerProvider.notifier).show(l10n.clockSetTo(preset.label));
                              }
                            : null,
                      ),
                  ],
                ),
                if (Env.isMock) ...[
                  const SizedBox(height: 6),
                  ValueListenableBuilder<bool>(
                    valueListenable: ref.read(mockServerProvider).offlineListenable,
                    builder: (_, offline, _) => MsToggleRow(
                      title: l10n.devOffline,
                      subtitle: l10n.devOfflineSub,
                      value: offline,
                      onChanged: (v) {
                        ref.read(mockServerProvider).offline = v;
                        if (v) {
                          ref.read(syncEngineProvider).tick();
                        } else {
                          ref.read(syncEngineProvider).reconnected();
                        }
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                MsButton.small(
                  label: l10n.signOutAndReset,
                  variant: MsButtonVariant.ghost,
                  onPressed: () async {
                    await ref.read(authRepositoryProvider).logout();
                    ref.read(syncEngineProvider).resetPersonal();
                  },
                ),
                const SizedBox(height: 8),
                MsButton.small(label: l10n.designGallery, variant: MsButtonVariant.ghost, onPressed: () => context.push(Routes.gallery)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
