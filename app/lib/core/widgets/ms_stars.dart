import 'package:flutter/material.dart';

import '../../app/l10n/app_localizations.dart';
import '../../app/theme/ms_colors.dart';
import 'ms_icon.dart';

/// `.stars`: five gold stars, unfilled ones at 25 % opacity.
class MsStars extends StatelessWidget {
  const MsStars({super.key, required this.value, this.size = 15, this.color});

  final int value;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final gold = color ?? MsBrand.gold;
    return Semantics(
      label: AppLocalizations.of(context).starsOutOfFive(value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 1; i <= 5; i++)
            Padding(
              padding: EdgeInsets.only(right: i < 5 ? 2 : 0),
              child: Opacity(
                opacity: i > value ? .25 : 1,
                child: MsStarGlyph(size: size, color: gold),
              ),
            ),
        ],
      ),
    );
  }
}
