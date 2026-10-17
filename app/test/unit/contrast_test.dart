import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/theme/ms_colors.dart';

/// WCAG 2.x relative luminance (sRGB) and contrast ratio.
double relativeLuminance(Color c) {
  double lin(double v) => v <= 0.03928 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4).toDouble();
  return 0.2126 * lin(c.r) + 0.7152 * lin(c.g) + 0.0722 * lin(c.b);
}

double contrastRatio(Color a, Color b) {
  final la = relativeLuminance(a);
  final lb = relativeLuminance(b);
  return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
}

/// Every (foreground token, background token) pair the UI paints text with.
/// Body text needs 4.5:1 (AA); large / bold ≥ 18 pt and non-text indicators 3:1.
class ContrastPair {
  const ContrastPair(this.name, this.fg, this.bg, {this.min = 4.5});
  final String name;
  final Color fg;
  final Color bg;
  final double min;
}

List<ContrastPair> pairsFor(MsColors c) {
  final text = {'tx': c.tx, 'mut': c.mut, 'dim': c.dim, 'accent': c.accent, 'warn': c.warn, 'gold': c.gold, 'ok': c.ok};
  final surfaces = {'app': c.app, 'surf': c.surf, 'surf2': c.surf2};
  return [
    for (final t in text.entries)
      for (final s in surfaces.entries) ContrastPair('${t.key} on ${s.key}', t.value, s.value),
    ContrastPair('priTx on priBg', c.priTx, c.priBg),
    ContrastPair('onTx on onBg', c.onTx, c.onBg),
    ContrastPair('toastTx on toastBg', c.toastTx, c.toastBg),
    ContrastPair('toastAcc on toastBg', c.toastAcc, c.toastBg),
    ContrastPair('tx on tabBg', c.tx, Color.alphaBlend(c.tabBg, c.app)),
    ContrastPair('accent on tabBg', c.accent, Color.alphaBlend(c.tabBg, c.app)),
    ContrastPair('dim on tabBg', c.dim, Color.alphaBlend(c.tabBg, c.app)),
    // Non-text indicators (tag dots, lines): 3:1 against the surfaces.
    for (final s in surfaces.entries) ContrastPair('mcTag dot on ${s.key}', c.mcTag, s.value, min: 3),
    for (final s in surfaces.entries) ContrastPair('line2 on ${s.key}', Color.alphaBlend(c.line2, s.value), s.value, min: 1.3),
  ];
}

void main() {
  test('luminance and ratio match the WCAG reference values', () {
    expect(relativeLuminance(const Color(0xFFFFFFFF)), closeTo(1, 1e-9));
    expect(relativeLuminance(const Color(0xFF000000)), 0);
    expect(contrastRatio(const Color(0xFFFFFFFF), const Color(0xFF000000)), closeTo(21, 1e-9));
    expect(contrastRatio(const Color(0xFF767676), const Color(0xFFFFFFFF)), closeTo(4.54, 0.01));
  });

  for (final (name, c) in [('light', MsColors.light), ('dark', MsColors.dark)]) {
    test('$name theme: every text/background token pair meets WCAG AA', () {
      final failures = <String>[];
      for (final p in pairsFor(c)) {
        final r = contrastRatio(p.fg, p.bg);
        if (r < p.min) failures.add('${p.name}: ${r.toStringAsFixed(2)} < ${p.min}');
      }
      expect(failures, isEmpty, reason: failures.join('\n'));
    });
  }

  test('brand surfaces: white on the gradient, live badge, ink on sheets', () {
    expect(contrastRatio(Colors.white, MsBrand.blue), greaterThanOrEqualTo(4.5));
    expect(contrastRatio(Colors.white, MsBrand.gradientMid), greaterThanOrEqualTo(4.5));
    // The purple end only carries large / bold hero type and chips.
    expect(contrastRatio(Colors.white, MsBrand.purple), greaterThanOrEqualTo(3));
    expect(contrastRatio(Colors.white, MsBrand.liveRed), greaterThanOrEqualTo(4.5));
    expect(contrastRatio(MsBrand.sheetText, Colors.white), greaterThanOrEqualTo(4.5));
    expect(contrastRatio(MsBrand.sheetMuted, Colors.white), greaterThanOrEqualTo(4.5));
    expect(contrastRatio(MsBrand.sheetMuted, MsBrand.sheetChip), greaterThanOrEqualTo(4.5));
    expect(contrastRatio(Colors.white, MsBrand.ink), greaterThanOrEqualTo(4.5));
  });
}
