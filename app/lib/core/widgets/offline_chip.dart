import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n/app_localizations.dart';
import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import '../sync/sync_status.dart';
import 'ms_icon.dart';

/// "Offline, showing cached programme" when the last sync could not reach the API.
class OfflineChip extends ConsumerWidget {
  const OfflineChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(syncStatusProvider);
    if (!status.offline) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Semantics(
        liveRegion: true,
        child: Row(
          children: [
            Container(
              constraints: const BoxConstraints(minHeight: 30),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: c.surf2,
                borderRadius: BorderRadius.circular(15),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MsIcon('alert', size: 14, color: c.dim),
                  const SizedBox(width: 6),
                  Text(
                    l10n.offlineCachedProgramme,
                    style: MsText.chip.copyWith(color: c.mut),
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
