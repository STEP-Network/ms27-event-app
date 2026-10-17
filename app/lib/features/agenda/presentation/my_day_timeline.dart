import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/logic/time.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../meet/data/cached_meeting_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../../program/presentation/session_labels.dart';
import '../../ratings/data/rating_repository.dart';
import '../../ratings/presentation/rating_block.dart';
import 'agenda_actions.dart';

/// `.tl`: vertical rule at 46 px, time labels in the gutter, now-line in cyan.
class DayTimeline extends ConsumerWidget {
  const DayTimeline({
    super.key,
    required this.items,
    required this.nowMin,
    required this.nowLabel,
    required this.afterEvent,
  });

  final List<DayItem> items;
  final int nowMin;
  final String nowLabel;
  final bool afterEvent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.ms;
    final l10n = AppLocalizations.of(context);
    final lists = ref.watch(eventListsProvider).value ?? const EventLists();
    final sessions = {
      for (final s in ref.watch(sessionsProvider).value ?? const <Session>[])
        s.id: s,
    };
    final meetings = {
      for (final m in ref.watch(meetingsProvider).value ?? const <Meeting>[])
        m.personId: m,
    };
    final actions = AgendaActions(ref, l10n);
    final children = <Widget>[];
    var nowDone = false;
    for (final a in items) {
      if (!nowDone && a.startMin >= nowMin && !afterEvent) {
        children.add(_NowLine(label: l10n.nowLabel(nowLabel)));
        nowDone = true;
      }
      final past = a.endMin <= nowMin;
      final clash = a.clash && !past;
      final rateable = a.kind != DayItemKind.meeting && ref.watch(canRateProvider(a.id));
      children.add(
        _TimelineItem(
          item: a,
          past: past && !rateable,
          clash: clash,
          rateable: rateable,
          subtitle: a.subtitleLabel(
            l10n,
            lists,
            sessions[a.id],
            meetings[a.personId],
          ),
          onRemove: clash ? () => actions.removeDayItem(a) : null,
          removeLabel: a.kind == DayItemKind.meeting
              ? l10n.cancel
              : l10n.remove,
        ),
      );
    }
    if (!nowDone && !afterEvent) {
      children.add(_NowLine(label: l10n.nowLabel(nowLabel)));
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Stack(
        children: [
          Positioned(
            left: 46,
            top: 6,
            bottom: 0,
            child: Container(width: 2, color: c.line),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ],
      ),
    );
  }
}

class _NowLine extends StatelessWidget {
  const _NowLine({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(0, 4, 0, 14),
    child: SizedBox(
      height: 16,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Positioned(
            left: 40,
            right: 0,
            child: Container(height: 2, color: MsBrand.cyan),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: MsBrand.cyan,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              label,
              style: MsText.style(size: 11, weight: 800, color: Colors.white),
            ),
          ),
        ],
      ),
    ),
  );
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.item,
    required this.past,
    required this.clash,
    required this.subtitle,
    required this.onRemove,
    required this.removeLabel,
    this.rateable = false,
  });

  final DayItem item;
  final bool past;
  final bool clash;
  final bool rateable;
  final String subtitle;
  final VoidCallback? onRemove;
  final String removeLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final l10n = AppLocalizations.of(context);
    final isMeeting = item.kind == DayItemKind.meeting;
    return Opacity(
      opacity: past ? .5 : 1,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 62,
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  hhmm(item.startMin),
                  style: MsText.kicker.copyWith(color: clash ? c.warn : c.tx),
                ),
              ),
            ),
            Expanded(
              child: MsCard(
                padding: EdgeInsets.zero,
                color: isMeeting ? c.surf2 : null,
                borderColor: clash ? const Color(0x8CF8C9DF) : null,
                clip: Clip.antiAlias,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => isMeeting
                              ? context.push(
                                  Routes.person(
                                    item.personId!,
                                    branch: Routes.day,
                                  ),
                                )
                              : context.push(
                                  Routes.session(item.id, branch: Routes.day),
                                ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MsTag(label: subtitle, kind: item.tagKind),
                                const SizedBox(height: 4),
                                Text(
                                  item.title,
                                  style: MsText.bold14.copyWith(color: c.tx),
                                ),
                                const SizedBox(height: 2),
                                Text.rich(
                                  TextSpan(
                                    text: rangeLabel(
                                      item.startMin,
                                      item.endMin,
                                    ),
                                    children: [
                                      if (clash)
                                        TextSpan(
                                          text: ' ${l10n.overlaps}',
                                          style: MsText.style(
                                            size: 12.5,
                                            weight: 700,
                                            color: c.warn,
                                          ),
                                        ),
                                    ],
                                  ),
                                  style: MsText.small.copyWith(color: c.dim),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (rateable)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            border: Border(left: BorderSide(color: c.line)),
                          ),
                          alignment: Alignment.center,
                          child: RatePill(sessionId: item.id, bordered: false),
                        )
                      else if (onRemove != null)
                        Semantics(
                          button: true,
                          label: '$removeLabel: ${item.title}',
                          child: InkWell(
                            onTap: onRemove,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              decoration: BoxDecoration(
                                border: Border(left: BorderSide(color: c.line)),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                removeLabel,
                                style: MsText.style(
                                  size: 12.5,
                                  weight: 700,
                                  color: c.warn,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
