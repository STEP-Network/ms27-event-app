import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/l10n/app_localizations.dart';
import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import 'ms_button.dart';
import 'ms_icon.dart';

/// `backHdr(title)`: sticky header with a back button, centred title and a spacer.
class BackHeader extends StatelessWidget implements PreferredSizeWidget {
  const BackHeader({super.key, this.title, this.onHero = false, this.trailing});

  final String? title;
  final bool onHero;
  final Widget? trailing;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final l10n = AppLocalizations.of(context);
    return Container(
      color: onHero ? Colors.transparent : c.app,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      child: Row(
        children: [
          MsIconButton(
            icon: const MsIcon('back'),
            label: l10n.back,
            onHero: onHero,
            onPressed: () =>
                context.canPop() ? context.pop() : context.go('/program'),
          ),
          Expanded(
            child: Text(
              title ?? '',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MsText.style(
                size: 17,
                weight: 700,
                color: onHero ? Colors.white : c.tx,
              ),
            ),
          ),
          trailing ?? const SizedBox(width: 42),
        ],
      ),
    );
  }
}

/// Page title row (`.hdr` with `h1.t`), used by tab roots.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, this.actions = const []});

  final String title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final heading = Text(
      title,
      style: Theme.of(context).textTheme.displaySmall,
    );
    // Above ~130 % text scale the actions no longer fit beside the title
    // without breaking it letter by letter: stack them under it instead.
    final stacked =
        actions.isNotEmpty && MediaQuery.textScalerOf(context).scale(10) > 13;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                heading,
                const SizedBox(height: 10),
                Wrap(spacing: 8, runSpacing: 8, children: actions),
              ],
            )
          : Row(
              children: [
                Expanded(child: heading),
                for (var i = 0; i < actions.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  actions[i],
                ],
              ],
            ),
    );
  }
}
