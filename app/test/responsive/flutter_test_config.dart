import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// The responsive sweep measures text for real, so it needs the real typeface:
/// with the test default (Ahem, every glyph a full-width square) every label is
/// far wider than it will ever be on a phone, and the sweep would report
/// overflows that do not exist. Same loader as `test/golden`'s config, minus
/// the golden comparator — the sweep compares nothing, it only lays out.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final loader = FontLoader('Raleway')..addFont(rootBundle.load('assets/fonts/Raleway[wght].ttf'));
  await loader.load();
  await testMain();
}
