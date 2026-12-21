import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics/analytics_sink.dart';
import '../../core/models/models.dart';
import '../../core/widgets/widgets.dart';
import '../../features/content/data/cached_content_repository.dart';
import '../l10n/app_localizations.dart';
import '../l10n/locale_setting.dart';
import '../router.dart';
import '../theme/ms_colors.dart';
import '../theme/ms_text.dart';
import 'partner_logo.dart';

part 'partner_strip.g.dart';

const partnerStripHeight = 54.0;
const _rotateEvery = Duration(seconds: 5);
const _impressionAfter = Duration(seconds: 1);

/// Position in the weighted rotation of partner slides. Kept alive so it
/// survives navigation; rotation pauses while the app is in the background and
/// is off entirely when the platform asks for reduced motion. An impression is
/// counted once a slide has been on screen for a second.
@Riverpod(keepAlive: true)
class PartnerStripController extends _$PartnerStripController {
  Timer? _timer;
  Timer? _impression;
  int _count = 0;
  bool _autoRotate = true;
  bool _inBackground = false;
  String? _visibleId;
  AppLifecycleListener? _lifecycle;

  @override
  int build() {
    _lifecycle = AppLifecycleListener(
      onPause: () {
        _inBackground = true;
        _stop();
        _impression?.cancel();
      },
      onResume: () {
        _inBackground = false;
        _restart();
        _armImpression();
      },
    );
    ref.onDispose(() {
      _stop();
      _impression?.cancel();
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

  /// Called by the strip when the slide on screen changes (null = strip hidden).
  void markVisible(String? slideId) {
    if (slideId == _visibleId) return;
    _visibleId = slideId;
    _armImpression();
  }

  void tapped(String slideId) => ref.read(analyticsSinkProvider).count(AnalyticsKinds.stripTap, slideId);

  void _armImpression() {
    _impression?.cancel();
    final id = _visibleId;
    if (id == null || _inBackground) return;
    _impression = Timer(_impressionAfter, () => ref.read(analyticsSinkProvider).count(AnalyticsKinds.stripImpression, id));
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

/// Slides inside their active window, in the weighted rotation order (a weight-3
/// slide shows three times per cycle, spread out).
List<PartnerSlide> stripSequence(List<PartnerSlide> slides, DateTime now) {
  final active = slides.where((s) => s.isActive(now)).toList();
  return [for (final i in weightedRotation([for (final s in active) s.weight])) active[i]];
}

/// `.pstrip`: 54 px surface band rotating the partner slides from content.
class PartnerStrip extends ConsumerWidget {
  const PartnerStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.ms;
    final slides = ref.watch(partnerSlidesProvider).value ?? const <PartnerSlide>[];
    final sequence = stripSequence(slides, DateTime.now());
    final reduce = MediaQuery.disableAnimationsOf(context);
    final index = ref.watch(partnerStripControllerProvider);
    final ctl = ref.read(partnerStripControllerProvider.notifier);
    final lang = ref.watch(uiLanguageCodeProvider);
    final slide = sequence.isEmpty ? null : sequence[index % sequence.length];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ctl.configure(count: sequence.length, autoRotate: !reduce);
      ctl.markVisible(slide?.id);
    });
    final l10n = AppLocalizations.of(context);
    if (slide == null) return const SizedBox(height: partnerStripHeight);
    final duration = reduce ? Duration.zero : const Duration(milliseconds: 450);
    return Semantics(
      container: true,
      label: l10n.partnersStripLabel,
      child: Material(
        color: c.surf,
        child: InkWell(
          onTap: () {
            ctl.tapped(slide.id);
            openSlideTarget(context, slide.target);
          },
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
                child: _SlideRow(key: ValueKey('${slide.id}#${index % sequence.length}'), slide: slide, lang: lang),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Where a strip tap lands, by target type (`partners`, `partner`, `session`,
/// `map`, `url`, `none`). URLs leave the app only on http(s).
void openSlideTarget(BuildContext context, SlideTarget target) {
  final v = target.value;
  switch (target.type) {
    case 'none':
      return;
    case 'partner':
      context.go(v == null ? Routes.partners : '${Routes.partners}?id=${Uri.encodeQueryComponent(v)}');
    case 'session':
      if (v != null) context.go(Routes.session(v));
    // 'map' slots from an older document land on the partner list — the
    // venue map left the app on 2026-12-21.
    case 'map':
      context.go(Routes.partners);
    case 'url':
      if (v != null && isSafeExternalUrl(v)) unawaited(launchUrl(Uri.parse(v), mode: LaunchMode.externalApplication));
    default:
      context.go(Routes.partners);
  }
}

class _SlideRow extends StatelessWidget {
  const _SlideRow({super.key, required this.slide, required this.lang});

  final PartnerSlide slide;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    // A 54 px logo band: the eyebrow scales to ~120 % and text marks shrink
    // rather than overflowing at 200 %.
    return Semantics(
      button: true,
      label: slide.accessibilityLabel(lang),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.2,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(slide.label.pick(lang), maxLines: 1, overflow: TextOverflow.ellipsis, style: MsText.style(size: 10.5, weight: 700, color: c.dim)),
            const SizedBox(height: 3),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      for (var i = 0; i < slide.items.length; i++) ...[
                        if (i > 0) const SizedBox(width: 16),
                        // Logos keep their width; text marks take what is left and ellipsise.
                        if (slide.items[i].isText) Flexible(child: PartnerMark(item: slide.items[i])) else PartnerMark(item: slide.items[i]),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                MsIcon('next', size: 16, color: c.dim),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// One partner logo (theme-matched variant) or text mark at 20 px height.
class PartnerMark extends StatelessWidget {
  const PartnerMark({super.key, required this.item, this.height = 20});

  final PartnerSlideItem item;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.ms;
    final url = item.logoFor(dark: c.isDark);
    if (url == null) return PartnerWordmark(item.label, size: 12 * height / 20);
    return PartnerLogo(url: url, height: height, width: item.width == null ? null : item.width! * height / 20, fallback: item.label);
  }
}
