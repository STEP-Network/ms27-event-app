import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/clock/event_date.dart';
import '../../../core/logic/time.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/presentation/app_text.dart';
import '../../meet/data/cached_meeting_repository.dart';
import '../../meet/presentation/meeting_actions.dart';
import '../../meet/presentation/person_row.dart';
import '../data/cached_contact_repository.dart';
import 'contact_scan_sheet.dart';

/// vMet: saved contacts with "Met at …", Export all (vCard via the share
/// sheet) and a Meet button when there is no open meeting yet.
class PeopleIMetScreen extends ConsumerWidget {
  const PeopleIMetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final contacts = ref.watch(contactsProvider).value ?? const <Contact>[];
    final meetings = ref.watch(meetingByPersonProvider);
    final actions = MeetingActions(ref, l10n);

    Future<void> export() async {
      final bytes = await ref.read(contactRepositoryProvider).exportVcf();
      if (!context.mounted) return;
      if (bytes.isEmpty) {
        ref.read(toastControllerProvider.notifier).show(l10n.vcardEmpty);
        return;
      }
      final box = context.findRenderObject() as RenderBox?;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, mimeType: 'text/vcard', name: 'media-summit-27-contacts.vcf')],
          fileNameOverrides: const ['media-summit-27-contacts.vcf'],
          subject: l10n.vcardTitle,
          sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: context.scrollBottomInset),
          children: [
            BackHeader(title: l10n.peopleIMet),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: contacts.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(16, 44, 16, 16),
                      child: Column(
                        children: [
                          MsIcon('scan', size: 40, color: c.dim),
                          const SizedBox(height: 8),
                          Text(ref.watch(appTextProvider('empty.peopleIMetTitle', l10n.noOneYet)), style: MsText.style(size: 17, weight: 700, color: c.tx)),
                          const SizedBox(height: 8),
                          Text(ref.watch(appTextProvider('empty.peopleIMetBody', l10n.noOneYetBody)), textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                          const SizedBox(height: 20),
                          MsButton(label: l10n.scanAPerson, expand: false, onPressed: () => showContactScanSheet(context)),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: MsButton.small(label: l10n.exportAllToContacts, variant: MsButtonVariant.ghost, onPressed: export),
                        ),
                        for (final x in contacts)
                          PersonRow(
                            person: x.person,
                            thirdLine: metAtText(x.metAt, l10n),
                            onTap: () => actions.openPerson(context, x.personId),
                            trailing: meetings.containsKey(x.personId)
                                ? null
                                : MsButton.small(label: l10n.meetButton, variant: MsButtonVariant.ghost, onPressed: () => actions.request(context, x.person)),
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

/// "Met at 09:28" on the event day, "Met at the summit" otherwise.
String metAtText(DateTime metAt, AppLocalizations l10n) {
  final m = EventDate.minutesOfDay(metAt);
  return m >= minutesPerDay || m < 0 ? l10n.metAtTheSummit : l10n.metAt(hhmm(m));
}
