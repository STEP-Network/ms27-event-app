import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n/app_localizations.dart';
import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import '../../app/theme/ms_theme.dart';
import '../../core/widgets/widgets.dart';

/// Dev-only: every design-system widget rendered in the light and dark themes side
/// by side. Reachable from More → Prototype controls (`/dev/gallery`).
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            BackHeader(title: l10n.galleryTitle),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: Theme(data: msLightTheme(), child: const _Column())),
                  Expanded(child: Theme(data: msDarkTheme(), child: const _Column())),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Column extends ConsumerStatefulWidget {
  const _Column();

  @override
  ConsumerState<_Column> createState() => _ColumnState();
}

class _ColumnState extends ConsumerState<_Column> {
  bool _toggle = true;
  bool _chip = false;
  int _seg = 0;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    Widget label(String t) => Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Text(t, style: MsText.small.copyWith(color: c.dim)),
    );
    return Container(
      color: c.app,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text(c.isDark ? 'Dark' : 'Light', style: MsText.h2.copyWith(color: c.tx)),
          label('MsText'),
          Text('Display 28', style: MsText.display.copyWith(color: c.tx)),
          Text('Title 15.5', style: MsText.title.copyWith(color: c.tx)),
          Text('Body 14.5 with lining 0123456789', style: MsText.body.copyWith(color: c.mut)),
          Text('Small 12.5', style: MsText.small.copyWith(color: c.dim)),
          label('MsCard'),
          MsCard(child: Text('Card content', style: MsText.body.copyWith(color: c.tx))),
          label('MsButton'),
          MsButton(label: 'Primary', onPressed: () {}),
          const SizedBox(height: 8),
          MsButton.ghost(label: 'Ghost', onPressed: () {}),
          const SizedBox(height: 8),
          MsButton.small(label: 'Small', icon: const MsIcon('map'), onPressed: () {}),
          const SizedBox(height: 8),
          const MsButton(label: 'Disabled'),
          label('MsChip'),
          MsChipWrap(
            children: [
              MsChip(label: 'Chip', selected: _chip, onTap: () => setState(() => _chip = !_chip)),
              const MsChip(label: 'Static'),
              const MsChip(label: 'Disabled', enabled: false, onSheet: true),
            ],
          ),
          label('MsSegmented'),
          MsSegmented(
            segments: const [MsSegment(0, 'All'), MsSegment(1, 'Main'), MsSegment(2, 'Masterclass')],
            value: _seg,
            onChanged: (v) => setState(() => _seg = v),
          ),
          label('MsToggle'),
          MsToggle(value: _toggle, onChanged: (v) => setState(() => _toggle = v), label: 'Toggle'),
          label('MsTag'),
          const Wrap(
            spacing: 10,
            runSpacing: 6,
            children: [
              MsTag(label: 'Main Stage', kind: MsTagKind.main),
              MsTag(label: 'Breakout', kind: MsTagKind.breakout),
              MsTag(label: 'Masterclass', kind: MsTagKind.masterclass),
              MsTag(label: 'Meeting', kind: MsTagKind.meeting),
              MsTag(label: 'Break', kind: MsTagKind.info),
            ],
          ),
          label('MsLiveBadge / MsStars / MsBadge'),
          const Row(
            children: [
              MsLiveBadge(label: 'Live'),
              SizedBox(width: 10),
              MsStars(value: 4),
              SizedBox(width: 10),
              MsBadge(count: 3),
            ],
          ),
          label('MsSearchField'),
          MsSearchField(controller: _search, hint: 'Search', semanticLabel: 'Search', clearLabel: 'Clear'),
          label('MsIcon'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final n in const ['prog', 'day', 'ticket', 'meet', 'more', 'plus', 'check', 'search', 'map', 'back', 'next', 'alert', 'star', 'scan', 'x', 'info', 'trophy', 'stamp', 'gear', 'chat', 'play', 'doc', 'heart', 'up', 'send', 'sstar', 'inbox'])
                MsIcon(n, color: c.tx),
            ],
          ),
          label('MsAvatar'),
          const Row(
            children: [
              MsAvatar(name: 'Mette Holm', color: MsBrand.blue),
              SizedBox(width: 8),
              MsAvatar(name: 'Ulrik Kristensen', gradient: MsBrand.summitGradient),
              SizedBox(width: 8),
              MsAvatar(child: MsIcon('map')),
            ],
          ),
          label('GradientHero + VecBlob'),
          GradientHero(
            radius: 20,
            child: Text('Next in your day', style: MsText.style(size: 16, weight: 800, color: Colors.white)),
          ),
          label('MsIconButton'),
          MsIconButton(icon: const MsIcon('inbox'), label: 'Inbox', badge: 2, onPressed: () {}),
          label('Sheet / Toast / Banner'),
          MsButton.small(
            label: 'Sheet',
            onPressed: () => showMsSheet<void>(
              context,
              builder: (ctx) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const MsSheetHeader(title: 'Sheet title', subtitle: 'Always light', closeLabel: 'Close'),
                  const SizedBox(height: 12),
                  MsButton(label: 'Done', variant: MsButtonVariant.blue, onPressed: () => Navigator.of(ctx).pop()),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          MsButton.small(
            label: 'Toast',
            onPressed: () => ref.read(toastControllerProvider.notifier).show('Added to My day', onUndo: () {}),
          ),
          const SizedBox(height: 8),
          MsButton.small(
            label: 'Banner',
            onPressed: () => ref.read(bannerControllerProvider.notifier).show('Starts in 10 min', 'Attention is the new currency, Main Stage.'),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
