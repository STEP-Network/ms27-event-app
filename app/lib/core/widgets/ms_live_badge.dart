import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';

/// `.live`: red pill with a pulsing white dot. The pulse stops when the platform asks
/// for reduced motion (`MediaQuery.disableAnimations`).
class MsLiveBadge extends StatefulWidget {
  const MsLiveBadge({super.key, required this.label});

  final String label;

  @override
  State<MsLiveBadge> createState() => _MsLiveBadgeState();
}

class _MsLiveBadgeState extends State<MsLiveBadge> with SingleTickerProviderStateMixin {
  late final AnimationController _ctl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _ctl.stop();
      _ctl.value = 0;
    } else if (!_ctl.isAnimating) {
      _ctl.repeat();
    }
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: widget.label,
    liveRegion: true,
    child: Container(
      padding: const EdgeInsets.fromLTRB(7, 2, 7, 2),
      decoration: BoxDecoration(
        color: MsBrand.liveRed,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _ctl,
            builder: (_, _) {
              // CSS `pulse`: opacity dips to .3 at the halfway point.
              final v = _ctl.value;
              final opacity = 1 - .7 * (1 - (2 * v - 1).abs());
              return Opacity(
                opacity: opacity,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                ),
              );
            },
          ),
          const SizedBox(width: 5),
          Text(widget.label, style: MsText.style(size: 11, weight: 800, color: Colors.white, height: 1.3)),
        ],
      ),
    ),
  );
}
