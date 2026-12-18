import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/presentation/app_text.dart';
import '../application/auth_flow_controller.dart';
import 'code_input.dart';

/// Step 0: scan first (decision D6), email as the fallback.
class LandingStep extends ConsumerWidget {
  const LandingStep({super.key, required this.state, required this.onScan, required this.onEmail, required this.onStaff});

  final AuthFlowState state;
  final VoidCallback onScan;
  final VoidCallback onEmail;
  final VoidCallback onStaff;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          ref.watch(appTextProvider('onboarding.findTicket', l10n.onboardFindYourTicket)),
          style: MsText.style(size: 20, weight: 700, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          ref.watch(appTextProvider('onboarding.scanHint', l10n.onboardScanHint)),
          style: MsText.body.copyWith(color: const Color(0xD9FFFFFF)),
        ),
        const SizedBox(height: 16),
        MsButton(label: l10n.onboardScanPrimary, icon: const MsIcon('scan'), onHero: true, onPressed: state.busy ? null : onScan),
        const SizedBox(height: 12),
        MsButton.ghost(label: l10n.onboardFindByEmail, onHero: true, onPressed: state.busy ? null : onEmail),
        ErrorLine(error: state.error),
        const SizedBox(height: 4),
        TextButton(
          onPressed: state.busy ? null : onStaff,
          child: Text(
            ref.watch(appTextProvider('onboarding.staffLink', l10n.onboardStaffLink)),
            style: MsText.style(size: 14, weight: 700, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

/// Step 1: the email the ticket was bought with.
class EmailStep extends ConsumerWidget {
  const EmailStep({super.key, required this.state, required this.controller, required this.onSubmit, required this.onBack});

  final AuthFlowState state;
  final TextEditingController controller;
  final VoidCallback onSubmit;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          state.staff ? l10n.onboardStaffTitle : ref.watch(appTextProvider('onboarding.findTicket', l10n.onboardFindYourTicket)),
          style: MsText.style(size: 20, weight: 700, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          state.staff
              ? l10n.onboardStaffIntro
              : state.rebindEmail != null
                  ? l10n.onboardErrorRebind(state.rebindEmail!.isEmpty ? '…' : state.rebindEmail!)
                  : l10n.onboardEmailIntro,
          style: MsText.body.copyWith(color: const Color(0xD9FFFFFF)),
        ),
        const SizedBox(height: 12),
        HeroField(
          label: l10n.onboardEmailLabel,
          hint: l10n.onboardEmailPlaceholder,
          controller: controller,
          keyboardType: TextInputType.emailAddress,
          autofill: const [AutofillHints.email],
          onSubmitted: onSubmit,
        ),
        ErrorLine(error: state.error),
        const SizedBox(height: 16),
        MsButton(label: state.busy ? l10n.onboardSending : l10n.onboardSendCode, onHero: true, onPressed: state.busy ? null : onSubmit),
        const SizedBox(height: 12),
        // Both modes get a way back (2026-12-18). Staff mode used to hide the
        // scan button and put NOTHING in its place, so tapping the staff link
        // was a one-way door: the only way back to the ordinary login was
        // killing the app. The handler was always staff-aware
        // (onboard_screen wires onBack to flow.back, which resets staff and
        // returns to the landing step) — only the button was missing.
        state.staff
            ? MsButton.ghost(label: l10n.back, onHero: true, onPressed: state.busy ? null : onBack)
            : MsButton.ghost(label: l10n.onboardScanPrimary, icon: const MsIcon('scan'), onHero: true, onPressed: state.busy ? null : onBack),
      ],
    );
  }
}

/// Step 2: six boxes, resend with cooldown, change email.
class CodeStep extends ConsumerWidget {
  const CodeStep({
    super.key,
    required this.state,
    required this.controller,
    required this.now,
    required this.onSubmit,
    required this.onResend,
    required this.onChangeEmail,
  });

  final AuthFlowState state;
  final TextEditingController controller;
  final DateTime now;
  final VoidCallback onSubmit;
  final VoidCallback onResend;
  final VoidCallback onChangeEmail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final left = state.resendSecondsLeft(now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          ref.watch(appTextProvider('onboarding.codeTitle', l10n.onboardCodeTitle)),
          style: MsText.style(size: 20, weight: 700, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(l10n.onboardCodeIntro(state.email), style: MsText.body.copyWith(color: const Color(0xD9FFFFFF))),
        const SizedBox(height: 16),
        CodeInput(
          controller: controller,
          label: l10n.onboardCodeLabel,
          enabled: !state.busy,
          error: state.error == AuthFlowError.invalidCode,
          onCompleted: (_) => onSubmit(),
        ),
        ErrorLine(error: state.error),
        if (state.codeResent && state.error == AuthFlowError.none)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(l10n.onboardCodeResent, style: MsText.small.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
          ),
        const SizedBox(height: 16),
        MsButton(label: state.busy ? l10n.onboardVerifying : l10n.onboardVerify, onHero: true, onPressed: state.busy ? null : onSubmit),
        const SizedBox(height: 12),
        MsButton.ghost(
          label: left > 0 ? l10n.onboardResendIn(left) : l10n.onboardResend,
          onHero: true,
          onPressed: left > 0 || state.busy ? null : onResend,
        ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: state.busy ? null : onChangeEmail,
          child: Text(l10n.onboardUseDifferentEmail, style: MsText.style(size: 14, weight: 700, color: Colors.white)),
        ),
      ],
    );
  }
}

/// The flow's error, localised; hidden when there is none.
class ErrorLine extends StatelessWidget {
  const ErrorLine({super.key, required this.error});

  final AuthFlowError error;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = switch (error) {
      AuthFlowError.none => null,
      AuthFlowError.invalidEmail => l10n.onboardEmailError,
      AuthFlowError.invalidCode => l10n.onboardErrorInvalidCode,
      AuthFlowError.rateLimited => l10n.onboardErrorRateLimited,
      AuthFlowError.ticketNotFound => l10n.onboardErrorTicketNotFound,
      AuthFlowError.network => l10n.onboardErrorNetwork,
      AuthFlowError.generic => l10n.onboardErrorGeneric,
    };
    if (text == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Semantics(
        liveRegion: true,
        child: Text(text, style: MsText.small.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
      ),
    );
  }
}

/// `.field`: translucent label + input on the gradient.
class HeroField extends StatelessWidget {
  const HeroField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.autofill,
    this.onSubmitted,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final List<String>? autofill;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
    decoration: BoxDecoration(
      color: const Color(0x1FFFFFFF),
      border: Border.all(color: const Color(0x38FFFFFF)),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: MsText.style(size: 11.5, weight: 400, color: const Color(0xBFFFFFFF))),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          autofillHints: autofill,
          autocorrect: false,
          textInputAction: TextInputAction.go,
          onSubmitted: (_) => onSubmitted?.call(),
          style: MsText.style(size: 16, weight: 500, color: Colors.white),
          cursorColor: MsBrand.cyan,
          decoration: InputDecoration(
            isCollapsed: true,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 4),
            hintText: hint,
            hintStyle: MsText.style(size: 16, weight: 500, color: const Color(0x80FFFFFF)),
          ),
        ),
      ],
    ),
  );
}
