import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';

/// Lead temperature chips (`rating` hot | warm | cold). Order and keys are the
/// API's; labels come from the ARB.
const leadRatings = ['hot', 'warm', 'cold'];

String leadRatingLabel(AppLocalizations l10n, String rating) => switch (rating) {
  'hot' => l10n.leadHot,
  'warm' => l10n.leadWarm,
  _ => l10n.leadCold,
};

/// The card after a scan, and the expanded row in the list: shared details
/// when the attendee consented, otherwise "hasn't shared details" with the
/// ticket reference; note field and hot / warm / cold chips (`PATCH /leads/:id`).
class LeadResultCard extends StatefulWidget {
  const LeadResultCard({super.key, required this.lead, required this.onNote, required this.onRating, this.isNew = false, this.locale = 'en'});

  final Lead lead;
  final ValueChanged<String> onNote;
  final ValueChanged<String?> onRating;
  final bool isNew;
  final String locale;

  @override
  State<LeadResultCard> createState() => _LeadResultCardState();
}

class _LeadResultCardState extends State<LeadResultCard> {
  late final TextEditingController _note = TextEditingController(text: widget.lead.note ?? '');
  late String _savedNote = widget.lead.note ?? '';
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (!_focus.hasFocus) _saveNote();
    });
  }

  /// Saves once per change (blur and the keyboard's Done both land here).
  void _saveNote() {
    final v = _note.text.trim();
    if (v == _savedNote) return;
    _savedNote = v;
    widget.onNote(v);
  }

  @override
  void dispose() {
    _focus.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final lead = widget.lead;
    final f = lead.sharedFields;
    final time = EventFormat.time(lead.scannedAt, widget.locale);
    return MsCard(
      borderColor: widget.isNew ? const Color(0x73009FE3) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MsAvatar(name: lead.consentGranted ? lead.displayName : '?', color: lead.consentGranted ? MsBrand.blue : c.surf2, foreground: lead.consentGranted ? Colors.white : c.tx, size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.isNew)
                      Text(lead.consentGranted ? l10n.leadSaved : l10n.leadSavedNoDetails, style: MsText.style(size: 11.5, weight: 800, color: c.accent)),
                    Text(lead.consentGranted && f != null ? f.name : l10n.leadTicketRef(lead.ticketRef), style: MsText.style(size: 17, weight: 700, color: c.tx)),
                    if (lead.consentGranted && f != null) ...[
                      if (f.roleLine.isNotEmpty) Text(f.roleLine, style: MsText.body.copyWith(color: c.mut)),
                      Text(f.email, style: MsText.small.copyWith(color: c.accent)),
                    ] else
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        // Three states, not two (2026-12-16). Telling the
                        // stand "hasn't shared their details" the instant
                        // they scan reads as a refusal, and sends them away
                        // when the right move is to ask her to look at her
                        // phone — or, if she has no app yet, to scan her
                        // again once she has.
                        child: Text(
                          switch (lead.decision) {
                            LeadDecision.declined => l10n.leadDeclined,
                            LeadDecision.approved => l10n.leadNoConsent,
                            LeadDecision.pending when lead.attendeeId == null => l10n.leadNoAccount,
                            LeadDecision.pending => l10n.leadPending,
                          },
                          style: MsText.small.copyWith(color: c.mut),
                        ),
                      ),
                    const SizedBox(height: 2),
                    Text(l10n.leadScannedAt(time), style: MsText.small.copyWith(color: c.dim)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MsChipWrap(
            children: [
              for (final r in leadRatings)
                MsChip(label: leadRatingLabel(l10n, r), selected: lead.rating == r, onTap: () => widget.onRating(lead.rating == r ? null : r)),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _note,
            focusNode: _focus,
            minLines: 1,
            maxLines: 3,
            maxLength: 1000,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _saveNote(),
            style: MsText.body.copyWith(color: c.tx),
            decoration: InputDecoration(
              counterText: '',
              hintText: l10n.leadNotePlaceholder,
              hintStyle: MsText.body.copyWith(color: c.dim),
              filled: true,
              fillColor: c.surf2,
              isDense: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            ),
          ),
          if (lead.pending)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(l10n.rateSending, style: MsText.small.copyWith(color: c.dim)),
            ),
        ],
      ),
    );
  }
}
