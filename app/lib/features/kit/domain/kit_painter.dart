import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../../../core/widgets/ms_avatar.dart' show initialsOf;
import 'kit_layout.dart';
import 'kit_spec.dart';

const kitWidth = 1200.0;
const kitHeight = 627.0;

/// Logo and vec blob decoded once per session.
class KitAssets {
  const KitAssets({required this.logo, this.vec});

  final ui.Image logo;
  final ui.Image? vec;

  static Future<KitAssets> load({AssetBundle? bundle}) async {
    final b = bundle ?? rootBundle;
    Future<ui.Image> decode(String key) async {
      final data = await b.load(key);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      return (await codec.getNextFrame()).image;
    }

    ui.Image? vec;
    try {
      vec = await decode('assets/brand/vec.webp');
    } catch (_) {
      vec = null;
    }
    return KitAssets(logo: await decode('assets/brand/ms27-logo.png'), vec: vec);
  }
}

/// Draws one share image exactly like the prototype's `drawKitImage` on a
/// 1200 × 627 canvas and returns it as a `dart:ui` image (PNG-encodable).
Future<ui.Image> renderKitImage(KitRenderSpec spec, KitAssets assets, {ui.Image? photo}) {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  paintKit(canvas, spec, assets, photo: photo);
  return recorder.endRecording().toImage(kitWidth.toInt(), kitHeight.toInt());
}

void paintKit(ui.Canvas canvas, KitRenderSpec spec, KitAssets assets, {ui.Image? photo}) {
  const w = kitWidth;
  const h = kitHeight;
  const full = Rect.fromLTWH(0, 0, w, h);
  final i = spec.index;

  // 3-stop diagonal gradient.
  final colors = spec.gradient.length >= 3 ? spec.gradient.take(3).toList() : [spec.gradient.first, spec.gradient.first, spec.gradient.last];
  canvas.drawRect(
    full,
    Paint()..shader = ui.Gradient.linear(Offset.zero, const Offset(w, h), colors, const [0, .5, 1]),
  );

  // Vec blob, screen-blended at .45.
  final vec = assets.vec;
  if (vec != null) {
    final vs = i.isOdd ? 820.0 : 980.0;
    final dst = Rect.fromLTWH(i.isOdd ? -260 : w - vs + 260, i.isOdd ? -200 : -260, vs, vs);
    canvas.saveLayer(full, Paint()..blendMode = BlendMode.screen);
    canvas.drawImageRect(
      vec,
      Rect.fromLTWH(0, 0, vec.width.toDouble(), vec.height.toDouble()),
      dst,
      Paint()
        ..color = const Color.fromRGBO(255, 255, 255, .45)
        ..filterQuality = FilterQuality.high,
    );
    canvas.restore();
  }

  // Logo at (64, 52), 250 wide.
  final logo = assets.logo;
  const lw = 250.0;
  canvas.drawImageRect(
    logo,
    Rect.fromLTWH(0, 0, logo.width.toDouble(), logo.height.toDouble()),
    Rect.fromLTWH(64, 52, lw, lw * logo.height / logo.width),
    Paint()..filterQuality = FilterQuality.high,
  );

  const tx = 64.0;
  const maxW = 600.0;
  const kY = 196.0;
  _paintAtBaseline(canvas, kitPainter(spec.kicker, kitStyle(26, 700, color: spec.accent)), tx, kY);

  final sub = kitPainter(spec.subtitle, kitStyle(26, 600, color: const Color(0xE6FFFFFF), height: 34 / 26), maxLines: 2, maxWidth: maxW);
  final subLines = sub.computeLineMetrics().length;
  const bottom = h - 122;
  final subH = subLines * 34 + 6;
  final headMax = bottom - (kY + 22) - subH;
  final head = fitHeadline(spec.headline, maxWidth: maxW, maxHeight: headMax);
  final firstBaseline = kY + 18 + head.size * .9;
  _paintAtBaseline(canvas, head.painter, tx, firstBaseline);
  final lastBaseline = firstBaseline + (head.lines - 1) * head.size * 1.02;
  _paintAtBaseline(canvas, sub, tx, lastBaseline + head.size * .12 + 34);

  canvas.drawRect(const Rect.fromLTWH(tx, h - 90, 120, 4), Paint()..color = spec.accent);
  _paintAtBaseline(canvas, kitPainter('${spec.date}   ·   ${spec.venue}', kitStyle(22, 700)), tx, h - 52);

  // Photo.
  const cx = 935.0;
  const cy = 280.0;
  const r = 178.0;
  const center = Offset(cx, cy);
  canvas.drawCircle(center, r + 10, Paint()..color = const Color(0xFFFFFFFF));
  canvas.save();
  canvas.clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: r)));
  if (photo != null) {
    final s = math.max(2 * r / photo.width, 2 * r / photo.height);
    canvas.drawImageRect(
      photo,
      Rect.fromLTWH(0, 0, photo.width.toDouble(), photo.height.toDouble()),
      Rect.fromCenter(center: center, width: photo.width * s, height: photo.height * s),
      Paint()..filterQuality = FilterQuality.high,
    );
  } else {
    final square = Rect.fromCircle(center: center, radius: r);
    canvas.drawRect(
      square,
      Paint()..shader = ui.Gradient.linear(square.topLeft, square.bottomRight, const [Color(0xFF5B4DB8), Color(0xFFA069B4)]),
    );
    final ini = kitPainter(initialsOf(spec.name.isEmpty ? 'U K' : spec.name), kitStyle(120, 800), align: TextAlign.center);
    ini.paint(canvas, Offset(cx - ini.width / 2, cy + 6 - ini.height / 2));
  }
  canvas.restore();

  final name = shrinkToWidth(spec.name, maxWidth: 380, from: 34, min: 20, step: 2, styleOf: (s) => kitStyle(s, 800));
  _paintAtBaseline(canvas, name, cx - name.width / 2, cy + r + 58);
  if (spec.role.isNotEmpty) {
    final role = shrinkToWidth(spec.role, maxWidth: 400, from: 22, min: 14, step: 1, styleOf: (s) => kitStyle(s, 600, color: const Color(0xD9FFFFFF)));
    _paintAtBaseline(canvas, role, cx - role.width / 2, cy + r + 90);
  }
}

/// Canvas `fillText` semantics: [y] is the alphabetic baseline of the first line.
void _paintAtBaseline(ui.Canvas canvas, TextPainter p, double x, double y) {
  final baseline = p.computeDistanceToActualBaseline(TextBaseline.alphabetic);
  p.paint(canvas, Offset(x, y - baseline));
}
