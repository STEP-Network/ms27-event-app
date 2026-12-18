import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/presentation/app_text.dart';
import '../../content/presentation/privacy_policy.dart';
import '../../profile/data/cached_profile_repository.dart';

/// Step 2 of 3: what the app does with her data — a notice, not a consent
/// screen (rewritten 2026-12-16, widened 2026-12-17).
///
/// It asked two questions until today, and it should not have. The legal
/// position turned out to be that every ticket buyer must accept the terms
/// to buy at all, and those terms cover name, company and job title. So
/// there was nothing here for her to decide: the attendee list is not her
/// choice to make, and sharing her email with a stand is a decision that
/// belongs to the moment a stand asks for it, not to a screen she sees once
/// before she has met anybody.
///
/// What survives is the duty to inform (art. 13), which applies whatever the
/// legal basis is, and which the old screen only did in passing. So: plain
/// sentences about what is shared and what is not, the privacy policy a tap
/// away, and one button.
///
/// Five sentences since 2026-12-17, not two. Reading the event's own ticket
/// text against the app found three things the notice never mentioned: that
/// she may ask to be taken off the attendee list (art. 21, and the text
/// promises it in writing), that her photo, trade and interests are on her
/// card because she put them there rather than because the ticket did, and
/// that messages from partners are marketing and therefore a separate yes.
/// The cameras on the day are the fifth: the text devotes a section to them
/// and the app had never said a word.
///
/// The step stays in the gate rather than being deleted. A notice nobody can
/// skip past is the only kind that has been read, `AppGate.consentAnswered`
/// already records that she got here, and the record of having been told is
/// the thing art. 13 leaves behind. The two decisions she DOES make now live
/// where they mean something: a stand's request arrives as its own prompt,
/// and accepting a meeting is what hands over an address.
class ConsentScreen extends ConsumerStatefulWidget {
  const ConsentScreen({super.key});

  @override
  ConsumerState<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends ConsumerState<ConsentScreen> {
  bool _saving = false;

  Future<void> _acknowledge() async {
    if (_saving) return;
    setState(() => _saving = true);
    // Still through `answerConsent`, and still with the device's own clock:
    // the patch may sit in the outbox for hours, and what is recorded is when
    // she was told, not when the server happened to hear about it.
    await ref.read(profileRepositoryProvider).answerConsent(at: DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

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
                  ref.watch(appTextProvider('consent.intro', l10n.consentIntro)),
                  style: MsText.body.copyWith(color: const Color(0xD9FFFFFF)),
                ),
                const SizedBox(height: 20),
                // Plain statements rather than switches. Grown from two to
                // five on 2026-12-17, after the event's own ticket text was
                // read against what the app actually does: the list and its
                // basis, what she herself adds to her card, the address that
                // only moves on her yes, partner messages as a separate
                // choice, and the cameras on the day.
                _NoticeCard(
                  lines: [
                    ref.watch(appTextProvider('consent.directory', l10n.consentDirectoryBody)),
                    ref.watch(appTextProvider('consent.profile', l10n.consentProfileBody)),
                    ref.watch(appTextProvider('consent.leads', l10n.consentLeadsBody)),
                    ref.watch(appTextProvider('consent.messages', l10n.consentMessagesBody)),
                    ref.watch(appTextProvider('consent.recording', l10n.consentRecordingBody)),
                  ],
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
                MsButton(
                  key: const ValueKey('consentAcknowledge'),
                  label: l10n.consentAcknowledge,
                  onHero: true,
                  onPressed: _saving ? null : _acknowledge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard({required this.lines});

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return MsCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: DefaultTextStyle(
        style: MsText.body.copyWith(color: c.tx),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (i, line) in lines.indexed) ...[
              if (i > 0) Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Divider(height: 1, color: c.line)),
              Text(line),
            ],
          ],
        ),
      ),
    );
  }
}
