import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:screen_brightness/screen_brightness.dart';

import '../../../app/current_location.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import '../../profile/data/cached_profile_repository.dart';
import 'pass_card.dart';

/// vTicket: gradient background, white pass card with the check-in QR (cached
/// `/me.ticket.qrPayload`, so it works offline), "Works offline" chip, brightness
/// boost while on screen, Practical info / Venue map buttons and the Wallet
/// button behind the `wallet` feature flag.
class TicketScreen extends ConsumerStatefulWidget {
  const TicketScreen({super.key});

  @override
  ConsumerState<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends ConsumerState<TicketScreen> {
  bool _boosted = false;
  bool _visible = false;
  AppLifecycleListener? _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () => unawaited(_boost(false)),
      onShow: () => unawaited(_boost(_visible)),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _onLocation(ref.read(currentLocationProvider)));
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    unawaited(_boost(false));
    super.dispose();
  }

  void _onLocation(String location) {
    _visible = Uri.parse(location).path == Routes.ticket;
    unawaited(_boost(_visible));
  }

  /// Full brightness while the pass is up; restored the moment it leaves.
  Future<void> _boost(bool on) async {
    if (on == _boosted) return;
    _boosted = on;
    try {
      if (on) {
        await ScreenBrightness.instance.setApplicationScreenBrightness(1);
      } else {
        await ScreenBrightness.instance.resetApplicationScreenBrightness();
      }
    } catch (e) {
      debugPrint('brightness boost unavailable: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ref.listen(currentLocationProvider, (_, next) => _onLocation(next));
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final session = ref.watch(authSessionProvider).value;
    final wallet = ref.watch(featureFlagProvider('wallet'));
    final ticketNo = session?.ticketNumber ?? '';
    final qrPayload = session?.qrPayload ?? '';
    final bottom = context.scrollBottomInset;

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
                    // Flexible + ellipsis: at 200% text on a 320px phone the pill
                    // pushed past the edge (responsive sweep, 2026-12-18). The
                    // logo keeps its size; the pill gives way.
                    Flexible(
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 34),
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        decoration: BoxDecoration(color: const Color(0x33FFFFFF), borderRadius: BorderRadius.circular(17)),
                        alignment: Alignment.center,
                        child: Text(l10n.ticketWorksOffline, style: MsText.chip.copyWith(color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                PassCard(profile: profile, ticketNo: ticketNo, qrPayload: qrPayload),
                const SizedBox(height: 16),
                Text(
                  ref.watch(appTextProvider('ticket.showAtEntrance', l10n.ticketShowAtEntrance)),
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
                    if (wallet) ...[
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
