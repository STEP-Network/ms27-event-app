import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screens that arrive in phases 3–4. Each has the right title and a back header so
/// navigation and the strip rule can be exercised now.
enum PlaceholderKind { inbox, map, partners, info, profile, kit, leads, met, person, chat }

class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.kind, this.id});

  final PlaceholderKind kind;
  final String? id;

  String _title(AppLocalizations l10n) => switch (kind) {
    PlaceholderKind.inbox => l10n.inbox,
    PlaceholderKind.map => l10n.venueMap,
    PlaceholderKind.partners => l10n.partners,
    PlaceholderKind.info => l10n.practicalInfo,
    PlaceholderKind.profile => l10n.editProfile,
    PlaceholderKind.kit => l10n.shareOnLinkedIn,
    PlaceholderKind.leads => 'Leads',
    PlaceholderKind.met => l10n.peopleIMet,
    PlaceholderKind.person => id ?? '',
    PlaceholderKind.chat => id ?? '',
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            BackHeader(title: _title(l10n)),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MsIcon(_icon, size: 40, color: c.dim),
                      const SizedBox(height: 12),
                      Text(l10n.comingSoon, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(
                        l10n.comingSoonBody,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: c.mut),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String get _icon => switch (kind) {
    PlaceholderKind.inbox => 'inbox',
    PlaceholderKind.map => 'map',
    PlaceholderKind.partners => 'heart',
    PlaceholderKind.info => 'info',
    PlaceholderKind.profile => 'meet',
    PlaceholderKind.kit => 'doc',
    PlaceholderKind.leads => 'scan',
    PlaceholderKind.met => 'meet',
    PlaceholderKind.person => 'meet',
    PlaceholderKind.chat => 'chat',
  };
}
