import 'package:flutter_driver/flutter_driver.dart' as driver;
import 'package:integration_test/integration_test_driver.dart';

/// `flutter drive --profile --no-dds --driver=test_driver/perf_driver.dart --target=integration_test/perf_test.dart -d <device> --dart-define-from-file=env/dev.json`
/// Writes `build/perf/program_flow.timeline_summary.json` (average / 90th /
/// 99th percentile frame build + raster times, missed-budget frame counts).
Future<void> main() => integrationDriver(
  responseDataCallback: (data) async {
    if (data == null) return;
    for (final key in data.keys.where((k) => k.endsWith('_timeline'))) {
      final timeline = driver.Timeline.fromJson((data[key] as Map).cast<String, dynamic>());
      final summary = driver.TimelineSummary.summarize(timeline);
      final name = key.substring(0, key.length - '_timeline'.length);
      await summary.writeTimelineToFile(name, pretty: true, destinationDirectory: 'build/perf');
    }
  },
);
