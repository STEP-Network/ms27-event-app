import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/ms_overlays.dart';
import '../../inbox/data/cached_inbox_repository.dart';
import '../../more/data/notification_prefs_repository.dart';
import '../data/rating_repository.dart';
import '../domain/rating_rules.dart';
import 'rate_sheet.dart';

part 'rating_prompts.g.dart';

/// Prototype `setClock` → rating prompt: when the clock moves (dev chips, or
/// the real clock crossing a session end) and something in My day can be
/// rated, show one banner + inbox row per session ("How was …?"), honouring the
/// `ratingPrompts` mute. In prod the server sends this push; the local prompt
/// covers the dev clock and a phone that missed the push.
class RatingPromptService {
  RatingPromptService(this.ref, {this.delay = const Duration(milliseconds: 1200)}) {
    ref.listen<DateTime>(eventNowProvider, (_, now) {
      // A jump of five minutes or more (clock chip, resume) re-evaluates; the
      // 30-second ticks do not.
      if (_last != null && now.difference(_last!).abs() >= const Duration(minutes: 5)) {
        Future<void>.delayed(delay, prompt);
      }
      _last = now;
    }, fireImmediately: true);
  }

  final Ref ref;
  final Duration delay;
  final Set<String> _asked = {};
  DateTime? _last;

  Future<void> prompt() async {
    if (ref.read(notificationPrefsProvider).value?['ratingPrompts'] == false) return;
    final due = ref.read(sessionsToRateProvider).where((s) => !_asked.contains(s.id)).toList();
    if (due.isEmpty) return;
    final s = due.last;
    _asked.add(s.id);
    final context = rootNavigatorKey.currentContext;
    if (context == null) return;
    final l10n = AppLocalizations.of(context);
    final who = _recipientLabel(l10n, s);
    final title = l10n.ratePromptTitle(s.title);
    final body = l10n.ratePromptBody(who);
    await ref.read(inboxRepositoryProvider).addLocal(
      InboxItem(id: 'rate-${s.id}', kind: InboxKind.rate, title: title, body: body, createdAt: DateTime.now(), sessionId: s.id, deepLink: 'ms27://program/session/${s.id}'),
    );
    ref.read(bannerControllerProvider.notifier).show(title, body, onTap: () {
      final ctx = rootNavigatorKey.currentContext;
      if (ctx != null) unawaited(showRateSheet(ctx, s.id));
    });
  }

  static String _recipientLabel(AppLocalizations l10n, Session s) => switch (feedbackRecipientOf(s)) {
    FeedbackRecipient.speaker => s.speakerName,
    FeedbackRecipient.panel => l10n.rateThePanel,
    FeedbackRecipient.hosts => l10n.rateTheHosts,
    FeedbackRecipient.unannounced => l10n.rateTheSpeaker,
  };
}

@Riverpod(keepAlive: true)
RatingPromptService ratingPromptService(Ref ref) => RatingPromptService(ref);

/// Toast for a rating the server refused (after the optimistic revert).
String ratingFailureText(AppLocalizations l10n, ApiException e) => switch (e.code) {
  ApiErrorCodes.notInAgenda => l10n.toastRatingNotInAgenda,
  ApiErrorCodes.ratingWindowClosed => l10n.toastRatingWindowClosed,
  _ => l10n.toastSaveFailed,
};

/// Listens for rating failures app-wide; mounted once under the app builder.
class RatingFailureListener extends ConsumerWidget {
  const RatingFailureListener({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    ref.listen(ratingFailuresProvider, (_, next) {
      final f = next.value;
      if (f != null) ref.read(toastControllerProvider.notifier).show(ratingFailureText(l10n, f.error));
    });
    ref.watch(ratingPromptServiceProvider);
    return child;
  }
}
