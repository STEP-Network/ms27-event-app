import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/event_date.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../profile/data/cached_profile_repository.dart';

/// vTicket: gradient background, white pass card with the check-in QR, name and
/// company, dashed divider, ticket number, date/doors. Brightness boost and Wallet
/// arrive in phase 2.
class TicketScreen extends ConsumerWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final session = ref.watch(authSessionProvider).value;
    final ticketNo = session?.ticketNumber ?? '';
    // Phase 2 replaces this with the cached check-in token (`MS27|<id>|<hmac>`).
    final qrPayload = 'MS27|${ticketNo.replaceFirst('MS27-', '')}|mock';
    final bottom = MediaQuery.paddingOf(context).bottom + 30;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const GradientHero(
            padding: EdgeInsets.zero,
            blobs: [VecPlacement(size: 700, left: -330, bottom: -260, opacity: .6)],
            child: SizedBox.expand(),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 16, 20, bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MsLogo(),
                    Container(
                      constraints: const BoxConstraints(minHeight: 34),
                      padding: const EdgeInsets.symmetric(horizontal: 13),
                      decoration: BoxDecoration(color: const Color(0x33FFFFFF), borderRadius: BorderRadius.circular(17)),
                      alignment: Alignment.center,
                      child: Text(l10n.ticketWorksOffline, style: MsText.chip.copyWith(color: Colors.white)),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _PassCard(profile: profile, ticketNo: ticketNo, qrPayload: qrPayload),
                const SizedBox(height: 16),
                Text(
                  l10n.ticketShowAtEntrance,
                  textAlign: TextAlign.center,
                  style: MsText.style(size: 14, weight: 400, color: const Color(0xEBFFFFFF)),
                ),
                const SizedBox(height: 14),
                MsButton(label: l10n.ticketFindYourWay, icon: const MsIcon('map'), onHero: true, onPressed: () => context.push(Routes.map(branch: Routes.ticket))),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: MsButton.ghost(
                        label: l10n.practicalInfo,
                        icon: const MsIcon('info'),
                        onHero: true,
                        backgroundColor: const Color(0x2E000000),
                        onPressed: () => context.push('${Routes.ticket}/info'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: MsButton.ghost(
                        label: l10n.appleWallet,
                        onHero: true,
                        backgroundColor: const Color(0x2E000000),
                        onPressed: () => ref.read(toastControllerProvider.notifier).show(l10n.walletStub),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PassCard extends StatelessWidget {
  const _PassCard({required this.profile, required this.ticketNo, required this.qrPayload});

  final Profile profile;
  final String ticketNo;
  final String qrPayload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                child: QrImageView(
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
                  Expanded(child: _Fact(label: l10n.ticketDate, value: 'Thu ${EventDate.day} Jan ${EventDate.year}')),
                  Expanded(child: _Fact(label: l10n.ticketDoors, value: EventDate.doorsOpen)),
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
