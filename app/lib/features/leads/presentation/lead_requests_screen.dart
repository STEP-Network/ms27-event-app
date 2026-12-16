import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';

import '../data/lead_request_repository.dart';
import 'lead_request_sheet.dart';

/// More → Requests: the stands waiting for an answer (2026-12-16).
///
/// A screen rather than only a push, because a notification is not a place
/// you can go back to. She may have notifications off, the hall may have no
/// signal when the push is sent, or she may simply dismiss the banner while
/// walking — and a request she cannot find again is a request that never
/// gets answered, which means the stand she actually wanted to hear from
/// never hears back.
///
/// [openLeadId] is the one named by `ms27://more/requests?lead=<id>`, so a
/// tapped notification lands on this list AND opens that request. Landing on
/// the list rather than the sheet alone is deliberate: if the request has
/// already been answered on another device the sheet would be a dead end,
/// and here she simply sees what is left.
class LeadRequestsScreen extends ConsumerStatefulWidget {
  const LeadRequestsScreen({super.key, this.openLeadId});

  final String? openLeadId;

  @override
  ConsumerState<LeadRequestsScreen> createState() => _LeadRequestsScreenState();
}

class _LeadRequestsScreenState extends ConsumerState<LeadRequestsScreen> {
  bool _opened = false;

  @override
  void initState() {
    super.initState();
    // Pull on open: this is the path that works without notifications.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(leadRequestRepositoryProvider).refresh().ignore();
    });
  }

  void _maybeOpenDeepLinked(List<LeadRequest> rows) {
    if (_opened || widget.openLeadId == null) return;
    final match = rows.where((r) => r.id == widget.openLeadId).firstOrNull;
    if (match == null) return;
    _opened = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) showLeadRequestSheet(context, match);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final locale = ref.watch(uiLanguageCodeProvider);
    final rows = ref.watch(leadRequestsProvider).value ?? const <LeadRequest>[];
    _maybeOpenDeepLinked(rows);

    return Scaffold(
      backgroundColor: c.app,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: context.scrollBottomInset),
          children: [
            BackHeader(title: l10n.leadRequestsTitle),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.leadRequestsIntro, style: MsText.small.copyWith(color: c.dim)),
                  const SizedBox(height: 12),
                  if (rows.isEmpty)
                    MsCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.leadRequestsEmpty, style: MsText.bold15.copyWith(color: c.tx)),
                          const SizedBox(height: 4),
                          Text(l10n.leadRequestsEmptyBody, style: MsText.small.copyWith(color: c.mut)),
                        ],
                      ),
                    )
                  else
                    MsCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: Column(
                        children: [
                          for (final (i, r) in rows.indexed)
                            InkWell(
                              key: ValueKey('leadRequest-${r.id}'),
                              onTap: () => showLeadRequestSheet(context, r),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(border: Border(top: i == 0 ? BorderSide.none : BorderSide(color: c.line))),
                                child: Row(
                                  children: [
                                    MsAvatar(name: r.companyName, color: c.surf2, foreground: c.tx),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(r.companyName, style: MsText.bold15.copyWith(color: c.tx)),
                                          Text(
                                            l10n.leadRequestScannedAt(EventFormat.time(r.scannedAt, locale)),
                                            style: MsText.small.copyWith(color: c.dim),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(Icons.chevron_right, color: c.dim),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
