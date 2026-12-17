import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/env.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../agenda/data/cached_agenda_repository.dart';
import '../../agenda/presentation/agenda_actions.dart';
import '../../agenda/presentation/day_providers.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import '../../inbox/data/cached_inbox_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import 'program_cards.dart';
import 'program_providers.dart';
import 'session_labels.dart';
import 'session_row.dart';

/// vProgram: search, next-up hero, live rows, segmented filter, track chips and the
/// sticky time groups.
class ProgramScreen extends ConsumerStatefulWidget {
  const ProgramScreen({super.key});

  @override
  ConsumerState<ProgramScreen> createState() => _ProgramScreenState();
}

class _ProgramScreenState extends ConsumerState<ProgramScreen> {
  late final TextEditingController _search = TextEditingController(text: ref.read(programFilterControllerProvider).query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final filter = ref.watch(programFilterControllerProvider);
    final ctl = ref.read(programFilterControllerProvider.notifier);
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final interests = ref.watch(myInterestsProvider);
    final groups = ref.watch(sessionsByStartProvider);
    final unread = ref.watch(inboxUnreadProvider).value ?? 0;
    final nowLabel = ref.watch(nowLabelProvider);
    final afterEvent = ref.watch(isAfterEventProvider);
    final event = ref.watch(eventConfigProvider);
    final locale = ref.watch(uiLanguageCodeProvider);
    ref.listen(agendaFailuresProvider, (_, next) {
      final f = next.value;
      if (f != null) AgendaActions(ref, l10n).showFailure(f);
    });

    final segments = [
      MsSegment(ProgramSegment.all, l10n.filterAll),
      if (interests.isNotEmpty) MsSegment(ProgramSegment.forYou, l10n.filterForYou),
      MsSegment(ProgramSegment.main, l10n.filterMain),
      MsSegment(ProgramSegment.breakouts, l10n.filterBreakouts),
      MsSegment(ProgramSegment.masterclass, l10n.filterMasterclass),
    ];
    final bottomInset = context.scrollBottomInset;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverSafeArea(
            bottom: false,
            sliver: SliverList.list(
              children: [
                PageHeader(
                  title: l10n.programTitle,
                  actions: [
                    MsButton.small(label: l10n.venueMap, icon: const MsIcon('map', size: 18), onPressed: () => context.push(Routes.map())),
                    MsIconButton(icon: const MsIcon('inbox'), label: l10n.inbox, badge: unread, onPressed: () => context.push('${Routes.program}/inbox')),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: MsSearchField(
                    controller: _search,
                    hint: l10n.programSearchPlaceholder,
                    semanticLabel: l10n.programSearchLabel,
                    clearLabel: l10n.clearSearch,
                    onChanged: ctl.setQuery,
                  ),
                ),
                const OfflineChip(),
                if (filter.isDefault) const RateCard(),
                if (filter.isDefault) const KitCard(),
                if (filter.isDefault) const _NextUpHero(),
                if (filter.isDefault) const _LiveRows(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: MsSegmented(segments: segments, value: filter.segment, onChanged: ctl.setSegment),
                ),
                if (filter.segment == ProgramSegment.breakouts)
                  MsChipRow(
                    children: [
                      for (final t in lists.tracks)
                        MsChip(label: t.label, selected: filter.track == t.id, onTap: () => ctl.toggleTrack(t.id)),
                    ],
                  ),
                if (filter.segment == ProgramSegment.masterclass)
                  _Note(ref.watch(appTextProvider('program.masterclassNote', l10n.programMasterclassNote))),
                if (filter.segment == ProgramSegment.forYou)
                  _Note(
                    l10n.programForYouNote(interests.map(lists.interestName).join(', ')),
                    action: l10n.change,
                    onAction: () => context.go('${Routes.more}/settings'),
                  ),
                if (groups.isEmpty) _Empty(query: filter.query, onClear: () {
                  _search.clear();
                  ctl.clearQuery();
                }),
              ],
            ),
          ),
          for (final (start, sessions) in groups)
            SliverMainAxisGroup(
              slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  // Sessions on another day carry their date in the header.
                  delegate: _TimeHeader(EventFormat.hhmm(start), c, date: event.isOnEventDay(start) ? null : EventFormat.weekdayDayMonth(start, locale)),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList.builder(
                    itemCount: sessions.length,
                    itemBuilder: (_, i) => SessionRow(session: sessions[i], showForYou: filter.segment != ProgramSegment.forYou),
                  ),
                ),
              ],
            ),
          // "Sample programme. Event clock: … Change it under More." — a dev
          // note, and the only prototype string in the app that was not
          // gated (2026-12-17). Every sibling here carries a condition, and
          // the other prototype labels sit behind `Env.showDevTools`; this
          // one shipped, so a release build told a paying attendee the
          // programme was a sample and sent them to a clock control that
          // `showDevTools` had already removed.
          //
          // The padding stays unconditionally: it carries `bottomInset`, and
          // without it the last session sits under the tab bar.
          SliverPadding(
            padding: EdgeInsets.fromLTRB(20, Env.showDevTools ? 26 : 0, 20, bottomInset),
            sliver: SliverToBoxAdapter(
              child: Env.showDevTools
                  ? Text(
                      l10n.programDemoNote(afterEvent ? l10n.afterTheEvent : nowLabel),
                      textAlign: TextAlign.center,
                      style: MsText.style(size: 11.5, weight: 400, height: 1.5, color: c.dim),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeHeader extends SliverPersistentHeaderDelegate {
  _TimeHeader(this.label, this.colors, {this.date});

  final String label;
  final MsColors colors;

  /// "Fri 29 Jan" when the group is not on the event day.
  final String? date;

  @override
  double get minExtent => 40;
  @override
  double get maxExtent => 40;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => Container(
    color: colors.app,
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
    alignment: Alignment.centerLeft,
    child: Text.rich(
      TextSpan(
        text: label,
        children: [
          if (date != null) TextSpan(text: '  ·  $date', style: MsText.kicker.copyWith(color: colors.dim)),
        ],
      ),
      style: MsText.kicker.copyWith(color: colors.tx),
    ),
  );

  @override
  bool shouldRebuild(_TimeHeader old) => old.label != label || old.date != date || old.colors != colors;
}

class _NextUpHero extends ConsumerWidget {
  const _NextUpHero();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = ref.watch(nextUpSessionProvider);
    if (next == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final now = ref.watch(eventNowProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Semantics(
        button: true,
        child: GestureDetector(
          onTap: () => context.push(Routes.session(next.id)),
          child: GradientHero(
            radius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.nextInYourDay(next.startsAt.difference(now).inMinutes), style: MsText.style(size: 13, weight: 400, color: const Color(0xE0FFFFFF))),
                const SizedBox(height: 6),
                Text(next.title, style: MsText.style(size: 20, weight: 800, height: 1.25, color: Colors.white)),
                const SizedBox(height: 4),
                Text(next.who, style: MsText.style(size: 13.5, weight: 400, color: const Color(0xEBFFFFFF))),
                const SizedBox(height: 10),
                Text('${next.timeRange}, ${next.placeLabel(l10n, lists)}', style: MsText.style(size: 12.5, weight: 600, color: Colors.white)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LiveRows extends ConsumerWidget {
  const _LiveRows();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final live = ref.watch(liveSessionsProvider);
    if (live.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    return Column(
      children: [
        for (final s in live)
          InkWell(
            onTap: () => context.push(Routes.session(s.id)),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 4),
              child: Row(
                children: [
                  MsLiveBadge(label: l10n.live),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.title, style: MsText.style(size: 14, weight: 700, color: c.tx)),
                        Text(l10n.liveUntil(s.placeLabel(l10n, lists), s.endLabel), style: MsText.small.copyWith(color: c.dim)),
                      ],
                    ),
                  ),
                  MsIcon('next', color: c.dim),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text, {this.action, this.onAction});

  final String text;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Text.rich(
        TextSpan(
          text: text,
          children: [
            if (action != null) ...[
              const TextSpan(text: ' '),
              WidgetSpan(
                child: GestureDetector(
                  onTap: onAction,
                  child: Text(action!, style: MsText.style(size: 14.5, weight: 700, color: c.accent)),
                ),
              ),
            ],
          ],
        ),
        style: MsText.body.copyWith(color: c.mut),
      ),
    );
  }
}

class _Empty extends ConsumerWidget {
  const _Empty({required this.query, required this.onClear});

  final String query;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final searching = query.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(36, 44, 36, 16),
      child: Column(
        children: [
          if (searching) ...[
            Text(l10n.programNoMatch(query), textAlign: TextAlign.center, style: MsText.style(size: 16, weight: 700, color: c.tx)),
            const SizedBox(height: 8),
            Text(
              ref.watch(appTextProvider('program.noMatchHint', l10n.programNoMatchHint)),
              textAlign: TextAlign.center,
              style: MsText.body.copyWith(color: c.mut),
            ),
            const SizedBox(height: 16),
            MsButton.small(label: l10n.clearSearch, variant: MsButtonVariant.ghost, onPressed: onClear),
          ] else
            Text(
              ref.watch(appTextProvider('empty.program', l10n.programEmpty)),
              textAlign: TextAlign.center,
              style: MsText.body.copyWith(color: c.mut),
            ),
        ],
      ),
    );
  }
}
