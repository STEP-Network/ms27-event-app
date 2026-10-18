import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/logic/next_up.dart';
import '../../../core/logic/seats.dart';
import '../../../core/logic/time.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../agenda/data/cached_agenda_repository.dart';
import '../../agenda/presentation/agenda_actions.dart';
import '../../agenda/presentation/day_providers.dart';
import '../../content/data/cached_content_repository.dart';
import '../../live/presentation/live_qa_section.dart';
import '../../ratings/data/rating_repository.dart';
import '../../ratings/presentation/rating_block.dart';
import '../data/cached_program_repository.dart';
import 'materials_row.dart';
import 'session_labels.dart';

/// vSession: gradient header, clash card, rating block / masterclass capacity
/// card / add toggle, slides + recording after the end, live poll and Q&A while
/// live, about, speaker row and the map link.
class SessionScreen extends ConsumerWidget {
  const SessionScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final session = ref.watch(sessionByIdProvider(id));
    if (session == null) {
      return const Scaffold(
        body: SafeArea(
          child: Column(children: [BackHeader(title: '')]),
        ),
      );
    }
    final s = session;
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final nowMin = ref.watch(nowMinutesProvider);
    final live = isLive(s, nowMin);
    final past = isPast(s, nowMin);
    final agenda = ref.watch(agendaBySessionProvider)[s.id];
    final mine = agenda?.isMine ?? false;
    final overlaps = past
        ? const <DayItem>[]
        : ref.watch(overlapsForSessionProvider(s.id));
    final rateable = ref.watch(canRateProvider(s.id));
    final actions = AgendaActions(ref, l10n);
    ref.listen(agendaFailuresProvider, (_, next) {
      final f = next.value;
      if (f != null && f.sessionId == s.id) actions.showFailure(f);
    });
    final bottom = context.scrollBottomInset;

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The hero grows with its text (200 % scaling) instead of a fixed 300 px.
            GradientHero(
              padding: EdgeInsets.zero,
              blobs: const [VecPlacement(size: 520, right: -180, top: -150)],
              minHeight: 300 + MediaQuery.paddingOf(context).top,
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Row(
                        children: [
                          MsIconButton(
                            icon: const MsIcon('back'),
                            label: l10n.back,
                            onHero: true,
                            onPressed: () => context.canPop()
                                ? context.pop()
                                : context.go(Routes.program),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (live) MsLiveBadge(label: l10n.live),
                              Container(
                                constraints: const BoxConstraints(
                                  minHeight: 34,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                ),
                                decoration: BoxDecoration(
                                  color: s.isMasterclass
                                      ? MsBrand.pink
                                      : const Color(0x33FFFFFF),
                                  borderRadius: BorderRadius.circular(17),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  s.heroChipLabel(l10n, lists),
                                  style: MsText.chip.copyWith(
                                    color: s.isMasterclass
                                        ? MsBrand.ink
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            s.title,
                            style: MsText.display.copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${s.timeRange}, ${s.placeLabel(l10n, lists)}',
                            style: MsText.style(
                              size: 14.5,
                              weight: 400,
                              color: const Color(0xEBFFFFFF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 56),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (overlaps.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: MsCard(
                        borderColor: const Color(0x8CF8C9DF),
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MsIcon('alert', color: c.warn),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text.rich(
                                TextSpan(
                                  text: l10n.sessionOverlapsDetail(
                                    mine
                                        ? l10n.sessionOverlaps
                                        : l10n.sessionWouldOverlap,
                                    overlaps.first.title,
                                    hhmm(overlaps.first.startMin),
                                    hhmm(overlaps.first.endMin),
                                    overlaps.length > 1
                                        ? l10n.andNMore(overlaps.length - 1)
                                        : '',
                                  ),
                                ),
                                style: MsText.style(
                                  size: 13.5,
                                  weight: 400,
                                  height: 1.45,
                                  color: c.tx,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (rateable)
                    SessionRatingBlock(session: s)
                  else if (s.isMasterclass && !past)
                    _CapacityCard(
                      session: s,
                      mine: mine,
                      waiting: agenda?.kind == AgendaKind.waitlisted,
                      actions: actions,
                    )
                  else if (!past && !s.isBreak)
                    MsButton(
                      label: mine ? l10n.inMyDay : l10n.addToMyDay,
                      icon: MsIcon(mine ? 'check' : 'plus'),
                      variant: mine
                          ? MsButtonVariant.ghost
                          : MsButtonVariant.primary,
                      onPressed: () => actions.toggle(s),
                    ),
                  if (past && !s.isBreak) MaterialsRow(session: s),
                  if (!s.isBreak) LiveQaSection(session: s),
                  const SizedBox(height: 26),
                  Text(l10n.about, style: MsText.h2.copyWith(color: c.tx)),
                  const SizedBox(height: 10),
                  Text(
                    s.description,
                    style: MsText.body.copyWith(color: c.mut),
                  ),
                  if (!s.isBreak) ...[
                    const SizedBox(height: 10),
                    _PersonRow(
                      leading: MsAvatar(
                        name: s.speakerName,
                        color: MsBrand.purple,
                      ),
                      title: s.speakerName,
                      subtitle: s.speakerCompany,
                    ),
                  ],
                  _PersonRow(
                    leading: MsAvatar(
                      color: c.surf2,
                      child: MsIcon('map', color: c.tx),
                    ),
                    title: l10n.showOnMap,
                    subtitle: s.placeLabel(l10n, lists),
                    trailing: MsIcon('next', color: c.dim),
                    onTap: () => context.push(
                      Routes.map(branch: _branch(context), loc: s.loc),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _branch(BuildContext context) {
    final first = GoRouterState.of(context).uri.path
        .split('/')
        .where((s) => s.isNotEmpty)
        .firstOrNull;
    return '/${first ?? 'program'}';
  }
}

class _CapacityCard extends ConsumerWidget {
  const _CapacityCard({
    required this.session,
    required this.mine,
    required this.waiting,
    required this.actions,
  });

  final Session session;
  final bool mine;
  final bool waiting;
  final AgendaActions actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final s = session;
    // Seat counts come from `GET /sessions/:id/availability`, refreshed when the
    // screen opens; the programme's bookedCount is the fallback.
    ref.watch(availabilityRefreshProvider(s.id));
    final a = ref.watch(availabilityProvider).value?[s.id];
    final capacity = a?.capacity ?? s.capacity ?? 0;
    final others = a?.bookedByOthers ?? s.baseBooked ?? 0;
    final left = seatsLeft(
      capacity: capacity,
      bookedByOthers: others,
      mine: mine,
    );
    final booked = seatsBooked(
      capacity: capacity,
      bookedByOthers: others,
      mine: mine,
    );
    final waitingCount = a?.waitlistCount ?? 0;
    final waitlistOpen = a?.waitlistEnabled ?? true;

    final Widget? cta;
    final String note;
    if (mine) {
      cta = MsButton.ghost(
        label: l10n.cancelMySeat,
        onPressed: () => actions.cancelBooking(s),
      );
      note = l10n.cancelFreesSeat;
    } else if (left > 0) {
      cta = MsButton(label: l10n.bookASeat, onPressed: () => actions.book(s));
      note = l10n.bookingAddsToMyDay;
    } else if (waiting) {
      cta = MsButton.ghost(
        label: l10n.leaveWaitlist,
        onPressed: () => actions.leaveWaitlist(s),
      );
      note = l10n.waitlistPushNote;
    } else if (waitlistOpen) {
      cta = MsButton(
        label: l10n.joinWaitlist,
        onPressed: () => actions.joinWaitlist(s),
      );
      note = l10n.peopleWaiting(waitingCount);
    } else {
      cta = null;
      note = l10n.waitlistClosed;
    }

    return MsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  mine
                      ? l10n.yourSeatIsBooked
                      : left > 0
                      ? l10n.seatsLeft(left)
                      : l10n.full,
                  style: MsText.style(size: 14, weight: 700, color: c.tx),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.bookedOfCapacity(booked, capacity),
                style: MsText.small.copyWith(color: c.dim),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: SizedBox(
              height: 6,
              child: Stack(
                children: [
                  Container(color: c.line),
                  FractionallySizedBox(
                    widthFactor: fillRatio(capacity: capacity, booked: booked),
                    child: Container(color: c.mcTag),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ?cta,
          const SizedBox(height: 10),
          Text(
            note,
            textAlign: TextAlign.center,
            style: MsText.small.copyWith(color: c.dim),
          ),
        ],
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.leading,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final row = Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: c.line)),
      ),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: MsText.bold15.copyWith(color: c.tx)),
                if (subtitle.isNotEmpty)
                  Text(subtitle, style: MsText.small.copyWith(color: c.mut)),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
    if (onTap == null) return row;
    return Semantics(
      button: true,
      child: InkWell(onTap: onTap, child: row),
    );
  }
}
