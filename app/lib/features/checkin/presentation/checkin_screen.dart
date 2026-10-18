import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../leads/presentation/lead_scan_page.dart';
import '../data/checkin_repository.dart';

/// Organiser door scan (`/me.features.checkin`), the backup to the web
/// scanner: stats header, scan button → full-screen camera → big result (name,
/// company, ticket type, photo; "Already checked in at …" in the warn colour),
/// haptics, manual ticket-id entry, offline queue through the outbox.
class CheckinScreen extends ConsumerStatefulWidget {
  const CheckinScreen({super.key, this.scanner = showTicketScanPage});

  /// The camera page; tests inject a stub that returns a payload.
  final TicketScanner scanner;

  @override
  ConsumerState<CheckinScreen> createState() => _CheckinScreenState();
}

class _CheckinScreenState extends ConsumerState<CheckinScreen> {
  CheckinResult? _last;
  String? _error;
  bool _busy = false;
  int _localCount = 0;

  Future<void> _scan() async {
    final l10n = AppLocalizations.of(context);
    final qr = await widget.scanner(context, title: l10n.checkinScanTitle, hint: l10n.checkinScanHint);
    if (qr == null || !mounted) return;
    await _submit(qrPayload: qr);
  }

  Future<void> _manual() async {
    final l10n = AppLocalizations.of(context);
    final ctl = TextEditingController();
    final value = await showMsSheet<String>(
      context,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MsSheetHeader(title: l10n.checkinManualTitle, subtitle: l10n.checkinManualSub, closeLabel: l10n.close),
          const SizedBox(height: 12),
          TextField(
            controller: ctl,
            autofocus: true,
            autocorrect: false,
            textCapitalization: TextCapitalization.characters,
            style: MsText.style(size: 18, weight: 700, letterSpacing: 1.5, color: MsBrand.sheetText),
            decoration: InputDecoration(
              hintText: 'MS27-6F1A2B3C',
              filled: true,
              fillColor: MsBrand.sheetChip,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            ),
            onSubmitted: (v) => Navigator.of(ctx).pop(v.trim()),
          ),
          const SizedBox(height: 14),
          MsButton(label: l10n.checkinCheckIn, variant: MsButtonVariant.blue, onPressed: () => Navigator.of(ctx).pop(ctl.text.trim())),
        ],
      ),
    );
    ctl.dispose();
    if (value == null || value.isEmpty || !mounted) return;
    await _submit(ticketNo: value);
  }

  Future<void> _submit({String? qrPayload, String? ticketNo}) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref.read(checkinRepositoryProvider).scan(qrPayload: qrPayload, ticketNo: ticketNo);
      unawaited(r.alreadyCheckedIn ? HapticFeedback.heavyImpact() : HapticFeedback.mediumImpact());
      setState(() {
        _last = r;
        if (!r.alreadyCheckedIn && !r.queued) _localCount++;
      });
      ref.invalidate(checkinStatsProvider);
    } on ApiException catch (e) {
      unawaited(HapticFeedback.vibrate());
      setState(() {
        _last = null;
        _error = switch (e.code) {
          ApiErrorCodes.ticketNotFound => l10n.checkinNotFound,
          ApiErrorCodes.forbidden => l10n.checkinForbidden,
          _ => l10n.scanFailed,
        };
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final stats = ref.watch(checkinStatsProvider).value;
    final locale = ref.watch(uiLanguageCodeProvider);
    final last = _last;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: context.scrollBottomInset),
          children: [
            BackHeader(title: l10n.checkinTitle),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _StatsHeader(stats: stats, sessionCount: _localCount),
                  const SizedBox(height: 14),
                  MsButton(label: _busy ? l10n.leadsSaving : l10n.checkinScanTicket, icon: const MsIcon('scan'), onPressed: _busy ? null : _scan),
                  const SizedBox(height: 10),
                  MsButton.ghost(label: l10n.checkinEnterManually, onPressed: _busy ? null : _manual),
                  const SizedBox(height: 18),
                  if (_error != null)
                    MsCard(
                      borderColor: const Color(0x8CF8C9DF),
                      child: Row(
                        children: [
                          MsIcon('alert', color: c.warn),
                          const SizedBox(width: 10),
                          Expanded(child: Text(_error!, style: MsText.bold15.copyWith(color: c.warn))),
                        ],
                      ),
                    ),
                  if (last != null) _ResultCard(result: last, locale: locale),
                  if (last == null && _error == null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 28, 16, 8),
                      child: Column(
                        children: [
                          MsIcon('ticket', size: 40, color: c.dim),
                          const SizedBox(height: 8),
                          Text(l10n.checkinEmptyTitle, style: MsText.style(size: 17, weight: 700, color: c.tx)),
                          const SizedBox(height: 6),
                          Text(l10n.checkinEmptyBody, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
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

class _StatsHeader extends StatelessWidget {
  const _StatsHeader({required this.stats, required this.sessionCount});
  final CheckinStats? stats;
  final int sessionCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    Widget cell(String value, String label) => Expanded(
      child: Column(
        children: [
          Text(value, style: MsText.style(size: 22, weight: 800, color: c.tx)),
          Text(label, textAlign: TextAlign.center, style: MsText.small.copyWith(color: c.dim)),
        ],
      ),
    );
    final s = stats;
    return MsCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Row(
        children: [
          cell(s == null ? '–' : '${s.checkedIn}', l10n.checkinStatCheckedIn),
          cell(s == null ? '–' : '${s.tickets}', l10n.checkinStatTickets),
          cell(s == null ? '–' : '${s.bound}', l10n.checkinStatBound),
          cell('$sessionCount', l10n.checkinStatThisDevice),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result, required this.locale});
  final CheckinResult result;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final r = result;
    if (r.queued) {
      return MsCard(
        borderColor: const Color(0x73009FE3),
        child: Column(
          children: [
            MsIcon('check', size: 36, color: c.accent),
            const SizedBox(height: 8),
            Text(l10n.checkinQueuedTitle, style: MsText.style(size: 20, weight: 800, color: c.tx)),
            const SizedBox(height: 4),
            Text(l10n.checkinQueuedBody, textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
          ],
        ),
      );
    }
    final at = r.checkedInAt == null ? '' : EventFormat.time(r.checkedInAt!, locale);
    final color = r.alreadyCheckedIn ? c.warn : c.ok;
    return Semantics(
      liveRegion: true,
      child: MsCard(
        borderColor: color.withValues(alpha: .6),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            MsAvatar(name: r.name, imageUrl: r.photoUrl, size: 96, radius: 28, gradient: MsBrand.summitGradient, fontSize: 34),
            const SizedBox(height: 14),
            Text(r.name, textAlign: TextAlign.center, style: MsText.style(size: 26, weight: 800, height: 1.1, color: c.tx)),
            if (r.company != null && r.company!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(r.company!, textAlign: TextAlign.center, style: MsText.style(size: 17, weight: 500, color: c.mut)),
            ],
            const SizedBox(height: 10),
            if (r.ticketType != null) MsChip(label: r.ticketType!, selected: true),
            const SizedBox(height: 14),
            Text(
              r.alreadyCheckedIn ? l10n.checkinAlreadyAt(at) : l10n.checkinWelcome(at),
              textAlign: TextAlign.center,
              style: MsText.style(size: 17, weight: 800, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
