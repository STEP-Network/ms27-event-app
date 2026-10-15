import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Stroke icon from `assets/icons/i-<name>.svg`, painted in [color] (defaults to the
/// ambient icon colour). The SVGs use `currentColor`, so the SvgTheme carries it.
class MsIcon extends StatelessWidget {
  const MsIcon(this.name, {super.key, this.size = 20, this.color, this.semanticLabel});

  final String name;
  final double size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;
    return SvgPicture.asset(
      'assets/icons/i-$name.svg',
      width: size,
      height: size,
      theme: SvgTheme(currentColor: c),
      colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}

/// Filled star glyph (`#i-sstar`) used by [MsStars].
class MsStarGlyph extends StatelessWidget {
  const MsStarGlyph({super.key, this.size = 15, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _StarPainter(color),
  );
}

class _StarPainter extends CustomPainter {
  _StarPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24;
    final path = Path()
      ..moveTo(12 * s, 2.8 * s)
      ..lineTo(14.8 * s, 8.8 * s)
      ..lineTo(21.3 * s, 9.5 * s)
      ..lineTo(16.4 * s, 13.9 * s)
      ..lineTo(17.8 * s, 20.3 * s)
      ..lineTo(12 * s, 17 * s)
      ..lineTo(6.2 * s, 20.3 * s)
      ..lineTo(7.6 * s, 13.9 * s)
      ..lineTo(2.7 * s, 9.5 * s)
      ..lineTo(9.2 * s, 8.8 * s)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_StarPainter old) => old.color != color;
}
