import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import 'ms_image.dart';

/// Initials from a display name ("Mette Holm" → "MH").
String initialsOf(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).take(2);
  return parts.map((p) => p.substring(0, 1).toUpperCase()).join();
}

/// `.av`: 44 px rounded square with initials on a colour, a network photo, or a child.
class MsAvatar extends StatelessWidget {
  const MsAvatar({
    super.key,
    this.name,
    this.color,
    this.imageUrl,
    this.size = 44,
    this.radius,
    this.gradient,
    this.child,
    this.fontSize,
    this.foreground,
  });

  final String? name;
  final Color? color;
  final String? imageUrl;
  final double size;
  final double? radius;
  final Gradient? gradient;
  final Widget? child;
  final double? fontSize;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final r = radius ?? size * 14 / 44;
    final fg = foreground ?? Colors.white;
    Widget content;
    final initials = Text(
      initialsOf(name ?? ''),
      style: MsText.style(size: fontSize ?? size * 15 / 44, weight: 700, color: fg, height: 1),
    );
    if (imageUrl != null) {
      content = Image(
        image: msImageProvider(imageUrl!),
        fit: BoxFit.cover,
        width: size,
        height: size,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => initials,
      );
    } else if (child != null) {
      content = IconTheme(data: IconThemeData(color: fg, size: size * 20 / 44), child: child!);
    } else {
      content = initials;
    }
    return Semantics(
      label: name,
      image: imageUrl != null,
      child: Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: gradient == null ? (color ?? c.surf2) : null,
          gradient: gradient,
          borderRadius: BorderRadius.circular(r),
        ),
        alignment: Alignment.center,
        child: content,
      ),
    );
  }
}
