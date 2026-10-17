import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../core/clock/clock_providers.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';

/// vSession after the end: Slides / Recording buttons once the organiser has
/// released the material (`slides` / `recordings` flags). Links come from the
/// published programme only and open in the browser.
class MaterialsRow extends ConsumerWidget {
  const MaterialsRow({super.key, required this.session});
  final Session session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final s = session;
    final now = ref.watch(nowProvider).value ?? DateTime.now();
    final afterEvent = ref.watch(isAfterEventProvider);
    final slides = ref.watch(featureFlagProvider('slides')) && s.slidesUrl != null && s.materialsReleased(now);
    final recording = ref.watch(featureFlagProvider('recordings')) && s.recordingUrl != null;
    if (!slides && !recording) return const SizedBox.shrink();
    final recordingReady = recording && s.materialsReleased(now) && afterEvent;
    final toast = ref.read(toastControllerProvider.notifier);

    Future<void> open(String url) async {
      final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      if (!ok) toast.show(l10n.materialsOpenFailed);
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          if (slides)
            Expanded(child: MsButton.ghost(label: l10n.materialsSlides, small: true, icon: const MsIcon('doc'), onPressed: () => open(s.slidesUrl!))),
          if (slides && recording) const SizedBox(width: 10),
          if (recording)
            Expanded(
              child: MsButton.ghost(
                label: recordingReady ? l10n.materialsWatchRecording : l10n.materialsRecordingLater,
                small: true,
                icon: const MsIcon('play'),
                onPressed: recordingReady ? () => open(s.recordingUrl!) : null,
              ),
            ),
        ],
      ),
    );
  }
}
