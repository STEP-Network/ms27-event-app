import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/l10n/locale_setting.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../content/data/cached_content_repository.dart';
import '../../content/presentation/app_text.dart';
import 'floor_painter.dart';

/// vMap: floor segmented control, zoomable plan (image or drawn placeholder) with
/// the `loc` query highlighted in pink, and the content's footer note.
class VenueMapScreen extends ConsumerStatefulWidget {
  const VenueMapScreen({super.key, this.loc});

  final String? loc;

  @override
  ConsumerState<VenueMapScreen> createState() => _VenueMapScreenState();
}

class _VenueMapScreenState extends ConsumerState<VenueMapScreen> {
  String? _floorId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final lang = ref.watch(uiLanguageCodeProvider);
    final map = ref.watch(venueMapProvider).value ?? const VenueMap();
    final floor = map.floors.where((f) => f.id == _floorId).firstOrNull ?? map.floorFor(widget.loc);
    final bottom = context.scrollBottomInset;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            BackHeader(title: l10n.venueTitle),
            if (map.floors.length > 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: MsSegmented<String>(
                  stretch: true,
                  segments: [for (final f in map.floors) MsSegment(f.id, f.name.pick(lang))],
                  value: floor?.id ?? '',
                  onChanged: (id) => setState(() => _floorId = id),
                ),
              ),
            Expanded(
              child: floor == null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(ref.watch(appTextProvider('map.noFloors', l10n.mapNoFloors)), textAlign: TextAlign.center, style: MsText.body.copyWith(color: c.mut)),
                      ),
                    )
                  : InteractiveViewer(
                      maxScale: 4,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                          child: Semantics(
                            image: true,
                            label: l10n.mapFloorLabel(floor.name.pick(lang)),
                            child: AspectRatio(
                              aspectRatio: floor.aspectRatio,
                              child: _Floor(floor: floor, lang: lang, highlight: widget.loc),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
            if (!map.note.isBlank)
              Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, bottom),
                child: Text(map.note.pick(lang), textAlign: TextAlign.center, style: MsText.style(size: 11.5, weight: 400, height: 1.5, color: c.dim)),
              ),
          ],
        ),
      ),
    );
  }
}

class _Floor extends StatelessWidget {
  const _Floor({required this.floor, required this.lang, this.highlight});

  final MapFloor floor;
  final String lang;
  final String? highlight;

  @override
  Widget build(BuildContext context) {
    final image = floor.imageUrl;
    if (image == null) return CustomPaint(painter: FloorPainter(floor: floor, lang: lang, highlight: highlight));
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image(image: msImageProvider(image), fit: BoxFit.fill, errorBuilder: (_, _, _) => CustomPaint(painter: FloorPainter(floor: floor, lang: lang, highlight: highlight))),
          CustomPaint(painter: FloorPainter(floor: floor, lang: lang, highlight: highlight, overlayOnly: true)),
        ],
      ),
    );
  }
}
