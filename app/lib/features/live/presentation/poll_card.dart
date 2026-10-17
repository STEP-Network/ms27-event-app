import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/poll_math.dart';

/// `.pollopt` card: options as buttons until I vote; then bars with
/// percentages, disabled, and the vote count. Results also show once closed.
class PollCard extends StatelessWidget {
  const PollCard({super.key, required this.poll, required this.onVote, this.busy = false});

  final LivePoll poll;
  final ValueChanged<String>? onVote;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final results = poll.results;
    final showResults = results != null && (poll.voted || !poll.isOpen);
    final counts = [for (final o in poll.options) results?[o.id] ?? 0];
    final pct = pollPercentages(counts);
    final total = poll.total ?? counts.fold<int>(0, (a, b) => a + b);
    final canVote = poll.isOpen && !poll.voted && !busy && onVote != null;

    return MsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(poll.question, style: MsText.style(size: 15, weight: 700, color: c.tx)),
          const SizedBox(height: 10),
          for (final (i, o) in poll.options.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _Option(
                label: o.label,
                mine: poll.myVote == o.id,
                percent: showResults ? pct[i] : null,
                onTap: canVote ? () => onVote!(o.id) : null,
              ),
            ),
          const SizedBox(height: 2),
          Text(
            showResults
                ? l10n.pollVotesLed(total)
                : poll.isOpen
                    ? l10n.pollVoteToSee
                    : l10n.pollClosed,
            style: MsText.small.copyWith(color: c.dim),
          ),
        ],
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({required this.label, required this.mine, required this.percent, required this.onTap});

  final String label;
  final bool mine;
  final int? percent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final reduce = MediaQuery.disableAnimationsOf(context);
    final child = Container(
      constraints: const BoxConstraints(minHeight: 46),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: c.surf2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: mine ? c.accent : Colors.transparent, width: mine ? 1.5 : 1),
      ),
      child: Stack(
        children: [
          if (percent != null)
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerLeft,
                child: AnimatedFractionallySizedBox(
                  duration: reduce ? Duration.zero : const Duration(milliseconds: 400),
                  widthFactor: percent! / 100,
                  child: Container(color: mine ? c.accent.withValues(alpha: .22) : c.line2.withValues(alpha: .6)),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Expanded(child: Text(label, style: MsText.style(size: 14, weight: mine ? 700 : 500, color: c.tx))),
                if (percent != null) Text('$percent%', style: MsText.style(size: 14, weight: 800, color: c.tx)),
              ],
            ),
          ),
        ],
      ),
    );
    return Semantics(
      button: onTap != null,
      selected: mine,
      label: percent == null ? label : '$label, $percent%',
      child: onTap == null ? child : InkWell(borderRadius: BorderRadius.circular(14), onTap: onTap, child: child),
    );
  }
}
