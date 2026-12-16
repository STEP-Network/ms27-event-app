import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../data/lead_request_repository.dart';

/// "Share your details?" — the moment the consent is actually given
/// (2026-12-16).
///
/// This sheet is the whole legal basis for a stand ever holding a contact
/// detail. The ticket terms cover name, company and job title; an address
/// needs her own yes, at the moment it is asked for, and this is that moment.
///
/// So three things are not negotiable here. The stand is named, because a
/// consent to "a sponsor" is not specific. What they would get is listed
/// field by field rather than described, because she should not have to
/// guess what "your details" means. And both buttons are the same size:
/// making the yes prettier than the no is the oldest way to collect a
/// consent that is not freely given.
///
/// The answer goes through the outbox, so it counts the moment she taps it
/// even in a hall with no signal, and the sheet closes rather than spinning.
Future<void> showLeadRequestSheet(BuildContext context, LeadRequest request) =>
    showMsSheet<void>(context, builder: (_) => LeadRequestSheet(request: request));

class LeadRequestSheet extends ConsumerStatefulWidget {
  const LeadRequestSheet({super.key, required this.request});

  final LeadRequest request;

  @override
  ConsumerState<LeadRequestSheet> createState() => _LeadRequestSheetState();
}

class _LeadRequestSheetState extends ConsumerState<LeadRequestSheet> {
  bool _busy = false;

  Future<void> _answer({required bool approve}) async {
    if (_busy) return;
    setState(() => _busy = true);
    final repo = ref.read(leadRequestRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    // Her own clock, not the server's: she may answer here and the phone may
    // not find signal until she is on the train home.
    await repo.decide(widget.request.id, approve: approve, at: DateTime.now());
    navigator.pop();
    toast.show(approve ? l10n.leadRequestShared(widget.request.companyName) : l10n.leadRequestRefused);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final f = widget.request.willShare;
    final rows = <(String, String)>[
      (l10n.profileName, f.name),
      if (f.title?.isNotEmpty ?? false) (l10n.profileTitleField, f.title!),
      if (f.company?.isNotEmpty ?? false) (l10n.profileCompany, f.company!),
      (l10n.leadRequestFieldEmail, f.email),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsSheetHeader(title: l10n.leadRequestTitle, subtitle: widget.request.companyName, closeLabel: l10n.close),
        const SizedBox(height: 6),
        Text(l10n.leadRequestBody(widget.request.companyName), style: MsText.body.copyWith(color: MsBrand.sheetMuted)),
        const SizedBox(height: 18),
        Text(l10n.leadRequestWhatTheyGet, style: MsText.style(size: 13, weight: 700, color: MsBrand.sheetText)),
        const SizedBox(height: 8),
        // Named field by field. "Your details" is not something anybody can
        // agree to without being told what it covers.
        DecoratedBox(
          decoration: BoxDecoration(color: MsBrand.sheetChip, borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (label, value) in rows)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(width: 96, child: Text(label, style: MsText.small.copyWith(color: MsBrand.sheetMuted))),
                        Expanded(child: Text(value, style: MsText.body.copyWith(color: MsBrand.sheetText))),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(l10n.leadRequestFinal, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
        const SizedBox(height: 16),
        // Equal weight, deliberately. A consent collected with a loud yes and
        // a quiet no is not freely given.
        Row(
          children: [
            Expanded(
              child: MsButton(
                key: const ValueKey('leadRequestDecline'),
                label: l10n.leadRequestDecline,
                variant: MsButtonVariant.ghost,
                onPressed: _busy ? null : () => _answer(approve: false),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: MsButton(
                key: const ValueKey('leadRequestApprove'),
                label: l10n.leadRequestApprove,
                variant: MsButtonVariant.blue,
                onPressed: _busy ? null : () => _answer(approve: true),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
