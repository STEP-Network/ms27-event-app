import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';

/// Placeholder floor plan from the content document: the prototype's coloured
/// rectangles with labels. Geometry is in fractions, so it scales with the view;
/// strokes and type scale with the 350 px design width.
class FloorPainter extends CustomPainter {
  const FloorPainter({required this.floor, required this.lang, this.highlight, this.overlayOnly = false});

  final MapFloor floor;
  final String lang;
  final String? highlight;

  /// On a real floor image only the highlight is drawn.
  final bool overlayOnly;

  static const _bg = Color(0xFF1C1840);
  static const _subColor = Color(0xFFB5B0D8);

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 350;
    if (!overlayOnly) {
      final frame = RRect.fromRectAndRadius(Rect.fromLTWH(2 * k, 2 * k, size.width - 4 * k, size.height - 4 * k), Radius.circular(18 * k));
      canvas.drawRRect(frame, Paint()..color = _bg);
      canvas.drawRRect(
        frame,
        Paint()
          ..color = const Color(0x1FFFFFFF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = k,
      );
    }
    for (final l in floor.locations) {
      final rect = l.rectIn(size);
      final rr = RRect.fromRectAndRadius(rect, Radius.circular((l.kind == 'stage' ? 12 : 10) * k));
      final style = _styleOf(l.kind);
      if (!overlayOnly) {
        if (style.fill != null) canvas.drawRRect(rr, Paint()..color = style.fill!);
        final stroke = Paint()
          ..color = style.stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = k;
        if (style.dashed) {
          _drawDashed(canvas, Path()..addRRect(rr), stroke, 4 * k);
        } else {
          canvas.drawRRect(rr, stroke);
        }
        _label(canvas, l, rect, k, style);
      }
      if (highlight != null && l.matches(highlight!)) {
        canvas.drawRRect(
          rr,
          Paint()
            ..color = MsBrand.pink
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3 * k,
        );
      }
    }
  }

  void _label(Canvas canvas, MapLocation l, Rect rect, double k, _KindStyle style) {
    final maxW = rect.width - 8 * k;
    final name = _painter(l.name.pick(lang), MsText.style(size: style.nameSize * k, weight: style.nameWeight, color: style.nameColor), maxW);
    final sub = l.sub.isBlank ? null : _painter(l.sub.pick(lang), MsText.style(size: 11 * k, weight: 500, color: _subColor), maxW);
    final total = name.height + (sub == null ? 0 : sub.height + 4 * k);
    var y = rect.center.dy - total / 2;
    name.paint(canvas, Offset(rect.center.dx - name.width / 2, y));
    if (sub != null) {
      y += name.height + 4 * k;
      sub.paint(canvas, Offset(rect.center.dx - sub.width / 2, y));
    }
  }

  static TextPainter _painter(String text, TextStyle style, double maxWidth) => TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textAlign: TextAlign.center,
    maxLines: 2,
    ellipsis: '…',
  )..layout(maxWidth: maxWidth < 0 ? 0 : maxWidth);

  static void _drawDashed(Canvas canvas, Path path, Paint paint, double dash) {
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
        d += dash * 2;
      }
    }
  }

  static _KindStyle _styleOf(String kind) => switch (kind) {
    'stage' => const _KindStyle(fill: Color(0x591E5AC8), stroke: MsBrand.blue, nameSize: 15),
    'track' => const _KindStyle(fill: Color(0x38009FE3), stroke: MsBrand.cyan, nameSize: 12),
    'entry' => const _KindStyle(fill: Color(0x33A7E0D0), stroke: MsBrand.green, nameSize: 12),
    'lounge' => const _KindStyle(stroke: Color(0x40FFFFFF), dashed: true, nameSize: 12),
    'service' => const _KindStyle(stroke: Color(0x40FFFFFF), dashed: true, nameSize: 13, nameWeight: 600, nameColor: _subColor),
    _ => const _KindStyle(fill: Color(0x33F8C9DF), stroke: MsBrand.pink, nameSize: 13),
  };

  @override
  bool shouldRepaint(FloorPainter old) => old.floor != floor || old.highlight != highlight || old.lang != lang || old.overlayOnly != overlayOnly;
}

class _KindStyle {
  const _KindStyle({this.fill, required this.stroke, this.dashed = false, required this.nameSize, this.nameWeight = 700, this.nameColor = const Color(0xFFFFFFFF)});
  final Color? fill;
  final Color stroke;
  final bool dashed;
  final double nameSize;
  final int nameWeight;
  final Color nameColor;
}

/// Convenience for tests: paints a floor into an image.
Future<ui.Image> paintFloorToImage(MapFloor floor, {String lang = 'en', String? highlight, Size size = const Size(350, 440)}) {
  final rec = ui.PictureRecorder();
  FloorPainter(floor: floor, lang: lang, highlight: highlight).paint(Canvas(rec), size);
  return rec.endRecording().toImage(size.width.toInt(), size.height.toInt());
}
