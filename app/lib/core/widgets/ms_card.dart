import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_theme.dart';

/// `.card`: surface, 20 px radius, hairline border, subtle shadow on light.
class MsCard extends StatelessWidget {
  const MsCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = MsRadius.card,
    this.color,
    this.borderColor,
    this.dashed = false,
    this.gradient,
    this.onTap,
    this.clip = Clip.none,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? color;
  final Color? borderColor;
  final bool dashed;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final Clip clip;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final border = gradient != null
        ? null
        : Border.all(color: borderColor ?? c.line, style: dashed ? BorderStyle.none : BorderStyle.solid);
    final box = DecoratedBox(
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? c.surf) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: border,
        boxShadow: c.hasShadow && gradient == null && color == null
            ? const [BoxShadow(color: Color(0x0F1A1A2E), offset: Offset(0, 1), blurRadius: 2)]
            : null,
      ),
      child: Padding(padding: padding, child: child),
    );
    final clipped = clip == Clip.none
        ? box
        : ClipRRect(borderRadius: BorderRadius.circular(radius), clipBehavior: clip, child: box);
    if (onTap == null) return clipped;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: onTap,
          child: clipped,
        ),
      ),
    );
  }
}
