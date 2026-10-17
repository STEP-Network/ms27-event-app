import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../data/rating_repository.dart';
import '../domain/rating_rules.dart';
import 'rate_sheet.dart';

/// vSession rating block: the rated card (stars, tags, quoted feedback, Edit)
/// or the gold "Rate it and give … feedback" CTA. Empty when not rateable.
class SessionRatingBlock extends ConsumerWidget {
  const SessionRatingBlock({super.key, required this.session});
  final Session session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = session;
    if (!ref.watch(canRateProvider(s.id))) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final r = ref.watch(ratingBySessionProvider)[s.id];
    final recipient = feedbackRecipientOf(s);
    final who = switch (recipient) {
      FeedbackRecipient.speaker => s.speakerName.split(' ').first,
      FeedbackRecipient.panel => l10n.rateThePanel,
      FeedbackRecipient.hosts => l10n.rateTheHosts,
      FeedbackRecipient.unannounced => l10n.rateTheSpeaker,
    };
    if (r == null) {
      return MsButton(
        label: l10n.rateCta(who),
        icon: const MsIcon('star'),
        variant: MsButtonVariant.gold,
        onPressed: () => showRateSheet(context, s.id),
      );
    }
    final sentTo = switch (recipient) {
      FeedbackRecipient.speaker => s.speakerName,
      FeedbackRecipient.panel => l10n.rateThePanel,
      FeedbackRecipient.hosts => l10n.rateTheHosts,
      FeedbackRecipient.unannounced => l10n.rateTheSpeaker,
    };
    return MsCard(
      borderColor: const Color(0x80F2C46B),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.rateYourRating, style: MsText.small.copyWith(color: c.dim)),
                    const SizedBox(height: 4),
                    MsStars(value: r.stars, size: 18),
                  ],
                ),
              ),
              MsButton.small(label: l10n.rateEdit, variant: MsButtonVariant.ghost, onPressed: () => showRateSheet(context, s.id)),
            ],
          ),
          if (r.tags.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(r.tags.join(', '), style: MsText.small.copyWith(color: c.dim)),
          ],
          if (r.comment.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('"${r.comment}"', style: MsText.style(size: 13.5, weight: 400, height: 1.45, color: c.tx).copyWith(fontStyle: FontStyle.italic)),
            const SizedBox(height: 4),
            Text(r.anonymous ? l10n.rateSentToAnonymously(sentTo) : l10n.rateSentTo(sentTo), style: MsText.small.copyWith(color: c.dim)),
          ],
          if (r.pending) ...[
            const SizedBox(height: 6),
            Text(l10n.rateSending, style: MsText.small.copyWith(color: c.dim)),
          ],
        ],
      ),
    );
  }
}

/// Small "Rate" pill / stars for list rows (programme, My day).
class RatePill extends ConsumerWidget {
  const RatePill({super.key, required this.sessionId, this.bordered = true});
  final String sessionId;
  final bool bordered;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final r = ref.watch(ratingBySessionProvider)[sessionId];
    return Semantics(
      button: true,
      label: r == null ? l10n.rateButton : l10n.rateYourRatingEdit,
      child: Material(
        color: r == null && bordered ? c.priBg : Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: r == null && bordered ? c.priBg : c.line2)),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => showRateSheet(context, sessionId),
          child: Container(
            constraints: const BoxConstraints(minWidth: 64),
            height: 38,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.center,
            child: r == null
                ? Text(l10n.rateButton, style: MsText.style(size: 13, weight: 700, color: bordered ? c.priTx : c.gold))
                : MsStars(value: r.stars, size: 12),
          ),
        ),
      ),
    );
  }
}
