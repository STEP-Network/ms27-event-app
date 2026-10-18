import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/l10n/app_localizations.dart';
import '../../app/theme/ms_colors.dart';
import '../../app/theme/ms_text.dart';
import 'gradient_hero.dart';

part 'ms_overlays.g.dart';

/// `toast(msg, undo)`: 2.4 s, or 5 s with an Undo action; haptic on show.
class MsToastState {
  const MsToastState({required this.id, required this.message, this.undoLabel, this.onUndo});
  final int id;
  final String message;
  final String? undoLabel;
  final VoidCallback? onUndo;
}

@Riverpod(keepAlive: true)
class ToastController extends _$ToastController {
  Timer? _timer;
  int _seq = 0;

  @override
  MsToastState? build() {
    ref.onDispose(() => _timer?.cancel());
    return null;
  }

  /// [undoLabel] defaults to the localised "Undo" when [onUndo] is given.
  void show(String message, {VoidCallback? onUndo, String? undoLabel}) {
    _timer?.cancel();
    state = MsToastState(id: ++_seq, message: message, onUndo: onUndo, undoLabel: onUndo == null ? null : undoLabel);
    unawaited(HapticFeedback.lightImpact());
    _timer = Timer(Duration(milliseconds: onUndo == null ? 2400 : 5000), hide);
  }

  void hide() {
    _timer?.cancel();
    state = null;
  }

  void undo() {
    final s = state;
    hide();
    s?.onUndo?.call();
  }
}

/// `banner(title, body, go)`: push-style card at the top, 6.5 s auto-hide, tap callback.
class MsBannerState {
  const MsBannerState({required this.id, required this.title, required this.body, this.onTap, this.source = 'MS27'});
  final int id;
  final String title;
  final String body;
  final VoidCallback? onTap;
  final String source;
}

@Riverpod(keepAlive: true)
class BannerController extends _$BannerController {
  Timer? _timer;
  int _seq = 0;

  @override
  MsBannerState? build() {
    ref.onDispose(() => _timer?.cancel());
    return null;
  }

  void show(String title, String body, {VoidCallback? onTap, String source = 'MS27'}) {
    _timer?.cancel();
    state = MsBannerState(id: ++_seq, title: title, body: body, onTap: onTap, source: source);
    _timer = Timer(const Duration(milliseconds: 6500), hide);
  }

  void hide() {
    _timer?.cancel();
    state = null;
  }

  void tap() {
    final s = state;
    hide();
    s?.onTap?.call();
  }
}

/// Hosts the toast and banner above the app. Installed through `MaterialApp.builder`.
class MsOverlayHost extends ConsumerWidget {
  const MsOverlayHost({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final toast = ref.watch(toastControllerProvider);
    final banner = ref.watch(bannerControllerProvider);
    final reduce = MediaQuery.disableAnimationsOf(context);
    final d = reduce ? Duration.zero : const Duration(milliseconds: 250);
    return Stack(
      children: [
        child,
        Positioned(
          left: 0,
          right: 0,
          bottom: 116,
          child: IgnorePointer(
            ignoring: toast == null,
            child: AnimatedOpacity(
              duration: d,
              opacity: toast == null ? 0 : 1,
              child: AnimatedSlide(
                duration: d,
                offset: toast == null ? const Offset(0, .3) : Offset.zero,
                child: Center(child: toast == null ? const SizedBox.shrink() : _Toast(toast)),
              ),
            ),
          ),
        ),
        Positioned(
          left: 10,
          right: 10,
          top: MediaQuery.paddingOf(context).top + 10,
          child: IgnorePointer(
            ignoring: banner == null,
            child: AnimatedSlide(
              duration: reduce ? Duration.zero : const Duration(milliseconds: 350),
              curve: const Cubic(.2, .8, .2, 1),
              offset: banner == null ? const Offset(0, -1.6) : Offset.zero,
              child: banner == null ? const SizedBox.shrink() : _Banner(banner),
            ),
          ),
        ),
      ],
    );
  }
}

class _Toast extends ConsumerWidget {
  const _Toast(this.t);
  final MsToastState t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.ms;
    return Semantics(
      liveRegion: true,
      child: Material(
        color: c.toastBg,
        borderRadius: BorderRadius.circular(14),
        elevation: 8,
        shadowColor: const Color(0x400A0A28),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width - 32),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(t.message, style: MsText.style(size: 14, weight: 700, color: c.toastTx)),
                ),
                if (t.onUndo != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: GestureDetector(
                      onTap: () => ref.read(toastControllerProvider.notifier).undo(),
                      child: Text(
                        t.undoLabel ?? AppLocalizations.of(context).undo,
                        style: MsText.style(size: 14, weight: 800, color: c.toastAcc),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Banner extends ConsumerWidget {
  const _Banner(this.b);
  final MsBannerState b;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Semantics(
    liveRegion: true,
    button: true,
    child: Material(
      color: const Color(0xF7F5F5FA),
      borderRadius: BorderRadius.circular(20),
      elevation: 12,
      shadowColor: const Color(0x59000000),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => ref.read(bannerControllerProvider.notifier).tap(),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  gradient: MsBrand.summitGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: const MsLogo(width: 30),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(b.source, style: MsText.style(size: 12, weight: 500, color: const Color(0xFF555555))),
                        Text(AppLocalizations.of(context).justNow, style: MsText.style(size: 12, weight: 500, color: const Color(0xFF555555))),
                      ],
                    ),
                    Text(b.title, style: MsText.style(size: 14, weight: 700, color: const Color(0xFF111111))),
                    Text(
                      b.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: MsText.style(size: 13.5, weight: 400, color: const Color(0xFF111111)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
