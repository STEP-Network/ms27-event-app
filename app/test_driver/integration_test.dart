import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

/// `flutter drive --driver=test_driver/integration_test.dart --target=integration_test/<file>`
/// Screenshots land in `build/screenshots/` (or `$MS27_SCREENSHOT_DIR`). With
/// `$MS27_SIM_UDID` set, the host grabs the iOS simulator screen with `simctl`
/// (the in-app capture can come back blank on recent simulators).
Future<void> main() => integrationDriver(
  onScreenshot: (name, bytes, [args]) async {
    final dir = Directory(Platform.environment['MS27_SCREENSHOT_DIR'] ?? 'build/screenshots')..createSync(recursive: true);
    final path = '${dir.path}/$name.png';
    final udid = Platform.environment['MS27_SIM_UDID'];
    if (udid != null && udid.isNotEmpty) {
      final res = await Process.run('xcrun', ['simctl', 'io', udid, 'screenshot', path]);
      if (res.exitCode == 0) return true;
    }
    File(path).writeAsBytesSync(bytes);
    return true;
  },
);
