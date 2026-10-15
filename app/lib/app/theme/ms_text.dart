import 'package:flutter/material.dart';

/// Named text styles from the prototype. Raleway is bundled as a variable font, so the
/// weight is applied through both [FontWeight] and the `wght` axis.
abstract final class MsText {
  static const fontFamily = 'Raleway';

  static TextStyle style({
    required double size,
    required int weight,
    double? height,
    double? letterSpacing,
    Color? color,
  }) => TextStyle(
    fontFamily: fontFamily,
    fontSize: size,
    fontWeight: FontWeight.values[(weight ~/ 100) - 1],
    fontVariations: [FontVariation('wght', weight.toDouble())],
    fontFeatures: const [FontFeature.liningFigures()],
    height: height,
    letterSpacing: letterSpacing,
    color: color,
  );

  /// `h1.t`: 28 / 800, letter-spacing -.01em, line-height 1.12.
  static final display = style(size: 28, weight: 800, letterSpacing: -.28, height: 1.12);

  /// `h2.s`: 17 / 800.
  static final h2 = style(size: 17, weight: 800, height: 1.2);

  /// `.sess h4`: 15.5 / 700, line-height 1.3.
  static final title = style(size: 15.5, weight: 700, height: 1.3);

  /// `.sub`: 14.5 / 400, line-height 1.5.
  static final body = style(size: 14.5, weight: 400, height: 1.5);

  /// `.sm`: 12.5.
  static final small = style(size: 12.5, weight: 400, height: 1.35);

  /// Tab bar labels: 10.5 / 600.
  static final tab = style(size: 10.5, weight: 600);

  /// Time headers / kickers: 13 / 700.
  static final kicker = style(size: 13, weight: 700);

  /// `.btn`: 16 / 700.
  static final button = style(size: 16, weight: 700);

  /// `.chip`: 13 / 600.
  static final chip = style(size: 13, weight: 600);

  /// `.tag`: 11.5 / 700.
  static final tag = style(size: 11.5, weight: 700);

  static final bold15 = style(size: 15, weight: 700);
  static final semi13 = style(size: 13, weight: 600);
  static final bold14 = style(size: 14.5, weight: 700);
}
