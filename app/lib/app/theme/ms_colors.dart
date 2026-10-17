import 'package:flutter/material.dart';

/// Brand constants shared by both themes (prototype `:root` block).
abstract final class MsBrand {
  static const blue = Color(0xFF1E5AC8);
  static const purple = Color(0xFFA069B4);
  static const cyan = Color(0xFF009FE3);
  static const pink = Color(0xFFF8C9DF);
  static const green = Color(0xFFA7E0D0);
  static const gold = Color(0xFFF2C46B);
  static const ink = Color(0xFF1A1A2E);
  static const liveRed = Color(0xFFC2185B);
  static const linkedIn = Color(0xFF0A66C2);
  static const gradientMid = Color(0xFF5B4DB8);

  /// `linear-gradient(150deg, #1E5AC8 0%, #5B4DB8 55%, #A069B4 100%)`.
  static const summitGradient = LinearGradient(
    colors: [blue, gradientMid, purple],
    stops: [0, .55, 1],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    transform: GradientRotation(150 * 3.141592653589793 / 180),
  );

  /// Sheet palette is always light (prototype `.sheet`).
  static const sheetText = ink;
  static const sheetMuted = Color(0xFF6E6A85);
  static const sheetChip = Color(0xFFF1F0F6);
  static const sheetLine = Color(0xFFD9D5E6);
  static const sheetGrab = Color(0xFFD4D0E2);
}

/// Theme-dependent tokens, matching the prototype's light and dark CSS variables.
@immutable
class MsColors extends ThemeExtension<MsColors> {
  const MsColors({
    required this.app,
    required this.surf,
    required this.surf2,
    required this.line,
    required this.line2,
    required this.tx,
    required this.mut,
    required this.dim,
    required this.priBg,
    required this.priTx,
    required this.onBg,
    required this.onTx,
    required this.tabBg,
    required this.toastBg,
    required this.toastTx,
    required this.toastAcc,
    required this.accent,
    required this.warn,
    required this.gold,
    required this.ok,
    required this.mcTag,
    required this.bodyBg,
    required this.hasShadow,
  });

  final Color app;
  final Color surf;
  final Color surf2;
  final Color line;
  final Color line2;
  final Color tx;
  final Color mut;
  final Color dim;
  final Color priBg;
  final Color priTx;
  final Color onBg;
  final Color onTx;
  final Color tabBg;
  final Color toastBg;
  final Color toastTx;
  final Color toastAcc;
  final Color accent;
  final Color warn;
  final Color gold;
  final Color ok;
  final Color mcTag;
  final Color bodyBg;
  final bool hasShadow;

  static const light = MsColors(
    app: Color(0xFFF2F6FD),
    surf: Color(0xFFFFFFFF),
    surf2: Color(0xFFE7EEFB),
    line: Color(0x171A1A2E),
    line2: Color(0x331A1A2E),
    tx: Color(0xFF1A1A2E),
    mut: Color(0xFF444452),
    // Prototype #6E6A85 reads 4.43:1 on surf2; nudged so small text passes AA.
    dim: Color(0xFF65617C),
    priBg: Color(0xFF1E5AC8),
    priTx: Color(0xFFFFFFFF),
    onBg: Color(0xFF1E5AC8),
    onTx: Color(0xFFFFFFFF),
    tabBg: Color(0xF5FFFFFF),
    toastBg: Color(0xFF1A1A2E),
    toastTx: Color(0xFFFFFFFF),
    toastAcc: Color(0xFF8FB8FF),
    accent: Color(0xFF1E5AC8),
    warn: Color(0xFFB4235E),
    gold: Color(0xFF8A5D00),
    ok: Color(0xFF17664F),
    // Tag dot (non-text, 3:1): prototype #D97AA5 was 2.7:1 on white.
    mcTag: Color(0xFFC2538A),
    bodyBg: Color(0xFFE3EBFA),
    hasShadow: true,
  );

  static const dark = MsColors(
    app: Color(0xFF0D1530),
    surf: Color(0xFF16214A),
    surf2: Color(0xFF1F2D5F),
    line: Color(0x17FFFFFF),
    line2: Color(0x3DFFFFFF),
    tx: Color(0xFFFFFFFF),
    mut: Color(0xFFB9C3E6),
    dim: Color(0xFF8E99C4),
    priBg: Color(0xFFFFFFFF),
    priTx: Color(0xFF1A1A2E),
    onBg: Color(0xFFFFFFFF),
    onTx: Color(0xFF1A1A2E),
    tabBg: Color(0xF20D1530),
    toastBg: Color(0xFFFFFFFF),
    toastTx: Color(0xFF1A1A2E),
    toastAcc: Color(0xFF1E5AC8),
    // Summit cyan lifted a step so accent text passes AA on surf2 (#1F2D5F).
    accent: Color(0xFF1FADEC),
    warn: Color(0xFFF8C9DF),
    gold: Color(0xFFF2C46B),
    ok: Color(0xFFA7E0D0),
    mcTag: Color(0xFFF8C9DF),
    bodyBg: Color(0xFF070C1E),
    hasShadow: false,
  );

  bool get isDark => this == dark || tx == dark.tx;

  @override
  MsColors copyWith({Color? app, Color? surf, Color? tx}) => MsColors(
    app: app ?? this.app,
    surf: surf ?? this.surf,
    surf2: surf2,
    line: line,
    line2: line2,
    tx: tx ?? this.tx,
    mut: mut,
    dim: dim,
    priBg: priBg,
    priTx: priTx,
    onBg: onBg,
    onTx: onTx,
    tabBg: tabBg,
    toastBg: toastBg,
    toastTx: toastTx,
    toastAcc: toastAcc,
    accent: accent,
    warn: warn,
    gold: gold,
    ok: ok,
    mcTag: mcTag,
    bodyBg: bodyBg,
    hasShadow: hasShadow,
  );

  @override
  MsColors lerp(ThemeExtension<MsColors>? other, double t) {
    if (other is! MsColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return MsColors(
      app: l(app, other.app),
      surf: l(surf, other.surf),
      surf2: l(surf2, other.surf2),
      line: l(line, other.line),
      line2: l(line2, other.line2),
      tx: l(tx, other.tx),
      mut: l(mut, other.mut),
      dim: l(dim, other.dim),
      priBg: l(priBg, other.priBg),
      priTx: l(priTx, other.priTx),
      onBg: l(onBg, other.onBg),
      onTx: l(onTx, other.onTx),
      tabBg: l(tabBg, other.tabBg),
      toastBg: l(toastBg, other.toastBg),
      toastTx: l(toastTx, other.toastTx),
      toastAcc: l(toastAcc, other.toastAcc),
      accent: l(accent, other.accent),
      warn: l(warn, other.warn),
      gold: l(gold, other.gold),
      ok: l(ok, other.ok),
      mcTag: l(mcTag, other.mcTag),
      bodyBg: l(bodyBg, other.bodyBg),
      hasShadow: t < .5 ? hasShadow : other.hasShadow,
    );
  }
}

extension MsColorsContext on BuildContext {
  MsColors get ms => Theme.of(this).extension<MsColors>() ?? MsColors.light;
}
