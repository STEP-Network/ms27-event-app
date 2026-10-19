import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/widgets/widgets.dart';
import '../l10n/app_localizations.dart';
import '../theme/ms_colors.dart';
import '../theme/ms_text.dart';

class MsTab {
  const MsTab({required this.icon, required this.label});
  final String icon;
  final String label;
}

/// `.tabs`: five tabs on a blurred surface; Ticket is the raised 56 px gradient
/// button; More carries the unread badge.
class MsTabBar extends StatelessWidget {
  const MsTabBar({super.key, required this.currentIndex, required this.onTap, this.moreBadge = 0});

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int moreBadge;

  static const ticketIndex = 2;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final l10n = AppLocalizations.of(context);
    final tabs = [
      MsTab(icon: 'prog', label: l10n.tabProgram),
      MsTab(icon: 'day', label: l10n.tabMyDay),
      MsTab(icon: 'ticket', label: l10n.tabTicket),
      MsTab(icon: 'meet', label: l10n.tabMeet),
      MsTab(icon: 'more', label: l10n.tabMore),
    ];
    final bottom = MediaQuery.paddingOf(context).bottom;
    // The blurred surface is clipped to the bar; the buttons sit outside the clip so
    // the raised Ticket button can poke above it.
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: ClipRect(
            // The backdrop blur is the single most expensive raster op while a
            // list scrolls under the bar (profile run on the Android emulator:
            // p90 raster 32 ms). Android gets a near-opaque bar instead; iOS
            // keeps the prototype's frosted glass.
            child: Theme.of(context).platform == TargetPlatform.android
                ? DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color.alphaBlend(c.tabBg, c.app),
                      border: Border(top: BorderSide(color: c.line)),
                    ),
                  )
                : BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: c.tabBg,
                        border: Border(top: BorderSide(color: c.line)),
                      ),
                    ),
                  ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(6, 8, 6, 10 + bottom),
          child: Row(
            children: [
              for (var i = 0; i < tabs.length; i++)
                Expanded(
                  child: _TabButton(
                    tab: tabs[i],
                    selected: i == currentIndex,
                    raised: i == ticketIndex,
                    badge: i == 4 ? moreBadge : 0,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({required this.tab, required this.selected, required this.raised, required this.badge, required this.onTap});

  final MsTab tab;
  final bool selected;
  final bool raised;
  final int badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final color = selected ? c.accent : c.dim;
    final Widget icon = raised
        ? Transform.translate(
            // Only the button lifts; the label below stays level with the others.
            offset: const Offset(0, -kTabBarRaisedOverhang),
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: MsBrand.summitGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Color(0x591E5AC8), offset: Offset(0, 6), blurRadius: 14)],
              ),
              alignment: Alignment.center,
              child: MsIcon(tab.icon, size: 24, color: Colors.white),
            ),
          )
        : MsIcon(tab.icon, size: 24, color: color);
    final column = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(height: 4),
        // Like the platform tab bars, labels scale to ~130 % and then ellipsise
        // rather than wrapping ("Progra / m") or pushing the icon out of the bar.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: Text(tab.label, maxLines: 1, softWrap: false, overflow: TextOverflow.ellipsis, style: MsText.tab.copyWith(color: color)),
        ),
      ],
    );
    return Semantics(
      button: true,
      selected: selected,
      label: tab.label,
      child: InkResponse(
        onTap: onTap,
        highlightShape: BoxShape.rectangle,
        child: SizedBox(
          height: 48,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // The Ticket button pokes slightly above the bar (lift applied to the icon above).
              Positioned.fill(
                child: OverflowBox(
                  maxHeight: 96,
                  alignment: Alignment.bottomCenter,
                  child: column,
                ),
              ),
              if (badge > 0)
                Positioned(
                  top: -4,
                  left: 0,
                  right: 0,
                  child: Center(child: Transform.translate(offset: const Offset(14, 0), child: MsBadge(count: badge))),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
