import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

/// `flutter drive --driver=test_driver/integration_test.dart --target=integration_test/<file>`
/// Screenshots land in `build/screenshots/` (or `$MS27_SCREENSHOT_DIR`).
Future<void> main() => integrationDriver(
  onScreenshot: (name, bytes, [args]) async {
    final dir = Directory(Platform.environment['MS27_SCREENSHOT_DIR'] ?? 'build/screenshots')..createSync(recursive: true);
    File('${dir.path}/$name.png').writeAsBytesSync(bytes);
    return true;
  },
);
