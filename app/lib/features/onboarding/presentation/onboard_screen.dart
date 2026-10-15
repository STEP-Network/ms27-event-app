import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../profile/data/cached_profile_repository.dart';

/// vOnboard: gradient, logo, email + ticket number, "Find my ticket" and the scan
/// button (scanning itself arrives in phase 2 with the real binding flow).
class OnboardScreen extends ConsumerStatefulWidget {
  const OnboardScreen({super.key});

  @override
  ConsumerState<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends ConsumerState<OnboardScreen> {
  final _email = TextEditingController();
  final _ticket = TextEditingController(text: 'MS27-04817');
  bool _error = false;
  bool _busy = false;

  static final _emailRe = RegExp(r'.+@.+\..+');

  @override
  void dispose() {
    _email.dispose();
    _ticket.dispose();
    super.dispose();
  }

  Future<void> _bind() async {
    final l10n = AppLocalizations.of(context);
    final email = _email.text.trim();
    if (!_emailRe.hasMatch(email)) {
      setState(() => _error = true);
      return;
    }
    setState(() {
      _error = false;
      _busy = true;
    });
    // Resolve everything up front: the router replaces this screen as soon as
    // the session lands, so `ref` is gone by the time the toast shows.
    final auth = ref.read(authRepositoryProvider);
    final sync = ref.read(syncEngineProvider);
    final profiles = ref.read(profileRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    try {
      final session = await auth.bindByEmail(email);
      await sync.syncAfterBind();
      final profile = await profiles.current();
      toast.show(
        l10n.ticketFoundWelcome(
          profile.firstName.isEmpty ? session.email : profile.firstName,
        ),
      );
    } on ApiException catch (e) {
      toast.show(e.message.isEmpty ? e.code : e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _scanStub() {
    final l10n = AppLocalizations.of(context);
    showMsSheet<void>(
      context,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MsSheetHeader(
            title: l10n.onboardScanSoonTitle,
            subtitle: l10n.onboardScanSoonBody,
            closeLabel: l10n.close,
          ),
          const SizedBox(height: 16),
          MsButton(
            label: l10n.ok,
            variant: MsButtonVariant.blue,
            onPressed: () => Navigator.of(ctx).pop(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                    // whatever the form leaves, never less than 300.
                    SizedBox(
                      height: (constraints.maxHeight - 430)
                          .clamp(300, 600)
                          .toDouble(),
                      child: const Center(child: MsLogo(width: 250)),
                    ),
                    Text(
                      l10n.onboardFindYourTicket,
                      style: MsText.style(
                        size: 20,
                        weight: 700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _HeroField(
                      label: l10n.onboardEmailLabel,
                      hint: l10n.onboardEmailPlaceholder,
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      autofill: const [AutofillHints.email],
                    ),
                    const SizedBox(height: 12),
                    _HeroField(
                      label: l10n.onboardTicketNumberLabel,
                      hint: 'MS27-04817',
                      controller: _ticket,
                    ),
                    if (_error)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          l10n.onboardEmailError,
                          style: MsText.small.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                    MsButton(
                      label: _busy
                          ? l10n.onboardFinding
                          : l10n.onboardFindMyTicket,
                      onHero: true,
                      onPressed: _busy ? null : _bind,
                    ),
                    const SizedBox(height: 12),
                    MsButton.ghost(
                      label: l10n.onboardScanConfirmation,
                      icon: const MsIcon('scan'),
                      onHero: true,
                      onPressed: _busy ? null : _scanStub,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.onboardMockNote,
                      textAlign: TextAlign.center,
                      style: MsText.style(
                        size: 12,
                        weight: 400,
                        height: 1.5,
                        color: const Color(0xCCFFFFFF),
                      ),
                    ),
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

/// `.field`: translucent label + input on the gradient.
class _HeroField extends StatelessWidget {
  const _HeroField({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.autofill,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final List<String>? autofill;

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
        Text(
          label,
          style: MsText.style(
            size: 11.5,
            weight: 400,
            color: const Color(0xBFFFFFFF),
          ),
        ),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          autofillHints: autofill,
          autocorrect: false,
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
            hintStyle: MsText.style(
              size: 16,
              weight: 500,
              color: const Color(0x80FFFFFF),
            ),
          ),
        ),
      ],
    ),
  );
}
