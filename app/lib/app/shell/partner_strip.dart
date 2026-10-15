import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/models/models.dart';
import '../../core/widgets/widgets.dart';
import '../../features/content/data/cached_content_repository.dart';
import '../l10n/app_localizations.dart';
import '../theme/ms_colors.dart';
import '../theme/ms_text.dart';

part 'partner_strip.g.dart';

const partnerStripHeight = 54.0;
const _rotateEvery = Duration(seconds: 5);

/// Which partner group the strip shows. Kept alive so the position survives
/// navigation; rotation pauses while the app is in the background and is off
/// entirely when the platform asks for reduced motion.
@Riverpod(keepAlive: true)
class PartnerStripController extends _$PartnerStripController {
  Timer? _timer;
  int _count = 0;
  bool _autoRotate = true;
  bool _inBackground = false;
  AppLifecycleListener? _lifecycle;

  @override
  int build() {
    _lifecycle = AppLifecycleListener(
      onPause: () {
        _inBackground = true;
        _stop();
      },
      onResume: () {
        _inBackground = false;
        _restart();
      },
    );
    ref.onDispose(() {
      _stop();
      _lifecycle?.dispose();
    });
    return 0;
  }

  void configure({required int count, required bool autoRotate}) {
    final changed = count != _count || autoRotate != _autoRotate;
    _count = count;
    _autoRotate = autoRotate;
    if (_count > 0 && state >= _count) state = 0;
    if (changed) _restart();
  }

  void next() {
    if (_count == 0) return;
    state = (state + 1) % _count;
  }

  void _restart() {
    _stop();
    if (!_autoRotate || _inBackground || _count < 2) return;
    _timer = Timer.periodic(_rotateEvery, (_) => next());
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }
}

/// `.pstrip`: 54 px surface band rotating the partner groups from content.
class PartnerStrip extends ConsumerWidget {
  const PartnerStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.ms;
    final groups = ref.watch(promoGroupsProvider).value ?? const <PromoGroup>[];
    final reduce = MediaQuery.disableAnimationsOf(context);
    final index = ref.watch(partnerStripControllerProvider);
    final ctl = ref.read(partnerStripControllerProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) => ctl.configure(count: groups.length, autoRotate: !reduce));
    final l10n = AppLocalizations.of(context);
    if (groups.isEmpty) return const SizedBox(height: partnerStripHeight);
    final group = groups[index % groups.length];
    final duration = reduce ? Duration.zero : const Duration(milliseconds: 450);
    return Semantics(
      container: true,
      label: l10n.partnersStripLabel,
      child: Material(
        color: c.surf,
        child: InkWell(
          onTap: () => context.go('/more/partners'),
          child: Container(
            height: partnerStripHeight,
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
            padding: const EdgeInsets.fromLTRB(14, 0, 16, 3),
            child: ClipRect(
              child: AnimatedSwitcher(
                duration: duration,
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween(begin: const Offset(0, .15), end: Offset.zero).animate(anim),
                    child: child,
                  ),
                ),
                layoutBuilder: (current, previous) => Stack(
                  alignment: Alignment.centerLeft,
                  children: [...previous, ?current],
                ),
                child: _GroupRow(key: ValueKey(index % groups.length), group: group),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({super.key, required this.group});

  final PromoGroup group;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    return Semantics(
      button: true,
      label: group.accessibilityLabel,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(group.label, style: MsText.style(size: 10.5, weight: 700, color: c.dim)),
          const SizedBox(height: 3),
          Row(
            children: [
              for (var i = 0; i < group.items.length; i++) ...[
                if (i > 0) const SizedBox(width: 16),
                PartnerMark(item: group.items[i]),
              ],
              const Spacer(),
              MsIcon('next', size: 16, color: c.dim),
            ],
          ),
        ],
      ),
    );
  }
}

/// One partner logo (theme-matched variant) or text mark at 20 px height.
class PartnerMark extends StatelessWidget {
  const PartnerMark({super.key, required this.item, this.height = 20});

  final PromoItem item;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    if (item.type == PromoItemType.text) {
      return Text(item.value, style: MsText.style(size: 12 * height / 20, weight: 800, letterSpacing: .6, color: c.tx));
    }
    final variant = c.isDark ? 'white' : 'dark';
    return Image.asset(
      'assets/partners/${item.value}-$variant.png',
      height: height,
      width: item.width == null ? null : item.width! * height / 20,
      fit: BoxFit.contain,
      alignment: Alignment.centerLeft,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => Text(item.value.toUpperCase(), style: MsText.style(size: 12, weight: 800, color: c.tx)),
    );
  }
}
