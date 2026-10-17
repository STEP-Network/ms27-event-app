import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Golden comparator with a small pixel tolerance: text antialiasing differs
/// slightly between machines and Flutter engine builds.
class TolerantFileComparator extends LocalFileComparator {
  TolerantFileComparator(super.testFile, {this.tolerance = .02});

  /// Fraction of differing pixels allowed.
  final double tolerance;

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final result = await GoldenFileComparator.compareLists(imageBytes, await getGoldenBytes(golden));
    if (result.passed || result.diffPercent <= tolerance) return true;
    final error = await generateFailureOutput(result, golden, basedir);
    throw FlutterError(error);
  }
}

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  goldenFileComparator = TolerantFileComparator((goldenFileComparator as LocalFileComparator).basedir.resolve('kit_golden_test.dart'));
  // The kit draws with Raleway at fixed sizes; load the bundled variable font.
  final loader = FontLoader('Raleway')..addFont(rootBundle.load('assets/fonts/Raleway[wght].ttf'));
  await loader.load();
  await testMain();
}
