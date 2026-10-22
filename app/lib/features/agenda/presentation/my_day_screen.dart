import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/day_items.dart';
import '../../../core/logic/ics.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import '../../meet/data/cached_meeting_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../../program/presentation/session_labels.dart';
import '../../ratings/data/rating_repository.dart';
import 'day_providers.dart';
import 'my_day_timeline.dart';

/// vDay: tinted background, gradient hero, clash card, timeline with the now-line
/// and Remove/Cancel on clashing items.
class MyDayScreen extends ConsumerWidget {
  const MyDayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final items = ref.watch(dayItemsProvider);
    final now = ref.watch(eventNowProvider);
    final nowLabel = ref.watch(nowLabelProvider);
    final afterEvent = ref.watch(isAfterEventProvider);
    final remind = ref.watch(profileProvider).value?.remindersOn ?? true;
    final next = items.where((a) => !a.startsAt.isBefore(now)).firstOrNull;
    final toRate = ref.watch(sessionsToRateProvider).length;
    final clashes = items.where((a) => a.clash && a.endsAt.isAfter(now)).length;
    final bottom = context.scrollBottomInset;

    final hero = GradientHero(
      blobs: const [VecPlacement(size: 420, right: -170, top: -170)],
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.paddingOf(context).top + 22,
        20,
        20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.myDayTitle,
                      style: MsText.display.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.myDayItemsPlanned(items.length) +
                          (next == null
                              ? ''
                              : l10n.myDayNext(
                                  next.title,
                                  next.startLabel,
                                )),
                      style: MsText.style(
                        size: 13.5,
                        weight: 400,
                        color: const Color(0xEBFFFFFF),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              MsIconButton(
                icon: const MsIcon('map'),
                label: l10n.venueMap,
                onHero: true,
                onPressed: () => context.push(Routes.map(branch: Routes.day)),
              ),
            ],
          ),
          if (items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: MsButton.small(
                label: l10n.addToCalendar,
                variant: MsButtonVariant.ghost,
                onHero: true,
                onPressed: () => _shareIcs(context, ref, items),
              ),
            ),
        ],
      ),
    );

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.alphaBlend(const Color(0x1A1E5AC8), c.app),
              Color.alphaBlend(const Color(0x1FA069B4), c.app),
              Color.alphaBlend(const Color(0x0F009FE3), c.app),
            ],
            stops: const [0, .6, 1],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            hero,
            const Padding(padding: EdgeInsets.only(top: 16), child: OfflineChip()),
            if (items.isEmpty)
              _Empty(l10n: l10n)
            else ...[
              const SizedBox(height: 16),
              if (clashes > 0)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: MsCard(
                    borderColor: const Color(0x8CF8C9DF),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MsIcon('alert', color: c.warn),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.itemsOverlap(clashes),
                                style: MsText.bold15.copyWith(color: c.warn),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.itemsOverlapHint,
                                style: MsText.style(
                                  size: 13.5,
                                  weight: 400,
                                  height: 1.5,
                                  color: c.mut,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (toRate > 0)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: MsCard(
                    borderColor: const Color(0x80F2C46B),
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                    child: Row(
                      children: [
                        MsIcon('star', color: c.gold),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              text: l10n.myDayToRate(toRate),
                              style: MsText.style(size: 13.5, weight: 700, color: c.tx),
                              children: [
                                TextSpan(text: ' ${l10n.myDayToRateSub}', style: MsText.style(size: 13.5, weight: 400, color: c.tx)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (remind)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  child: Text(
                    l10n.remindersOnNote,
                    style: MsText.small.copyWith(color: c.dim),
                  ),
                ),
              DayTimeline(
                items: items,
                now: now,
                nowLabel: nowLabel,
                afterEvent: afterEvent,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "Add to calendar": every My day item as a VEVENT, handed to the share sheet
/// as `media-summit-27.ics` (Calendar, Mail, Files… import it).
Future<void> _shareIcs(BuildContext context, WidgetRef ref, List<DayItem> items) async {
  final l10n = AppLocalizations.of(context);
  final lists = ref.read(eventListsProvider).value ?? const EventLists();
  final sessions = {for (final s in ref.read(sessionsProvider).value ?? const <Session>[]) s.id: s};
  final meetings = {for (final m in ref.read(meetingsProvider).value ?? const <Meeting>[]) m.personId: m};
  final toast = ref.read(toastControllerProvider.notifier);
  if (items.isEmpty) {
    toast.show(l10n.calendarEmpty);
    return;
  }
  final ics = buildIcs(
    calendarName: l10n.icsTitle,
    stamp: DateTime.now(),
    events: [
      for (final a in items)
        IcsEvent(
          uid: 'ms27-${a.id}@mediasummit.io',
          start: a.startsAt,
          end: a.endsAt,
          summary: a.title,
          location: a.kind == DayItemKind.meeting
              ? (meetings[a.personId]?.location ?? '')
              : (sessions[a.id]?.placeLabel(l10n, lists) ?? ''),
          description: a.subtitleLabel(l10n, lists, sessions[a.id], meetings[a.personId]),
        ),
    ],
  );
  final box = context.findRenderObject() as RenderBox?;
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile.fromData(utf8.encode(ics), mimeType: 'text/calendar', name: 'media-summit-27.ics')],
      fileNameOverrides: const ['media-summit-27.ics'],
      subject: l10n.icsTitle,
      sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
    ),
  );
}

class _Empty extends ConsumerWidget {
  const _Empty({required this.l10n});
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.ms;
    return Padding(
      padding: const EdgeInsets.fromLTRB(36, 44, 36, 16),
      child: Column(
        children: [
          MsIcon('day', size: 40, color: c.dim),
          const SizedBox(height: 8),
          Text(
            ref.watch(appTextProvider('empty.myDayTitle', l10n.myDayEmptyTitle)),
            style: MsText.style(size: 17, weight: 700, color: c.tx),
          ),
          const SizedBox(height: 8),
          Text(
            ref.watch(appTextProvider('empty.myDayBody', l10n.myDayEmptyBody)),
            textAlign: TextAlign.center,
            style: MsText.body.copyWith(color: c.mut),
          ),
          const SizedBox(height: 20),
          MsButton(
            label: l10n.openTheProgram,
            expand: false,
            onPressed: () => context.go(Routes.program),
          ),
        ],
      ),
    );
  }
}
