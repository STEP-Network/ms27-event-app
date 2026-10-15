import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';

/// Colour family of a `.tag` dot: `t-main` blue, `t-br` cyan, `t-mc` masterclass,
/// `t-mt` meeting green, `t-info` dim.
enum MsTagKind { main, breakout, masterclass, meeting, info }

extension MsTagKindColor on MsTagKind {
  Color color(MsColors c) => switch (this) {
    MsTagKind.main => MsBrand.blue,
    MsTagKind.breakout => MsBrand.cyan,
    MsTagKind.masterclass => c.mcTag,
    MsTagKind.meeting => MsBrand.green,
    MsTagKind.info => c.dim,
  };
}

/// `.tag`: 8 px rounded dot + 11.5/700 label.
class MsTag extends StatelessWidget {
  const MsTag({super.key, required this.label, required this.kind, this.color});

  final String label;
  final MsTagKind kind;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: kind.color(c),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: MsText.tag.copyWith(color: color ?? c.mut),
          ),
        ),
      ],
    );
  }
}
