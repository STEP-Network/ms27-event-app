import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../program/data/cached_program_repository.dart';
import '../data/rating_repository.dart';
import '../domain/rating_rules.dart';

/// `rateSheet(id)`: big stars with a label, the content's rating tags, feedback
/// addressed to the speaker / panel / hosts, "Send anonymously" (default on),
/// Send / Update. Validation: a star is required.
Future<void> showRateSheet(BuildContext context, String sessionId) => showMsSheet<void>(
  context,
  builder: (ctx) => RateSheet(sessionId: sessionId, initial: ProviderScope.containerOf(ctx).read(ratingBySessionProvider)[sessionId]),
);

class RateSheet extends ConsumerStatefulWidget {
  const RateSheet({super.key, required this.sessionId, this.initial});
  final String sessionId;

  /// The existing rating to edit (read by the opener so the sheet never
  /// races the ratings stream).
  final Rating? initial;

  @override
  ConsumerState<RateSheet> createState() => _RateSheetState();
}

class _RateSheetState extends ConsumerState<RateSheet> {
  late final TextEditingController _feedback;
  int _stars = 0;
  List<String> _tags = const [];
  bool _anonymous = true;
  bool _warn = false;
  bool _hadRating = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.initial ?? ref.read(ratingBySessionProvider)[widget.sessionId];
    _hadRating = existing != null;
    _stars = existing?.stars ?? 0;
    _tags = [...?existing?.tags];
    _anonymous = existing?.anonymous ?? true;
    _feedback = TextEditingController(text: existing?.comment ?? '');
  }

  @override
  void dispose() {
    _feedback.dispose();
    super.dispose();
  }

  /// Star labels 0–5 from the ARB (`Tap a star`, `Not for me` … `Excellent`).
  static List<String> starLabels(AppLocalizations l10n) => [l10n.rateTapAStar, l10n.rateStar1, l10n.rateStar2, l10n.rateStar3, l10n.rateStar4, l10n.rateStar5];

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    if (ratingValidationError(_stars, tagCount: _tags.length, comment: _feedback.text) != null) {
      setState(() => _warn = true);
      return;
    }
    final repo = ref.read(ratingRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final leftBefore = ref.read(sessionsToRateProvider).where((s) => s.id != widget.sessionId).length;
    await repo.rate(Rating(sessionId: widget.sessionId, stars: _stars, tags: _tags, comment: _feedback.text.trim(), anonymous: _anonymous));
    if (!mounted) return;
    Navigator.of(context).pop();
    toast.show(leftBefore > 0 ? l10n.toastThanksMoreToRate(leftBefore) : l10n.toastThanksForFeedback);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final s = ref.watch(sessionByIdProvider(widget.sessionId));
    if (s == null) return const SizedBox.shrink();
    final tags = (ref.watch(eventListsProvider).value ?? const EventLists()).ratingTags;
    final recipient = feedbackRecipientOf(s);
    final solo = recipient == FeedbackRecipient.speaker && !s.who.endsWith('Media');
    final who = switch (recipient) {
      FeedbackRecipient.speaker => solo ? s.speakerName : l10n.rateTheSpeakers,
      FeedbackRecipient.panel => l10n.rateThePanel,
      FeedbackRecipient.hosts => l10n.rateTheHosts,
      FeedbackRecipient.unannounced => l10n.rateTheSpeaker,
    };
    final labels = starLabels(l10n);
    final labelStyle = MsText.style(size: 13, weight: 700, color: MsBrand.sheetText);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsSheetHeader(title: l10n.rateHowWasIt, subtitle: '${s.title}, ${s.startLabel}', closeLabel: l10n.close),
        const SizedBox(height: 14),
        Semantics(
          label: l10n.rateRatingLabel,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= 5; i++)
                Semantics(
                  button: true,
                  selected: i == _stars,
                  label: l10n.rateNStars(i),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        _stars = i;
                        _warn = false;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: MsStarGlyph(size: 40, color: i <= _stars ? MsBrand.gold : const Color(0xFFD9D5E6)),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(labels[_stars], textAlign: TextAlign.center, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        const SizedBox(height: 16),
        Text(l10n.rateWhatStoodOut, style: labelStyle),
        const SizedBox(height: 8),
        MsChipWrap(
          children: [
            for (final t in tags)
              MsChip(
                label: t,
                onSheet: true,
                selected: _tags.contains(t),
                onTap: () => setState(() => _tags = _tags.contains(t) ? [for (final x in _tags) if (x != t) x] : [..._tags, t]),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text.rich(
          TextSpan(
            text: l10n.rateFeedbackTo(who),
            children: [TextSpan(text: ' ${l10n.optional}', style: MsText.style(size: 13, weight: 400, color: MsBrand.sheetMuted))],
          ),
          style: labelStyle,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _feedback,
          minLines: 3,
          maxLines: 5,
          maxLength: 1000,
          style: MsText.body.copyWith(color: MsBrand.sheetText),
          decoration: InputDecoration(
            counterText: '',
            hintText: l10n.rateFeedbackPlaceholder,
            hintStyle: MsText.body.copyWith(color: MsBrand.sheetMuted),
            filled: true,
            fillColor: MsBrand.sheetChip,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.rateSendAnonymously, style: MsText.style(size: 14.5, weight: 700, color: MsBrand.sheetText)),
                  Text(solo ? l10n.rateWontSeeYourName(s.speakerName.split(' ').first) : l10n.rateTheyWontSeeYourName, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            MsToggle(value: _anonymous, onChanged: (v) => setState(() => _anonymous = v), label: l10n.rateSendAnonymously),
          ],
        ),
        const SizedBox(height: 12),
        Text(l10n.rateReportNote, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        if (_warn)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Semantics(liveRegion: true, child: Text(l10n.ratePickStarFirst, style: MsText.style(size: 13, weight: 700, color: const Color(0xFFB4235E)))),
          ),
        const SizedBox(height: 16),
        MsButton(label: _hadRating ? l10n.rateUpdate : l10n.rateSend, variant: MsButtonVariant.blue, onPressed: _send),
      ],
    );
  }
}
