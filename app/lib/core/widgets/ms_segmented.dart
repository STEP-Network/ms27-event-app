import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';

class MsSegment<T> {
  const MsSegment(this.value, this.label);
  final T value;
  final String label;
}

/// `.seg`: surface track with 13 px radius, selected segment painted `--on-bg`.
class MsSegmented<T> extends StatelessWidget {
  const MsSegmented({
    super.key,
    required this.segments,
    required this.value,
    required this.onChanged,
    this.stretch = false,
    this.onSheet = false,
  });

  final List<MsSegment<T>> segments;
  final T value;
  final ValueChanged<T> onChanged;
  final bool stretch;
  final bool onSheet;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: onSheet ? MsBrand.sheetChip : c.surf,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final s in segments)
            _segment(context, s, selected: s.value == value, stretch: stretch),
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, MsSegment<T> s, {required bool selected, required bool stretch}) {
    final c = context.ms;
    final onBg = onSheet ? MsBrand.ink : c.onBg;
    final onTx = onSheet ? Colors.white : c.onTx;
    final mut = onSheet ? MsBrand.sheetMuted : c.mut;
    final child = Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? onBg : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => onChanged(s.value),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                s.label,
                textAlign: TextAlign.center,
                maxLines: 1,
                style: MsText.style(size: 12.5, weight: 600, color: selected ? onTx : mut),
              ),
            ),
          ),
        ),
      ),
    );
    return Expanded(child: child);
  }
}
