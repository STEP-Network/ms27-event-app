import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/env.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/mock/mock_server.dart';
import '../../../core/models/models.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/widgets/widgets.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../application/auth_flow_controller.dart';
import 'onboard_steps.dart';
import 'scan_sheet.dart';

/// vOnboard (decision D6): gradient, logo, vec blobs; "Scan ticket confirmation"
/// first, then email → 6-digit code. The router replaces this screen as soon as
/// the session lands, so everything needed after success is read up front.
class OnboardScreen extends ConsumerStatefulWidget {
  const OnboardScreen({super.key});

  @override
  ConsumerState<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends ConsumerState<OnboardScreen> {
  final _email = TextEditingController();
  final _code = TextEditingController();
  Timer? _cooldown;

  @override
  void initState() {
    super.initState();
    // Re-render once a second while the resend cooldown runs.
    _cooldown = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && ref.read(authFlowControllerProvider).step == AuthStep.code) setState(() {});
    });
  }

  @override
  void dispose() {
    _cooldown?.cancel();
    _email.dispose();
    _code.dispose();
    super.dispose();
  }

  AuthFlowController get _flow => ref.read(authFlowControllerProvider.notifier);

  Future<void> _finish(AuthSession? session) async {
    if (session == null) return;
    final l10n = AppLocalizations.of(context);
    final sync = ref.read(syncEngineProvider);
    final profiles = ref.read(profileRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final profile = await profiles.current();
    toast.show(l10n.ticketFoundWelcome(profile.firstName.isEmpty ? session.email : profile.firstName));
    unawaited(sync.syncAfterBind());
  }

  Future<void> _scan() async {
    final qr = await showScanTicketPage(context);
    if (qr == null) return;
    await _finish(await _flow.scanned(qr));
    if (mounted) _email.text = ref.read(authFlowControllerProvider).email;
  }

  Future<void> _submitCode() async {
    final session = await _flow.submitCode(_code.text);
    if (session == null && mounted && ref.read(authFlowControllerProvider).error == AuthFlowError.invalidCode) _code.clear();
    await _finish(session);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(authFlowControllerProvider);
    final now = ref.read(authFlowClockProvider)();
    final Widget step = switch (state.step) {
      AuthStep.landing => LandingStep(
        state: state,
        onScan: _scan,
        onEmail: () {
          _flow.showEmail();
          _email.text = state.email;
        },
        onStaff: () {
          _flow.showEmail(staff: true);
          _email.text = state.email;
        },
      ),
      AuthStep.email => EmailStep(
        state: state,
        controller: _email,
        onSubmit: () => _flow.submitEmail(_email.text),
        onBack: state.staff ? _flow.back : _scan,
      ),
      AuthStep.code => CodeStep(
        state: state,
        controller: _code,
        now: now,
        onSubmit: _submitCode,
        onResend: _flow.resend,
        onChangeEmail: () {
          _code.clear();
          _flow.back();
        },
      ),
    };

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const GradientHero(
            padding: EdgeInsets.zero,
            blobs: [
              VecPlacement(size: 620, right: -260, top: -120, opacity: .7),
              VecPlacement(size: 520, left: -260, bottom: -200, opacity: .35),
            ],
            child: SizedBox.expand(),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 8, 28, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // `flex:1; min-height:300px` in the prototype: the logo takes
                    // whatever the form leaves, never less than 300 (220 on the
                    // code step, which is taller).
                    SizedBox(
                      height: (constraints.maxHeight - 430).clamp(state.step == AuthStep.code ? 220 : 300, 600).toDouble(),
                      child: const Center(child: MsLogo(width: 250)),
                    ),
                    AnimatedSwitcher(duration: const Duration(milliseconds: 200), child: KeyedSubtree(key: ValueKey(state.step), child: step)),
                    if (Env.isMock && Env.showDevTools) ...[
                      const SizedBox(height: 12),
                      Text(
                        l10n.onboardDevNote(MockServer.validCode),
                        textAlign: TextAlign.center,
                        style: MsText.style(size: 12, weight: 400, height: 1.5, color: const Color(0xCCFFFFFF)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
