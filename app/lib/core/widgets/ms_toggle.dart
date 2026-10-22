import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';

/// `.toggle`: 52×32 switch, cyan when on. Animates unless motion is reduced.
/// [enabled] false dims it and ignores taps (a switch another setting governs).
class MsToggle extends StatelessWidget {
  const MsToggle({super.key, required this.value, required this.onChanged, required this.label, this.enabled = true});

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final reduce = MediaQuery.disableAnimationsOf(context);
    final duration = reduce ? Duration.zero : const Duration(milliseconds: 200);
    return Semantics(
      toggled: value,
      label: label,
      enabled: enabled,
      child: Opacity(
        opacity: enabled ? 1 : .4,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? () => onChanged(!value) : null,
          child: SizedBox(
            width: 52,
            height: 44,
            child: Center(
              child: AnimatedContainer(
                duration: duration,
                width: 52,
                height: 32,
                decoration: BoxDecoration(color: value ? MsBrand.cyan : c.line2, borderRadius: BorderRadius.circular(16)),
                child: AnimatedAlign(
                  duration: duration,
                  alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// `.row` with a title, subtitle and a trailing [MsToggle], used in settings cards.
class MsToggleRow extends StatelessWidget {
  const MsToggleRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  /// False dims the whole row and ignores taps.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: t.titleSmall?.copyWith(color: enabled ? null : c.dim)),
                Text(subtitle, style: t.bodySmall?.copyWith(color: c.dim)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          MsToggle(value: value, onChanged: onChanged, label: title, enabled: enabled),
        ],
      ),
    );
  }
}
