import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../data/qa_repository.dart';
import 'poll_card.dart';

/// vSession "Live poll" block, behind the `polls` flag. Polls
/// `GET /sessions/:id/live` every 5 s while this widget is mounted and the
/// session is live; 429 / 409 answers become toasts. The Q&A half of this
/// section was removed on 2026-12-22 (the organisers' call) — the server
/// keeps answering `questions: []` for older builds.
class LiveQaSection extends ConsumerStatefulWidget {
  const LiveQaSection({super.key, required this.session});
  final Session session;

  @override
  ConsumerState<LiveQaSection> createState() => _LiveQaSectionState();
}

class _LiveQaSectionState extends ConsumerState<LiveQaSection> {
  bool _busy = false;

  QaRepository get _repo => ref.read(qaRepositoryProvider);
  ToastController get _toast => ref.read(toastControllerProvider.notifier);

  String _errorText(AppLocalizations l10n, ApiException e) => switch (e.code) {
    ApiErrorCodes.alreadyVoted => l10n.toastPollAlreadyVoted,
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final s = widget.session;
    final pollsOn = ref.watch(featureFlagProvider('polls'));
    if (!pollsOn) return const SizedBox.shrink();
    final live = ref.watch(liveStateProvider(s.id)).value;
    if (live == null || !live.isLive) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final poll in live.polls) ...[
          const SizedBox(height: 26),
          Text(l10n.livePoll, style: MsText.h2.copyWith(color: c.tx)),
          const SizedBox(height: 10),
          PollCard(poll: poll, busy: _busy, onVote: (optionId) => _run(() => _repo.votePoll(s.id, poll.id, optionId))),
        ],
      ],
    );
  }
}
