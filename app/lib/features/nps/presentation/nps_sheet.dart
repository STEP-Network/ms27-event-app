import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../live/domain/poll_math.dart';
import '../data/nps_repository.dart';

/// `npsSheet`: "How likely are you to recommend…" 0–10 radio grid with the
/// Not likely / Very likely ends, a free-text field, Send. `PUT /me/nps`.
Future<void> showNpsSheet(BuildContext context) =>
    showMsSheet<void>(context, builder: (ctx) => NpsSheet(initial: ProviderScope.containerOf(ctx).read(npsAnswerProvider).value));

class NpsSheet extends ConsumerStatefulWidget {
  const NpsSheet({super.key, this.initial});

  /// The existing answer (read by the opener so the sheet never races the stream).
  final NpsAnswer? initial;

  @override
  ConsumerState<NpsSheet> createState() => _NpsSheetState();
}

class _NpsSheetState extends ConsumerState<NpsSheet> {
  late final TextEditingController _text;
  int? _score;
  bool _warn = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.initial ?? ref.read(npsAnswerProvider).value;
    _score = existing?.score;
    _text = TextEditingController(text: existing?.comment ?? '');
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    if (npsValidationError(_score, comment: _text.text) != null) {
      setState(() => _warn = true);
      return;
    }
    final toast = ref.read(toastControllerProvider.notifier);
    await ref.read(npsRepositoryProvider).answer(NpsAnswer(score: _score!, comment: _text.text.trim(), updatedAt: DateTime.now()));
    if (!mounted) return;
    Navigator.of(context).pop();
    toast.show(l10n.toastNpsThanks);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labelStyle = MsText.style(size: 13, weight: 700, color: MsBrand.sheetText);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsSheetHeader(title: l10n.npsTitle, subtitle: l10n.npsSubtitle, closeLabel: l10n.close),
        const SizedBox(height: 14),
        Text(l10n.npsQuestion, style: labelStyle),
        const SizedBox(height: 10),
        Semantics(
          label: l10n.npsQuestion,
          child: LayoutBuilder(
            builder: (context, constraints) {
              const gap = 6.0;
              final size = ((constraints.maxWidth - gap * 10) / 11).clamp(26.0, 44.0);
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (var i = 0; i <= 10; i++)
                    Semantics(
                      button: true,
                      selected: _score == i,
                      label: '$i',
                      child: Material(
                        color: _score == i ? MsBrand.ink : MsBrand.sheetChip,
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => setState(() {
                            _score = i;
                            _warn = false;
                          }),
                          child: SizedBox(
                            width: size,
                            height: 44,
                            child: Center(child: Text('$i', style: MsText.style(size: 14, weight: 700, color: _score == i ? Colors.white : MsBrand.sheetText))),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(l10n.npsNotLikely, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
            Text(l10n.npsVeryLikely, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
          ],
        ),
        const SizedBox(height: 16),
        Text(l10n.npsChangeQuestion, style: labelStyle),
        const SizedBox(height: 8),
        TextField(
          controller: _text,
          minLines: 3,
          maxLines: 5,
          maxLength: 1000,
          style: MsText.body.copyWith(color: MsBrand.sheetText),
          decoration: InputDecoration(
            counterText: '',
            hintText: l10n.npsPlaceholder,
            hintStyle: MsText.body.copyWith(color: MsBrand.sheetMuted),
            filled: true,
            fillColor: MsBrand.sheetChip,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        // Said plainly, because the sheet beside it offers a rating that IS
        // anonymous and somebody who has just used that one will assume this
        // is the same (2026-12-17). `nps_responses` is keyed by account id —
        // one answer per person is the whole point of the measure — so it
        // cannot be anonymised, and the honest move is to say so before she
        // types rather than to imply otherwise by saying nothing.
        const SizedBox(height: 8),
        Text(l10n.npsNotAnonymous, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        if (_warn)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Semantics(liveRegion: true, child: Text(l10n.npsPickNumberFirst, style: MsText.style(size: 13, weight: 700, color: const Color(0xFFB4235E)))),
          ),
        const SizedBox(height: 16),
        MsButton(label: l10n.send, variant: MsButtonVariant.blue, onPressed: _send),
      ],
    );
  }
}
