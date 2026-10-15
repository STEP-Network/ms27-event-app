import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Phase 3 builds the directory; for now a titled root so the tab exists.
class MeetScreen extends StatelessWidget {
  const MeetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            PageHeader(
              title: l10n.meetTitle,
              actions: [MsButton.small(label: l10n.scanAPerson, icon: const MsIcon('scan'))],
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MsIcon('meet', size: 40, color: c.dim),
                    const SizedBox(height: 12),
                    Text(l10n.comingSoon, style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
