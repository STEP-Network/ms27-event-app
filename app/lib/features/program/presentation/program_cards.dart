import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/env.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/next_up.dart';
import '../../../core/models/models.dart';
import '../../../core/storage/prefs.dart';
import '../../../core/sync/sync_status.dart';
import '../../../core/widgets/widgets.dart';
import '../../agenda/data/cached_agenda_repository.dart';
import '../../content/data/cached_content_repository.dart';
import '../data/cached_program_repository.dart';

part 'program_cards.g.dart';

const _kitDismissedKey = 'kit_card_dismissed';

/// Prototype `st.kitDismissed`, persisted.
@Riverpod(keepAlive: true)
class KitCardDismissed extends _$KitCardDismissed {
  @override
  bool build() => ref.watch(prefsProvider).getBool(_kitDismissedKey) ?? false;

  Future<void> dismiss() async {
    state = true;
    await ref.read(prefsProvider).setBool(_kitDismissedKey, true);
  }
}

/// Sessions in My day that have ended and can be rated (prototype `toRate`).
@riverpod
List<Session> sessionsToRate(Ref ref) {
  final now = ref.watch(nowMinutesProvider);
  final mine = ref.watch(mineSessionIdsProvider);
  return [
    for (final s in ref.watch(sessionsProvider).value ?? const <Session>[])
      if (mine.contains(s.id) && !s.isBreak && isPast(s, now)) s,
  ]..sort((a, b) => b.endMin.compareTo(a.endMin));
}

/// "Tell your network you're going", behind the `kit` feature flag, dismissable.
class KitCard extends ConsumerWidget {
  const KitCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(featureFlagProvider('kit')) || ref.watch(kitCardDismissedProvider)) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: MsCard(
        borderColor: const Color(0x73009FE3),
        padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => context.push('${Routes.more}/kit'),
                child: Row(
                  children: [
                    const MsAvatar(size: 40, color: MsBrand.linkedIn, child: Text('in', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.kitCardTitle, style: MsText.style(size: 14.5, weight: 700, color: c.tx)),
                          Text(l10n.kitCardSub, style: MsText.small.copyWith(color: c.dim)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.dismiss,
              onPressed: () => ref.read(kitCardDismissedProvider.notifier).dismiss(),
              icon: MsIcon('x', size: 16, color: c.dim),
            ),
          ],
        ),
      ),
    );
  }
}

/// "How was …?" for the latest ended session in My day, behind `ratings`.
/// The rating sheet itself arrives in phase 4; tapping explains that for now.
class RateCard extends ConsumerWidget {
  const RateCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(featureFlagProvider('ratings'))) return const SizedBox.shrink();
    final toRate = ref.watch(sessionsToRateProvider);
    if (toRate.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: MsCard(
        borderColor: const Color(0x80F2C46B),
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        onTap: () => ref.read(toastControllerProvider.notifier).show(l10n.rateStub),
        child: Row(
          children: [
            MsAvatar(size: 40, color: const Color(0x2EF2C46B), child: MsIcon('star', color: c.gold)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.rateCardTitle(toRate.first.title), style: MsText.style(size: 14.5, weight: 700, color: c.tx), maxLines: 2, overflow: TextOverflow.ellipsis),
                  Text('${toRate.length > 1 ? l10n.rateCardMore(toRate.length) : ''}${l10n.rateCardSub}', style: MsText.small.copyWith(color: c.dim)),
                ],
              ),
            ),
            MsIcon('next', color: c.dim),
          ],
        ),
      ),
    );
  }
}

/// "Offline, showing cached programme" when the last sync could not reach the API.
class OfflineChip extends ConsumerWidget {
  const OfflineChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(syncStatusProvider);
    if (Env.isMock || !status.offline) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minHeight: 30),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(color: c.surf2, borderRadius: BorderRadius.circular(15)),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MsIcon('alert', size: 14, color: c.dim),
                const SizedBox(width: 6),
                Text(l10n.offlineCachedProgramme, style: MsText.chip.copyWith(color: c.mut)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
