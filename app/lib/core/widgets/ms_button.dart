import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import '../../app/theme/ms_theme.dart';

enum MsButtonVariant { primary, ghost, blue, gold }

/// `.btn` (52 px min height, 16 px radius) with `.pri` / `.ghost` / `.blue` variants and
/// the `.sm` size. [onHero] renders the on-gradient colours (`.onhero .btn`).
class MsButton extends StatelessWidget {
  const MsButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = MsButtonVariant.primary,
    this.small = false,
    this.icon,
    this.onHero = false,
    this.expand = true,
    this.backgroundColor,
    this.foregroundColor,
  });

  const MsButton.ghost({
    super.key,
    required this.label,
    this.onPressed,
    this.small = false,
    this.icon,
    this.onHero = false,
    this.expand = true,
    this.backgroundColor,
    this.foregroundColor,
  }) : variant = MsButtonVariant.ghost;

  const MsButton.small({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = MsButtonVariant.primary,
    this.icon,
    this.onHero = false,
    this.backgroundColor,
    this.foregroundColor,
  }) : small = true,
       expand = false;

  final String label;
  final VoidCallback? onPressed;
  final MsButtonVariant variant;
  final bool small;
  final Widget? icon;
  final bool onHero;
  final bool expand;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    Color bg;
    Color fg;
    BorderSide side = BorderSide.none;
    switch (variant) {
      case MsButtonVariant.primary:
        bg = onHero ? Colors.white : c.priBg;
        fg = onHero ? MsBrand.ink : c.priTx;
      case MsButtonVariant.blue:
        bg = MsBrand.blue;
        fg = Colors.white;
      case MsButtonVariant.gold:
        bg = MsBrand.gold;
        fg = MsBrand.ink;
      case MsButtonVariant.ghost:
        bg = Colors.transparent;
        fg = onHero ? Colors.white : c.tx;
        side = BorderSide(color: onHero ? const Color(0x73FFFFFF) : c.line2);
    }
    bg = backgroundColor ?? bg;
    fg = foregroundColor ?? fg;
    final height = small ? 38.0 : 52.0;
    final style = ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(bg),
      foregroundColor: WidgetStatePropertyAll(fg),
      overlayColor: WidgetStatePropertyAll(fg.withValues(alpha: .08)),
      minimumSize: WidgetStatePropertyAll(Size(small ? 0 : (expand ? double.infinity : 0), height)),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: small ? 14 : 18)),
      textStyle: WidgetStatePropertyAll(small ? MsText.style(size: 13.5, weight: 700) : MsText.button),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(small ? MsRadius.small : MsRadius.button),
          side: side,
        ),
      ),
      elevation: const WidgetStatePropertyAll(0),
      tapTargetSize: MaterialTapTargetSize.padded,
    );
    final content = Row(
      mainAxisSize: expand && !small ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          IconTheme(data: IconThemeData(color: fg, size: small ? 16 : 20), child: icon!),
          const SizedBox(width: 8),
        ],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );
    return Opacity(
      opacity: onPressed == null ? .45 : 1,
      child: FilledButton(onPressed: onPressed, style: style, child: content),
    );
  }
}

/// `.icbtn`: 42 px square surface button for header actions.
class MsIconButton extends StatelessWidget {
  const MsIconButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.onHero = false,
    this.badge,
  });

  final Widget icon;
  final String label;
  final VoidCallback? onPressed;
  final bool onHero;
  final int? badge;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Semantics(
      button: true,
      label: label,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            color: onHero ? const Color(0x2EFFFFFF) : c.surf,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(MsRadius.iconButton),
              side: onHero ? BorderSide.none : BorderSide(color: c.line),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(MsRadius.iconButton),
              onTap: onPressed,
              child: SizedBox(
                width: 42,
                height: 42,
                child: Center(
                  child: IconTheme(
                    data: IconThemeData(color: onHero ? Colors.white : c.tx),
                    child: icon,
                  ),
                ),
              ),
            ),
          ),
          if (badge != null && badge! > 0)
            Positioned(top: -5, right: -5, child: MsBadge(count: badge!)),
        ],
      ),
    );
  }
}

/// `.badge`: pink pill with a count.
class MsBadge extends StatelessWidget {
  const MsBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => UnconstrainedBox(
    child: Container(
      constraints: const BoxConstraints(minWidth: 16),
      height: 16,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(color: MsBrand.pink, borderRadius: BorderRadius.circular(8)),
      alignment: Alignment.center,
      child: Text(
        '$count',
        style: MsText.style(size: 10, weight: 800, color: MsBrand.ink, height: 1),
      ),
    ),
  );
}
