import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/bootstrap.dart';
import 'app/env.dart';

Future<void> main() async {
  // Before anything else: a release build wired to the mock backend would
  // show invented attendees and an invented programme, with every prototype
  // warning suppressed by `kReleaseMode`. The only thing that prevented it
  // was remembering a flag (2026-12-17).
  Env.assertRealBackend();
  final container = await bootstrap();
  runApp(UncontrolledProviderScope(container: container, child: const Ms27App()));
}
