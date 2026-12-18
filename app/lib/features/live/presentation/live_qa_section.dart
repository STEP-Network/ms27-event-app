import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../ratings/domain/rating_rules.dart';
import '../data/qa_repository.dart';
import 'poll_card.dart';
import 'question_list.dart';

/// vSession "Live poll" + "Q&A" blocks, behind the `polls` / `qa` flags. Polls
/// `GET /sessions/:id/live` every 5 s while this widget is mounted and the
/// session is live (or Q&A-enabled); 429 / 409 / 403 answers become toasts.
class LiveQaSection extends ConsumerStatefulWidget {
  const LiveQaSection({super.key, required this.session});
  final Session session;

  @override
  ConsumerState<LiveQaSection> createState() => _LiveQaSectionState();
}

class _LiveQaSectionState extends ConsumerState<LiveQaSection> {
  final _input = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  QaRepository get _repo => ref.read(qaRepositoryProvider);
  ToastController get _toast => ref.read(toastControllerProvider.notifier);

  String _errorText(AppLocalizations l10n, ApiException e) => switch (e.code) {
    ApiErrorCodes.rateLimited => l10n.toastQaRateLimited,
    ApiErrorCodes.questionTooLong => l10n.toastQaTooLong,
    ApiErrorCodes.alreadyVoted => l10n.toastPollAlreadyVoted,
    ApiErrorCodes.forbidden => l10n.toastQaClosed,
    _ when e.isConflict => l10n.toastPollClosed,
    _ when e.statusCode == 0 => l10n.onboardErrorNetwork,
    _ => l10n.toastSaveFailed,
  };

  Future<void> _run(Future<void> Function() action) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await action();
    } on ApiException catch (e) {
      _toast.show(_errorText(l10n, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _ask() => _run(() async {
    final l10n = AppLocalizations.of(context);
    await _repo.ask(widget.session.id, _input.text);
    _input.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    _toast.show(l10n.toastQuestionSent);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final s = widget.session;
    final pollsOn = ref.watch(featureFlagProvider('polls'));
    final qaOn = ref.watch(featureFlagProvider('qa'));
    if (!pollsOn && !qaOn) return const SizedBox.shrink();
    final live = ref.watch(liveStateProvider(s.id)).value;
    if (live == null || (!live.isLive && !live.qaEnabled)) return const SizedBox.shrink();
    final questions = [...live.questions]..sort((a, b) {
      if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
      return b.voteCount.compareTo(a.voteCount);
    });
    final hint = feedbackRecipientOf(s) == FeedbackRecipient.speaker ? l10n.qaAskNamed(s.speakerName.split(' ').first) : l10n.qaAskAQuestion;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (pollsOn && live.isLive)
          for (final poll in live.polls) ...[
            const SizedBox(height: 26),
            Text(l10n.livePoll, style: MsText.h2.copyWith(color: c.tx)),
            const SizedBox(height: 10),
            PollCard(poll: poll, busy: _busy, onVote: (optionId) => _run(() => _repo.votePoll(s.id, poll.id, optionId))),
          ],
        if (qaOn) ...[
          const SizedBox(height: 26),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(l10n.qaTitle, style: MsText.h2.copyWith(color: c.tx)),
              const SizedBox(width: 8),
              Flexible(child: Text(l10n.qaQuestionCount(questions.length), overflow: TextOverflow.ellipsis, style: MsText.style(size: 12.5, weight: 600, color: c.dim))),
            ],
          ),
          const SizedBox(height: 10),
          QuestionInput(controller: _input, hint: hint, busy: _busy, onSend: _ask),
          // The room really does see the question without a name, and that
          // is what everybody assumes the whole story is. It is not: the
          // organiser's moderation list shows who asked, because somebody
          // has to be able to act on an abusive one. Saying both halves
          // costs a line (2026-12-17).
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(l10n.qaNotAnonymous, style: MsText.small.copyWith(color: c.dim)),
          ),
          for (final q in questions) QuestionRow(question: q, onVote: q.mine || _busy ? null : () => _run(() => _repo.toggleVote(s.id, q))),
          const SizedBox(height: 10),
          Text(l10n.qaModeratorNote, style: MsText.small.copyWith(color: c.dim)),
        ],
      ],
    );
  }
}
