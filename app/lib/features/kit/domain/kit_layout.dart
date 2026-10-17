import 'package:flutter/painting.dart';

import '../../../app/theme/ms_text.dart';

/// Raleway at a canvas size/weight (the kit is drawn at 1200 × 627 device pixels,
/// so sizes are absolute, not scaled by the phone's text settings).
TextStyle kitStyle(double size, int weight, {Color color = const Color(0xFFFFFFFF), double? height}) =>
    MsText.style(size: size, weight: weight, color: color, height: height);

TextPainter kitPainter(String text, TextStyle style, {int? maxLines, double maxWidth = double.infinity, TextAlign align = TextAlign.left}) =>
    TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textAlign: align,
      maxLines: maxLines,
      ellipsis: maxLines == null ? null : '…',
    )..layout(maxWidth: maxWidth);

class HeadlineFit {
  const HeadlineFit({required this.size, required this.painter, required this.lines});
  final double size;
  final TextPainter painter;
  final int lines;
}

/// Prototype `fitHeadline`: tries 104 → 44 px in steps of 4 until the text fits in
/// [maxLines] lines of [maxWidth] (no word wider than the column, no ellipsis) and
/// within [maxHeight] at 1.02 leading; otherwise 44 px, truncated.
HeadlineFit fitHeadline(
  String text, {
  required double maxWidth,
  required double maxHeight,
  double from = 104,
  double to = 44,
  double step = 4,
  int maxLines = 3,
  double leading = 1.02,
  TextStyle Function(double size)? styleOf,
}) {
  TextStyle style(double size) => (styleOf ?? (s) => kitStyle(s, 800))(size).copyWith(height: leading);
  final words = text.split(' ').where((w) => w.isNotEmpty);
  for (var size = from; size >= to; size -= step) {
    final longestWord = words.fold<double>(0, (m, w) => kitPainter(w, style(size)).width > m ? kitPainter(w, style(size)).width : m);
    if (longestWord > maxWidth) continue;
    final p = kitPainter(text, style(size), maxLines: maxLines, maxWidth: maxWidth);
    final lines = p.computeLineMetrics().length;
    if (p.didExceedMaxLines || lines * size * leading > maxHeight) continue;
    return HeadlineFit(size: size, painter: p, lines: lines);
  }
  final p = kitPainter(text, style(to), maxLines: maxLines, maxWidth: maxWidth);
  return HeadlineFit(size: to, painter: p, lines: p.computeLineMetrics().length);
}

/// Shrinks [text] from [from] by [step] while it is wider than [maxWidth], never
/// below [min] (prototype name ≤ 380 px / role ≤ 400 px loops).
TextPainter shrinkToWidth(String text, {required double maxWidth, required double from, required double min, required double step, required TextStyle Function(double size) styleOf}) {
  var size = from;
  var p = kitPainter(text, styleOf(size), align: TextAlign.center);
  while (p.width > maxWidth && size - step >= min) {
    size -= step;
    p = kitPainter(text, styleOf(size), align: TextAlign.center);
  }
  return p;
}
