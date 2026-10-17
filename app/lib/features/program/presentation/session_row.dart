import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../app/theme/ms_theme.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/next_up.dart';
import '../../../core/logic/seats.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../agenda/data/cached_agenda_repository.dart';
import '../../agenda/presentation/agenda_actions.dart';
import '../../agenda/presentation/day_providers.dart';
import '../../content/data/cached_content_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../../ratings/data/rating_repository.dart';
import '../../ratings/presentation/rating_block.dart';
import '../data/cached_program_repository.dart';
import 'session_labels.dart';

/// `.sess.boxed`: one programme row with the kind bar, tags, title, status line and
/// the add toggle or the Book/Booked/Full pill.
class SessionRow extends ConsumerWidget {
  const SessionRow({super.key, required this.session, this.showForYou = true});

  final Session session;
  final bool showForYou;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = session;
    final c = context.ms;
    final l10n = AppLocalizations.of(context);
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final nowMin = ref.watch(nowMinutesProvider);
    final live = isLive(s, nowMin);
    final past = isPast(s, nowMin);
    final agenda = ref.watch(agendaBySessionProvider)[s.id];
    final mine = agenda?.isMine ?? false;
    final waiting = agenda?.kind == AgendaKind.waitlisted;
    final forYou =
        showForYou &&
        ref.watch(myInterestsProvider).isNotEmpty &&
        s.interests.any(ref.watch(myInterestsProvider).contains);
    final overlaps =
        !mine &&
        !past &&
        ref.watch(overlapsForSessionProvider(s.id)).isNotEmpty;

    if (s.isBreak) {
      return _InfoRow(session: s, past: past, label: s.kindLabel(l10n, lists));
    }

    final a = ref.watch(availabilityProvider).value?[s.id];
    final capacity = a?.capacity ?? s.capacity ?? 0;
    final left = s.isMasterclass
        ? seatsLeft(
            capacity: capacity,
            bookedByOthers: a?.bookedByOthers ?? s.baseBooked ?? 0,
            mine: mine,
          )
        : 0;

    final String sub;
    if (s.isMasterclass) {
      sub = mine
          ? l10n.youreBooked
          : left <= 0
          ? (waiting ? l10n.fullYoureWaiting : l10n.fullWaitlistOpen)
          : l10n.seatsLeftOf(left, capacity);
    } else {
      sub = '${s.who}, ${s.timeRange}';
    }

    final actions = AgendaActions(ref, l10n);
    final rateable = ref.watch(canRateProvider(s.id));
    Widget? control;
    if (rateable) {
      control = RatePill(sessionId: s.id);
    } else if (s.isMasterclass) {
      if (mine) {
        control = _Pill(
          label: l10n.booked,
          bg: MsBrand.pink,
          fg: MsBrand.ink,
          onTap: () => _open(context, s.id),
        );
      } else if (!past) {
        control = left <= 0
            ? _Pill(
                label: waiting ? l10n.waiting : l10n.full,
                onTap: () => _open(context, s.id),
              )
            : _Pill(
                label: l10n.book,
                bg: c.priBg,
                fg: c.priTx,
                onTap: () => actions.book(s),
              );
      }
    } else if (!past) {
      control = _AddToggle(
        on: mine,
        label: mine
            ? l10n.removeFromMyDayLabel(s.title)
            : l10n.addToMyDayLabel(s.title),
        onTap: () => actions.toggle(s),
      );
    }

    final bar = s.tagKind.color(c);
    return Opacity(
      opacity: past && !rateable ? .55 : 1,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(MsRadius.boxed),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: c.surf,
              gradient: mine
                  ? const LinearGradient(
                      colors: [Color(0x12009FE3), Color(0x00009FE3)],
                      stops: [0, .6],
                    )
                  : null,
              border: Border.all(color: c.line),
              borderRadius: BorderRadius.circular(MsRadius.boxed),
              boxShadow: c.hasShadow
                  ? const [
                      BoxShadow(
                        color: Color(0x0F1A1A2E),
                        offset: Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 4, color: bar),
                  Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _open(context, s.id),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 12, 0, 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 6,
                                runSpacing: 4,
                                children: [
                                  if (live) MsLiveBadge(label: l10n.live),
                                  MsTag(
                                    label: s.kindLabel(l10n, lists),
                                    kind: s.tagKind,
                                  ),
                                  if (forYou)
                                    Text(
                                      l10n.forYou,
                                      style: MsText.style(
                                        size: 11,
                                        weight: 800,
                                        color: c.accent,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                s.title,
                                style: MsText.title.copyWith(color: c.tx),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                sub,
                                style: s.isMasterclass && mine
                                    ? MsText.style(
                                        size: 13,
                                        weight: 700,
                                        color: c.warn,
                                      )
                                    : MsText.style(
                                        size: 13,
                                        weight: 400,
                                        color: c.mut,
                                      ),
                              ),
                              if (overlaps)
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Text(
                                    l10n.overlapsYourDay,
                                    style: MsText.small.copyWith(color: c.warn),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (control != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 12, 0),
                      child: Center(child: control),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _open(BuildContext context, String id) {
    final branch =
        GoRouterState.of(context).uri.path
            .split('/')
            .where((s) => s.isNotEmpty)
            .firstOrNull ??
        'program';
    context.push(Routes.session(id, branch: '/$branch'));
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.session,
    required this.past,
    required this.label,
  });

  final Session session;
  final bool past;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Opacity(
      opacity: past ? .5 : 1,
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        decoration: BoxDecoration(
          border: Border.all(color: c.line2.withValues(alpha: .6)),
          borderRadius: BorderRadius.circular(MsRadius.boxed),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MsTag(label: label, kind: MsTagKind.info),
            const SizedBox(height: 3),
            Text(session.title, style: MsText.title.copyWith(color: c.tx)),
            const SizedBox(height: 2),
            Text(
              '${session.timeRange}, ${session.who}',
              style: MsText.style(size: 13, weight: 400, color: c.mut),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.add`: 44 px square toggle, cyan when the session is in My day.
class _AddToggle extends StatelessWidget {
  const _AddToggle({
    required this.on,
    required this.label,
    required this.onTap,
  });

  final bool on;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: on ? MsBrand.cyan : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MsRadius.small),
          side: BorderSide(color: on ? MsBrand.cyan : c.line2),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(MsRadius.small),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: MsIcon(
                on ? 'check' : 'plus',
                color: on ? Colors.white : c.tx,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// `.pillb`: 76×38 pill for Book / Booked / Full / Waiting.
class _Pill extends StatelessWidget {
  const _Pill({required this.label, this.bg, this.fg, required this.onTap});

  final String label;
  final Color? bg;
  final Color? fg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Material(
      color: bg ?? Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MsRadius.small),
        side: BorderSide(color: bg ?? c.line2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(MsRadius.small),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minWidth: 76),
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          child: Text(
            label,
            style: MsText.style(size: 13, weight: 700, color: fg ?? c.mut),
          ),
        ),
      ),
    );
  }
}
