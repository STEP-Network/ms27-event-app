// Generates the store artwork from the brand wordmark, so icons and splash
// screens are reproducible instead of hand-exported:
//
//   dart run tool/make_brand_assets.dart
//   dart run flutter_launcher_icons
//   dart run flutter_native_splash:create
//
// Outputs (committed, under assets/brand/):
//   icon-1024.png         app icon: 150° summit gradient, white wordmark at 60 % width
//   icon-adaptive-fg.png  Android adaptive foreground (transparent, wordmark in the safe zone)
//   splash-logo.png       white wordmark at 2× for flutter_native_splash
//   splash-android12.png  960 px Android 12 splash icon (wordmark inside the 640 px circle)
//   play-feature-1024x500.png  Google Play feature graphic (gradient + wordmark)
//   play-icon-512.png     Google Play store icon (the 1024 icon at 512)
import 'dart:io';
import 'dart:math';

import 'package:image/image.dart' as img;

const _blue = (0x1E, 0x5A, 0xC8);
const _mid = (0x5B, 0x4D, 0xB8);
const _purple = (0xA0, 0x69, 0xB4);

void main() {
  final logo = img.decodePng(File('assets/brand/ms27-logo.png').readAsBytesSync())!;
  stdout.writeln('wordmark ${logo.width}×${logo.height}, ${logo.numChannels} channels');

  // App icon.
  final icon = _gradient(1024, 1024, angleDeg: 150);
  _stamp(icon, logo, width: 1024 * .6);
  _write('assets/brand/icon-1024.png', icon);

  // Adaptive foreground: the system masks to the central 66 %, keep the
  // wordmark inside ~60 % of that.
  final fg = img.Image(width: 1024, height: 1024, numChannels: 4);
  _stamp(fg, logo, width: 1024 * .66 * .85);
  _write('assets/brand/icon-adaptive-fg.png', fg);

  // Splash: wordmark at 2× (flutter_native_splash centres it as-is), and the
  // Android 12 icon (960 px canvas, 640 px visible circle).
  _write('assets/brand/splash-logo.png', img.copyResize(logo, width: logo.width * 2, interpolation: img.Interpolation.cubic));
  final a12 = img.Image(width: 960, height: 960, numChannels: 4);
  _stamp(a12, logo, width: 640 * .78);
  _write('assets/brand/splash-android12.png', a12);

  // Google Play: the 1024×500 feature graphic (banner over the listing) and
  // the 512×512 store icon. Same gradient and wordmark as everything else.
  final feature = _gradient(1024, 500, angleDeg: 105);
  _stamp(feature, logo, width: 1024 * .55);
  _write('assets/brand/play-feature-1024x500.png', feature);
  final icon512 = _gradient(512, 512, angleDeg: 150);
  _stamp(icon512, logo, width: 512 * .6);
  _write('assets/brand/play-icon-512.png', icon512);
}

/// CSS-style `linear-gradient(angleDeg, blue 0%, mid 55%, purple 100%)`.
img.Image _gradient(int w, int h, {required double angleDeg}) {
  final out = img.Image(width: w, height: h, numChannels: 4);
  final rad = angleDeg * pi / 180;
  final dx = sin(rad);
  final dy = -cos(rad);
  // Gradient line length so that the corners map to 0 and 1 (CSS definition).
  final len = (w * dx).abs() + (h * dy).abs();
  final cx = w / 2;
  final cy = h / 2;
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final t = (((x - cx) * dx + (y - cy) * dy) / len + .5).clamp(0.0, 1.0);
      final (r, g, b) = _mix(t);
      out.setPixelRgba(x, y, r, g, b, 255);
    }
  }
  return out;
}

(int, int, int) _mix(double t) {
  (int, int, int) lerp((int, int, int) a, (int, int, int) b, double u) =>
      ((a.$1 + (b.$1 - a.$1) * u).round(), (a.$2 + (b.$2 - a.$2) * u).round(), (a.$3 + (b.$3 - a.$3) * u).round());
  return t < .55 ? lerp(_blue, _mid, t / .55) : lerp(_mid, _purple, (t - .55) / .45);
}

/// Centres [logo] on [canvas] at [width] px, alpha-composited.
void _stamp(img.Image canvas, img.Image logo, {required double width}) {
  final scaled = img.copyResize(logo, width: width.round(), interpolation: img.Interpolation.cubic);
  img.compositeImage(canvas, scaled, dstX: (canvas.width - scaled.width) ~/ 2, dstY: (canvas.height - scaled.height) ~/ 2);
}

void _write(String path, img.Image image) {
  File(path).writeAsBytesSync(img.encodePng(image));
  stdout.writeln('wrote $path (${image.width}×${image.height})');
}
