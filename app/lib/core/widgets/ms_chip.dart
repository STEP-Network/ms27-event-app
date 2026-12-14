import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import '../../app/theme/ms_theme.dart';

/// `.chip`: selectable pill, 34 px min height, 17 px radius. [onHero] renders the
/// translucent on-gradient variant; [onSheet] the always-light sheet variant.
class MsChip extends StatelessWidget {
  const MsChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.onHero = false,
    this.onSheet = false,
    this.enabled = true,
    this.leading,
    this.textColor,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final bool onHero;
  final bool onSheet;
  final bool enabled;
  final Widget? leading;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    Color bg;
    Color fg;
    Color border;
    if (onSheet) {
      bg = selected ? MsBrand.ink : MsBrand.sheetChip;
      fg = selected ? Colors.white : MsBrand.sheetText;
      border = Colors.transparent;
    } else if (onHero) {
      bg = selected ? Colors.white : const Color(0x24FFFFFF);
      fg = selected ? MsBrand.ink : Colors.white;
      border = selected ? Colors.white : const Color(0x4DFFFFFF);
    } else {
      bg = selected ? c.onBg : c.surf;
      fg = selected ? c.onTx : c.mut;
      border = selected ? c.onBg : c.line;
    }
    if (!enabled) fg = const Color(0xFFB0ACC2);
    final child = Container(
      constraints: const BoxConstraints(minHeight: 34),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MsRadius.chip),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            IconTheme(data: IconThemeData(color: fg, size: 16), child: leading!),
            const SizedBox(width: 6),
          ],
          // Flexible, so a label that is wider than the row it sits in wraps
          // to a second line instead of overflowing (2026-12-14). It only
          // happens to long labels — the report reasons, and any chip at 200 %
          // text — and the chip's only height constraint is a minimum, so
          // growing is free.
          Flexible(
            child: Text(
              label,
              style: MsText.chip.copyWith(
                color: textColor ?? fg,
                decoration: enabled ? null : TextDecoration.lineThrough,
              ),
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return child;
    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(MsRadius.chip),
          onTap: enabled ? onTap : null,
          child: child,
        ),
      ),
    );
  }
}

/// `.wrap`: wrapping chip group.
class MsChipWrap extends StatelessWidget {
  const MsChipWrap({super.key, required this.children, this.alignment = WrapAlignment.start});

  final List<Widget> children;
  final WrapAlignment alignment;

  @override
  Widget build(BuildContext context) =>
      Wrap(spacing: 8, runSpacing: 8, alignment: alignment, children: children);
}

/// `.chips`: horizontally scrolling chip row that bleeds to the screen edges.
class MsChipRow extends StatelessWidget {
  const MsChipRow({super.key, required this.children, this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 2)});

  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: padding,
    child: Row(
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          children[i],
        ],
      ],
    ),
  );
}
