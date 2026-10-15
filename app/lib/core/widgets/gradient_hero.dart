import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../app/theme/ms_colors.dart';

/// `.vec`: the brand blob (`assets/brand/vec.webp`, alpha) composited with
/// `mix-blend-mode: screen` at opacity .55 onto whatever is behind it. Flutter has no
/// layer-blend widget, so a painter draws the image into a `saveLayer` whose paint
/// carries [BlendMode.screen].
class VecBlob extends StatefulWidget {
  const VecBlob({super.key, required this.size, this.opacity = 1});

  final double size;

  /// Multiplied with the prototype's base opacity of .55.
  final double opacity;

  @override
  State<VecBlob> createState() => _VecBlobState();
}

class _VecBlobState extends State<VecBlob> {
  static const _provider = AssetImage('assets/brand/vec.webp');
  ImageStream? _stream;
  ImageStreamListener? _listener;
  ui.Image? _image;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final stream = _provider.resolve(createLocalImageConfiguration(context));
    if (stream.key == _stream?.key) return;
    _detach();
    _stream = stream;
    _listener = ImageStreamListener((info, _) {
      if (mounted) setState(() => _image = info.image);
    });
    stream.addListener(_listener!);
  }

  void _detach() {
    if (_listener != null) _stream?.removeListener(_listener!);
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: SizedBox(
      width: widget.size,
      height: widget.size,
      child: _image == null
          ? null
          : CustomPaint(painter: _ScreenBlendPainter(_image!, (.55 * widget.opacity).clamp(0, 1).toDouble())),
    ),
  );
}

class _ScreenBlendPainter extends CustomPainter {
  _ScreenBlendPainter(this.image, this.opacity);

  final ui.Image image;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.saveLayer(rect, Paint()..blendMode = BlendMode.screen);
    paintImage(
      canvas: canvas,
      rect: rect,
      image: image,
      fit: BoxFit.contain,
      opacity: opacity,

    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_ScreenBlendPainter old) => old.image != image || old.opacity != opacity;
}

/// Position of a [VecBlob] inside a [GradientHero]. Offsets mirror the prototype's
/// inline `right/top/left/bottom` values.
class VecPlacement {
  const VecPlacement({required this.size, this.left, this.top, this.right, this.bottom, this.opacity = 1});

  final double size;
  final double? left;
  final double? top;
  final double? right;
  final double? bottom;
  final double opacity;
}

/// `.gradbg`: summit gradient surface with optional vec blobs behind [child].
/// Content inside is rendered `.onhero` (white text) by wrapping in a white
/// [DefaultTextStyle] / [IconTheme].
class GradientHero extends StatelessWidget {
  const GradientHero({
    super.key,
    required this.child,
    this.blobs = const [VecPlacement(size: 300, right: -110, top: -100)],
    this.padding = const EdgeInsets.all(18),
    this.radius = 0,
    this.gradient = MsBrand.summitGradient,
    this.minHeight,
  });

  final Widget child;
  final List<VecPlacement> blobs;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Gradient gradient;
  final double? minHeight;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.bodyMedium ?? const TextStyle();
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight ?? 0),
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: gradient),
          child: Stack(
            children: [
              for (final b in blobs)
                Positioned(
                  left: b.left,
                  top: b.top,
                  right: b.right,
                  bottom: b.bottom,
                  child: VecBlob(size: b.size, opacity: b.opacity),
                ),
              Padding(
                padding: padding,
                child: DefaultTextStyle(
                  style: base.copyWith(color: Colors.white),
                  child: IconTheme(data: const IconThemeData(color: Colors.white), child: child),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The MS27 wordmark. Always the white PNG, which is what sits on gradients; on plain
/// surfaces the dark variant is the same asset tinted ink (the prototype ships one
/// logo image and swaps colours through CSS classes).
class MsLogo extends StatelessWidget {
  const MsLogo({super.key, this.width = 110, this.onDark = true});

  final double width;
  final bool onDark;

  @override
  Widget build(BuildContext context) => Semantics(
    label: "Media Summit '27",
    image: true,
    child: Image.asset(
      'assets/brand/ms27-logo.png',
      width: width,
      height: width * 117 / 420,
      fit: BoxFit.contain,
      color: onDark ? null : MsBrand.ink,
      excludeFromSemantics: true,
    ),
  );
}
