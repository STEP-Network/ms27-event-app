import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';

/// The white summit pass: name, role line, dashed divider, QR, ticket number,
/// date and doors. The QR is the server-minted check-in payload; while it is
/// not cached yet the card says so instead of showing a fake code.
class PassCard extends ConsumerWidget {
  const PassCard({super.key, required this.profile, required this.ticketNo, required this.qrPayload});

  final Profile profile;
  final String ticketNo;
  final String qrPayload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    // Date and doors are editable (`content/event_config`): watch, don't read.
    final event = ref.watch(eventConfigProvider);
    const muted = Color(0xFF6E6A85);
    return Semantics(
      label: '${l10n.ticketSummitPass}, ${profile.name}, $ticketNo',
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.ticketSummitPass, style: MsText.style(size: 13, weight: 600, color: muted)),
                  const SizedBox(height: 2),
                  Text(profile.name, style: MsText.style(size: 25, weight: 800, color: MsBrand.ink, height: 1.15)),
                  Text(profile.roleLine, style: MsText.style(size: 14.5, weight: 400, color: const Color(0xFF444452))),
                ],
              ),
            ),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: _DashedDivider()),
            Padding(
              padding: const EdgeInsets.fromLTRB(48, 24, 48, 14),
              child: AspectRatio(
                aspectRatio: 1,
                child: qrPayload.isEmpty
                    ? Center(child: Text(l10n.ticketNumberPending, textAlign: TextAlign.center, style: MsText.body.copyWith(color: muted)))
                    : QrImageView(
                        data: qrPayload,
                        padding: EdgeInsets.zero,
                        eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: MsBrand.ink),
                        dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: MsBrand.ink),
                        semanticsLabel: l10n.ticketSummitPass,
                      ),
              ),
            ),
            Text(ticketNo, textAlign: TextAlign.center, style: MsText.style(size: 14, weight: 700, letterSpacing: .84, color: MsBrand.ink)),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 18),
              child: Row(
                children: [
                  Expanded(child: _Fact(label: l10n.ticketDate, value: EventFormat.dateShort(Localizations.localeOf(context).toString()))),
                  Expanded(child: _Fact(label: l10n.ticketDoors, value: event.doorsOpenAt)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: MsText.style(size: 13, weight: 400, color: const Color(0xFF6E6A85))),
      Text(value, style: MsText.style(size: 13, weight: 700, color: MsBrand.ink)),
    ],
  );
}

class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, constraints) {
      const dash = 6.0;
      const gap = 6.0;
      final n = (constraints.maxWidth / (dash + gap)).floor();
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [for (var i = 0; i < n; i++) Container(width: dash, height: 2, color: const Color(0xFFDDDAEA))],
      );
    },
  );
}
