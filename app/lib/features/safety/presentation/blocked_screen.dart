import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/logic/event_format.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';

import '../data/safety_repository.dart';

/// Settings → Privacy → Blocked people (2026-12-14).
///
/// Only the people I blocked. Anybody who blocked *me* is deliberately absent:
/// listing them would be exactly the disclosure the server's identical 404
/// exists to prevent, and would turn this screen into a way of finding out.
class BlockedScreen extends ConsumerWidget {
  const BlockedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final locale = ref.watch(uiLanguageCodeProvider);
    final blocked = ref.watch(blockedPeopleProvider).value ?? const <BlockedPerson>[];
    final repo = ref.read(safetyRepositoryProvider);
    final toast = ref.read(toastControllerProvider.notifier);

    return Scaffold(
      backgroundColor: c.app,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: context.scrollBottomInset),
          children: [
            BackHeader(title: l10n.safetyBlockedListTitle),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (blocked.isEmpty)
                    MsCard(child: Text(l10n.safetyBlockedListEmpty, style: MsText.body.copyWith(color: c.mut)))
                  else
                    MsCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: Column(
                        children: [
                          for (final (i, p) in blocked.indexed)
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(border: Border(top: i == 0 ? BorderSide.none : BorderSide(color: c.line))),
                              child: Row(
                                children: [
                                  MsAvatar(name: p.name, color: c.surf2, foreground: c.tx),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(p.name, style: MsText.bold15.copyWith(color: c.tx)),
                                        Text(
                                          [p.company, l10n.safetyBlockedSince(EventFormat.dateOf(p.blockedAt, locale))]
                                              .where((s) => s != null && s.isNotEmpty)
                                              .join(' · '),
                                          style: MsText.small.copyWith(color: c.dim),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  MsButton.small(
                                    label: l10n.safetyUnblock,
                                    variant: MsButtonVariant.ghost,
                                    onPressed: () async {
                                      await repo.unblock(p.accountId);
                                      toast.show(l10n.safetyUnblocked);
                                    },
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  // Only with somebody in the list: explaining what unblocking
                  // does to an empty screen is noise.
                  if (blocked.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(l10n.safetyBlockedListNote, style: MsText.small.copyWith(color: c.dim)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
