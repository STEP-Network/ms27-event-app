import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../data/lead_repository.dart';
import 'lead_result_card.dart';
import 'lead_scan_page.dart';

/// Exhibitor "Leads" (role `exhibitor_staff`, `/me.features.leads`): scan a
/// ticket → `POST /leads/scan` → result card; today's leads with search;
/// export CSV through the share sheet (`GET /leads.csv`).
class LeadsScreen extends ConsumerStatefulWidget {
  const LeadsScreen({super.key, this.scanner = showTicketScanPage});

  /// The camera page; tests inject a stub that returns a payload.
  final TicketScanner scanner;

  @override
  ConsumerState<LeadsScreen> createState() => _LeadsScreenState();
}

class _LeadsScreenState extends ConsumerState<LeadsScreen> {
  final _search = TextEditingController();
  String _query = '';
  String? _latestId;
  String? _expandedId;
  bool _busy = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  LeadRepository get _repo => ref.read(leadRepositoryProvider);
  ToastController get _toast => ref.read(toastControllerProvider.notifier);

  Future<void> _scan() async {
    final l10n = AppLocalizations.of(context);
    final qr = await widget.scanner(context, title: l10n.leadScanTitle, hint: l10n.leadScanHint);
    if (qr == null || !mounted) return;
    await _submit(qr);
  }

  Future<void> _submit(String qr) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final lead = await _repo.scan(qr);
      setState(() {
        _latestId = lead.id;
        _expandedId = lead.id;
      });
    } on ApiException catch (e) {
      _toast.show(switch (e.code) {
        ApiErrorCodes.ticketNotFound => l10n.leadTicketNotFound,
        ApiErrorCodes.forbidden => l10n.leadForbidden,
        ApiErrorCodes.consentMissing => l10n.leadNoConsent,
        _ => e.statusCode == 0 ? l10n.onboardErrorNetwork : l10n.scanFailed,
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context);
    try {
      final bytes = await _repo.exportCsv();
      if (!mounted) return;
      final box = context.findRenderObject() as RenderBox?;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, mimeType: 'text/csv', name: 'media-summit-27-leads.csv')],
          fileNameOverrides: const ['media-summit-27-leads.csv'],
          subject: l10n.leadsCsvSubject,
          sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } on ApiException {
      _toast.show(l10n.leadsExportFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final all = ref.watch(leadsProvider).value ?? const <Lead>[];
    final leads = [for (final l in all) if (l.matches(_query)) l];
    final latest = _latestId == null ? null : all.where((l) => l.id == _latestId).firstOrNull;
    final locale = ref.watch(uiLanguageCodeProvider);
    final session = ref.watch(authSessionProvider).value;
    final consented = all.where((l) => l.consentGranted).length;
    final waiting = all.where((l) => l.decision == LeadDecision.pending).length;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: context.scrollBottomInset),
          children: [
            BackHeader(
              title: l10n.leadsTitle,
              trailing: all.isEmpty
                  ? null
                  : TextButton(onPressed: _export, child: Text(l10n.leadsExport, style: MsText.style(size: 13, weight: 700, color: c.accent))),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (session?.companyName != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        session!.standNo == null ? session.companyName! : l10n.leadsStandLine(session.companyName!, session.standNo!),
                        style: MsText.small.copyWith(color: c.dim),
                      ),
                    ),
                  MsButton(label: _busy ? l10n.leadsSaving : l10n.leadsScanTicket, icon: const MsIcon('scan'), onPressed: _busy ? null : _scan),
                  if (latest != null) ...[
                    const SizedBox(height: 14),
                    LeadResultCard(
                      key: ValueKey('latest-${latest.id}'),
                      lead: latest,
                      isNew: true,
                      locale: locale,
                      onNote: (v) => _repo.update(latest.id, note: () => v.isEmpty ? null : v),
                      onRating: (v) => _repo.update(latest.id, rating: () => v),
                    ),
                  ],
                  const SizedBox(height: 22),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(l10n.leadsToday, style: MsText.h2.copyWith(color: c.tx)),
                      const SizedBox(width: 8),
                      if (all.isNotEmpty)
                        Flexible(child: Text(l10n.leadsCountPending(all.length, consented, waiting), overflow: TextOverflow.ellipsis, style: MsText.style(size: 12.5, weight: 600, color: c.dim))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (all.isEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                      child: Column(
                        children: [
                          MsIcon('scan', size: 40, color: c.dim),
                          const SizedBox(height: 8),
                          Text(l10n.leadsEmptyTitle, style: MsText.style(size: 17, weight: 700, color: c.tx)),
                          const SizedBox(height: 6),
                          Text(l10n.leadsEmptyBody, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                        ],
                      ),
                    )
                  else ...[
                    MsSearchField(
                      controller: _search,
                      hint: l10n.leadsSearchPlaceholder,
                      semanticLabel: l10n.leadsSearchPlaceholder,
                      clearLabel: l10n.clearSearch,
                      onChanged: (v) => setState(() => _query = v),
                    ),
                    const SizedBox(height: 10),
                    if (leads.isEmpty) Text(l10n.programNoMatch(_query), style: MsText.body.copyWith(color: c.mut)),
                    for (final lead in leads)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _expandedId == lead.id && lead.id != _latestId
                            ? LeadResultCard(
                                key: ValueKey('row-${lead.id}'),
                                lead: lead,
                                locale: locale,
                                onNote: (v) => _repo.update(lead.id, note: () => v.isEmpty ? null : v),
                                onRating: (v) => _repo.update(lead.id, rating: () => v),
                              )
                            : _LeadRow(lead: lead, onTap: () => setState(() => _expandedId = _expandedId == lead.id ? null : lead.id)),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeadRow extends StatelessWidget {
  const _LeadRow({required this.lead, required this.onTap});
  final Lead lead;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final f = lead.sharedFields;
    return MsCard(
      radius: 16,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      onTap: onTap,
      child: Row(
        children: [
          MsAvatar(size: 38, name: lead.consentGranted ? lead.displayName : '?', color: lead.consentGranted ? MsBrand.blue : c.surf2, foreground: lead.consentGranted ? Colors.white : c.tx),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lead.consentGranted ? lead.displayName : l10n.leadTicketRef(lead.ticketRef), style: MsText.bold14.copyWith(color: c.tx)),
                Text(
                  lead.consentGranted && f != null && f.roleLine.isNotEmpty
                      ? f.roleLine
                      : switch (lead.decision) {
                          LeadDecision.declined => l10n.leadDeclinedShort,
                          LeadDecision.approved => l10n.leadNoConsentShort,
                          LeadDecision.pending when lead.attendeeId == null => l10n.leadNoAccountShort,
                          LeadDecision.pending => l10n.leadPendingShort,
                        },
                  style: MsText.small.copyWith(color: c.dim),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (lead.rating != null) MsChip(label: leadRatingLabel(l10n, lead.rating!), selected: true),
          const SizedBox(width: 6),
          MsIcon('next', color: c.dim),
        ],
      ),
    );
  }
}
