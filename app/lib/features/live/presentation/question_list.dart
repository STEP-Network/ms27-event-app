import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/poll_math.dart';

/// `.search` style input with a 200-character counter; Enter submits.
class QuestionInput extends StatelessWidget {
  const QuestionInput({super.key, required this.controller, required this.hint, required this.onSend, this.busy = false});

  final TextEditingController controller;
  final String hint;
  final VoidCallback onSend;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (_, v, _) {
        final over = v.text.trim().length > questionMaxLength;
        final canSend = !busy && questionValidationError(v.text) == null;
        return Container(
          padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
          decoration: BoxDecoration(color: c.surf, borderRadius: BorderRadius.circular(16), border: Border.all(color: over ? c.warn : c.line)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Semantics(
                  textField: true,
                  label: l10n.qaYourQuestion,
                  child: TextField(
                    controller: controller,
                    minLines: 1,
                    maxLines: 4,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => canSend ? onSend() : null,
                    style: MsText.style(size: 15, weight: 500, color: c.tx),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      hintText: hint,
                      hintStyle: MsText.style(size: 15, weight: 500, color: c.dim),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 6, right: 6, bottom: 10),
                child: Text('${v.text.trim().length}/$questionMaxLength', style: MsText.style(size: 11.5, weight: 600, color: over ? c.warn : c.dim)),
              ),
              Semantics(
                button: true,
                label: l10n.qaSendQuestion,
                child: Material(
                  color: c.priBg,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: canSend ? onSend : null,
                    child: SizedBox(width: 40, height: 40, child: Center(child: Opacity(opacity: canSend ? 1 : .45, child: MsIcon('send', color: c.priTx)))),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// `.qa` row: upvote button (toggle, disabled on my own), text, byline.
class QuestionRow extends StatelessWidget {
  const QuestionRow({super.key, required this.question, required this.onVote});

  final LiveQuestion question;
  final VoidCallback? onVote;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final q = question;
    final on = q.voted;
    final byline = q.mine ? l10n.qaYou : (q.author ?? l10n.qaAnonymous);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            button: true,
            toggled: on,
            enabled: onVote != null,
            label: l10n.qaUpvote,
            child: Material(
              color: on ? c.onBg : c.surf,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: on ? c.onBg : c.line2)),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: onVote,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 48, minHeight: 44),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MsIcon('up', size: 16, color: on ? c.onTx : c.tx),
                      const SizedBox(width: 4),
                      Text('${q.voteCount}', style: MsText.style(size: 13, weight: 800, color: on ? c.onTx : c.tx)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(q.body, style: MsText.style(size: 14.5, weight: 500, height: 1.45, color: c.tx)),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(byline, style: MsText.small.copyWith(color: c.dim)),
                    if (q.answered) ...[
                      const SizedBox(width: 8),
                      Text(l10n.qaAnswered, style: MsText.style(size: 11.5, weight: 800, color: c.ok)),
                    ],
                    if (q.pinned) ...[
                      const SizedBox(width: 8),
                      Text(l10n.qaPinned, style: MsText.style(size: 11.5, weight: 800, color: c.accent)),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
