import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:image/image.dart' as img;

/// Output side of a profile photo: 512 px square JPEG, quality 85 (what the
/// server stores; well under the 1 MB upload limit).
const profilePhotoSize = 512;
const profilePhotoQuality = 85;

/// Decodes, straightens (EXIF), centre-crops to a square and downsizes to
/// 512 px JPEG. Runs in an isolate: a 12-megapixel camera frame takes a while.
Future<Uint8List> processProfilePhoto(Uint8List bytes) => compute(_process, bytes);

Uint8List _process(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) throw const FormatException('Not an image');
  final upright = img.bakeOrientation(decoded);
  final square = img.copyResizeCropSquare(upright, size: profilePhotoSize, interpolation: img.Interpolation.average);
  return img.encodeJpg(square, quality: profilePhotoQuality);
}

/// Dev builds only: a 600 × 600 stand-in portrait (warm backdrop, round head,
/// shoulders) so the kit and ticket can be checked on a simulator without a
/// camera. Goes through the same pipeline as a real picture.
Future<Uint8List> samplePortraitPng() async {
  const w = 600.0;
  final rec = ui.PictureRecorder();
  final c = ui.Canvas(rec);
  c.drawRect(
    const Rect.fromLTWH(0, 0, w, w),
    Paint()..shader = ui.Gradient.linear(Offset.zero, const Offset(w, w), const [Color(0xFFD9D2C9), Color(0xFFB9AFA6)]),
  );
  c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(150, 380, 300, 260), const Radius.circular(24)), Paint()..color = const Color(0xFF3D4A7A));
  c.drawOval(const Rect.fromLTWH(200, 120, 200, 230), Paint()..color = const Color(0xFFE8C4A6));
  c.drawCircle(const Offset(262, 215), 9, Paint()..color = const Color(0xFF1A1A2E));
  c.drawCircle(const Offset(338, 215), 9, Paint()..color = const Color(0xFF1A1A2E));
  c.drawArc(
    const Rect.fromLTWH(265, 240, 70, 50),
    .3,
    2.5,
    false,
    Paint()
      ..color = const Color(0xFF8A2B4A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5,
  );
  final image = await rec.endRecording().toImage(w.toInt(), w.toInt());
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  return png!.buffer.asUint8List();
}
