import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../content/presentation/app_text.dart';
import '../../content/presentation/privacy_policy.dart';
import '../../profile/data/cached_profile_repository.dart';

/// Step 2 of 3: the two things an attendee decides for herself (2026-12-14).
///
/// Its own screen, between finding the ticket and "Make it yours", because a
/// consent has to be an act of its own — on the setup screen the same tap
/// would have saved an interest and granted a permission at once.
///
/// The rules it has to satisfy are the GDPR's, not ours. Both switches start
/// OFF and nothing is pre-ticked (art. 4(11), and *Planet49* on what a tick
/// has to be); the two buttons are the same size, so refusing is no harder
/// than agreeing; the app is complete either way, which is what makes the
/// consent freely given; and whichever way it goes the answer is recorded
/// with the moment and the wording, because art. 7(1) asks the organisers to
/// be able to demonstrate it afterwards. Withdrawing it is Settings →
/// Privacy, and no harder than this screen.
///
/// The second switch appears only when the ticket has no answer. CEC removed
/// the question from the registration form on 30 November, so for everybody
/// who signed up since, this is where it gets asked; for everybody before,
/// the purchase settled it and asking twice would be its own kind of wrong.
class ConsentScreen extends ConsumerStatefulWidget {
  const ConsentScreen({super.key});

  @override
  ConsumerState<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends ConsumerState<ConsentScreen> {
  bool _directory = false;
  bool _leads = false;
  bool _saving = false;

  Future<void> _answer({required bool directory, required bool leads, required bool askLeads}) async {
    if (_saving) return;
    setState(() => _saving = true);
    final repo = ref.read(profileRepositoryProvider);
    // The device's own clock: the patch may sit in the outbox for hours, and
    // the record should say when she decided, not when the server heard.
    await repo.answerConsent(directoryVisible: directory, leadSharing: askLeads ? leads : null, at: DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    // No source from an older server, or no ticket at all, counts as askable:
    // the one thing that must never happen is sharing on an answer nobody gave.
    final askLeads = !(ref.watch(authSessionProvider).value?.leadConsentFromTicket ?? false);
    final anyOn = _directory || (askLeads && _leads);
    final allLabel = askLeads ? l10n.consentAllowAll : l10n.consentAllowOne;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const GradientHero(
            padding: EdgeInsets.zero,
            blobs: [VecPlacement(size: 560, right: -240, top: -180, opacity: .6)],
            child: SizedBox.expand(),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
              children: [
                Text(l10n.consentStep, style: MsText.small.copyWith(color: const Color(0xD9FFFFFF), fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(l10n.consentTitle, style: MsText.display.copyWith(color: Colors.white)),
                const SizedBox(height: 8),
                Text(
                  // One question or two, depending on whether the ticket
                  // already answered: "Two things are yours to decide" over a
                  // single switch is the kind of small lie that makes the rest
                  // of the screen less believable.
                  askLeads
                      ? ref.watch(appTextProvider('consent.intro', l10n.consentIntro))
                      : ref.watch(appTextProvider('consent.introOne', l10n.consentIntroOne)),
                  style: MsText.body.copyWith(color: const Color(0xD9FFFFFF)),
                ),
                const SizedBox(height: 20),
                MsCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: DefaultTextStyle(
                    style: MsText.body.copyWith(color: c.tx),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        MsToggleRow(
                          key: const ValueKey('consentDirectory'),
                          title: l10n.consentDirectoryTitle,
                          subtitle: ref.watch(appTextProvider('consent.directory', l10n.consentDirectoryBody)),
                          value: _directory,
                          onChanged: _saving ? (_) {} : (v) => setState(() => _directory = v),
                        ),
                        if (askLeads)
                          Container(
                            decoration: BoxDecoration(border: Border(top: BorderSide(color: c.line))),
                            child: MsToggleRow(
                              key: const ValueKey('consentLeads'),
                              title: l10n.consentLeadsTitle,
                              subtitle: ref.watch(appTextProvider('consent.leads', l10n.consentLeadsBody)),
                              value: _leads,
                              onChanged: _saving ? (_) {} : (v) => setState(() => _leads = v),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ref.watch(appTextProvider('consent.footnote', l10n.consentFootnote)),
                  style: MsText.small.copyWith(color: const Color(0xB3FFFFFF)),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: MsButton.ghost(
                    label: ref.watch(appTextProvider('legal.policyLink', l10n.legalPolicyLink)),
                    onHero: true,
                    small: true,
                    expand: false,
                    onPressed: () => unawaited(openPrivacyPolicy(ref)),
                  ),
                ),
                const SizedBox(height: 14),
                // Equal size, equal prominence: the refusal is not a quieter
                // link under the accept, which is the usual way a consent
                // screen stops being freely given.
                Row(
                  children: [
                    Expanded(
                      child: MsButton(
                        label: allLabel,
                        onHero: true,
                        onPressed: _saving ? null : () => _answer(directory: true, leads: true, askLeads: askLeads),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: MsButton.ghost(
                        label: anyOn ? l10n.consentContinue : l10n.consentContinueWithout,
                        onHero: true,
                        onPressed: _saving ? null : () => _answer(directory: _directory, leads: _leads, askLeads: askLeads),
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
