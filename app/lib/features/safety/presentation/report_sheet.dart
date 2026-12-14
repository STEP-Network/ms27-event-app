import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../data/safety_repository.dart';

/// "Report or block": the sheet an attendee reaches from somebody's profile or
/// from a chat (2026-12-14).
///
/// Both things live on one sheet because they are one thought — *this person
/// is a problem* — and separating them would make somebody choose between
/// telling the organisers and making it stop. Reporting does not block and
/// blocking does not report; the sheet does whichever is asked and says so.
///
/// Nothing here is ever shown to the person being reported. No response, no
/// notification, no change they can see — which is also why neither action
/// needs an "are you sure" beyond the block's own confirmation: there is no
/// outward-facing consequence to take back.
///
/// [messageId] / [questionId] name the thing complained about when the sheet
/// is opened from one, so the organisers see the message rather than having to
/// ask what it said.
Future<void> showReportSheet(
  BuildContext context, {
  required Person person,
  String? messageId,
  String? questionId,
}) => showMsSheet<void>(
  context,
  builder: (_) => ReportSheet(person: person, messageId: messageId, questionId: questionId),
);

class ReportSheet extends ConsumerStatefulWidget {
  const ReportSheet({super.key, required this.person, this.messageId, this.questionId});

  final Person person;
  final String? messageId;
  final String? questionId;

  @override
  ConsumerState<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends ConsumerState<ReportSheet> {
  final _note = TextEditingController();
  ReportReason? _reason;
  bool _warn = false;
  bool _busy = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  String _label(AppLocalizations l10n, ReportReason r) => switch (r) {
    ReportReason.harassment => l10n.safetyReasonHarassment,
    ReportReason.spam => l10n.safetyReasonSpam,
    ReportReason.impersonation => l10n.safetyReasonImpersonation,
    ReportReason.inappropriateContent => l10n.safetyReasonInappropriate,
    ReportReason.other => l10n.safetyReasonOther,
  };

  Future<void> _send() async {
    final reason = _reason;
    if (reason == null) {
      setState(() => _warn = true);
      return;
    }
    setState(() => _busy = true);
    final repo = ref.read(safetyRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    try {
      await repo.report(
        subjectId: widget.person.id,
        reason: reason,
        note: _note.text.trim().isEmpty ? null : _note.text.trim(),
        messageId: widget.messageId,
        questionId: widget.questionId,
      );
      navigator.pop();
      toast.show(l10n.safetySent);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      toast.show(l10n.safetyFailed);
    }
  }

  Future<void> _block() async {
    setState(() => _busy = true);
    final repo = ref.read(safetyRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    try {
      await repo.block(widget.person);
      // Pop twice: the sheet, and the profile of somebody who is no longer
      // there. Leaving their page open behind the sheet would be its own kind
      // of wrong.
      navigator.pop();
      toast.show(l10n.safetyBlocked);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      toast.show(l10n.safetyFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labelStyle = MsText.style(size: 13, weight: 700, color: MsBrand.sheetText);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsSheetHeader(title: l10n.safetyTitle, subtitle: widget.person.name, closeLabel: l10n.close),
        const SizedBox(height: 6),
        Text(l10n.safetyBody, style: MsText.body.copyWith(color: MsBrand.sheetMuted)),
        const SizedBox(height: 18),
        Text(l10n.safetyReasonLabel, style: labelStyle),
        const SizedBox(height: 8),
        MsChipWrap(
          children: [
            for (final r in ReportReason.values)
              MsChip(
                label: _label(l10n, r),
                onSheet: true,
                selected: _reason == r,
                onTap: () => setState(() {
                  _reason = r;
                  _warn = false;
                }),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(l10n.safetyNoteLabel, style: labelStyle),
        const SizedBox(height: 8),
        TextField(
          controller: _note,
          minLines: 3,
          maxLines: 5,
          maxLength: 1000,
          style: MsText.body.copyWith(color: MsBrand.sheetText),
          decoration: InputDecoration(
            counterText: '',
            hintText: l10n.safetyNoteHint,
            hintStyle: MsText.body.copyWith(color: MsBrand.sheetMuted),
            filled: true,
            fillColor: MsBrand.sheetChip,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        if (_warn)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Semantics(
              liveRegion: true,
              child: Text(l10n.safetyPickReason, style: MsText.style(size: 13, weight: 700, color: const Color(0xFFB4235E))),
            ),
          ),
        const SizedBox(height: 16),
        MsButton(label: l10n.safetySend, variant: MsButtonVariant.blue, onPressed: _busy ? null : _send),
        const SizedBox(height: 18),
        const SheetDivider(),
        const SizedBox(height: 14),
        Text(l10n.safetyBlockTitle, style: MsText.style(size: 14.5, weight: 700, color: MsBrand.sheetText)),
        const SizedBox(height: 4),
        Text(l10n.safetyBlockBody, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        const SizedBox(height: 12),
        MsButton(
          label: l10n.safetyBlockCta,
          backgroundColor: MsBrand.liveRed,
          foregroundColor: Colors.white,
          onPressed: _busy ? null : _block,
        ),
      ],
    );
  }
}

/// A hairline between the two halves of the sheet, in the sheet palette.
class SheetDivider extends StatelessWidget {
  const SheetDivider({super.key});

  @override
  Widget build(BuildContext context) => Container(height: 1, color: MsBrand.sheetLine);
}
