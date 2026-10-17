import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:ms27_app/features/info/presentation/practical_info_screen.dart';

import '../support/pump_app.dart';

void main() {
  final info = PracticalInfo.fromJson({
    'hero': {
      'date': {'en': 'Thursday 28 January 2027', 'da': 'Torsdag den 28. januar 2027'},
      'venue': {'en': 'The Hangar, Comfort Hotel Copenhagen Airport'},
      'doors': {'en': 'Doors open 08:00. Programme starts 09:00.'},
    },
    'sections': [
      {
        'title': {'en': 'Getting there'},
        'rows': [
          {'icon': 'map', 'title': {'en': 'Metro and train'}, 'body': {'en': 'Take the M2 metro.'}, 'action': {'type': 'url', 'value': 'https://example.com'}},
          {'icon': 'day', 'title': {'en': 'By car'}, 'body': {'en': 'Parking details to be confirmed.'}},
        ],
      },
    ],
    'note': {'en': 'Items marked "to be confirmed" are filled in by the organisers from the admin panel.'},
  });

  testWidgets('hero, map button, section rows and note come from the content document', (tester) async {
    await pumpScreen(
      tester,
      const PracticalInfoScreen(),
      overrides: [...screenOverrides(sessions: const []), practicalInfoProvider.overrideWith((_) => Stream.value(info))],
    );
    expect(find.text('Thursday 28 January 2027'), findsOneWidget);
    expect(find.text('The Hangar, Comfort Hotel Copenhagen Airport'), findsOneWidget);
    expect(find.text('Venue map'), findsOneWidget);
    expect(find.text('Getting there'), findsOneWidget);
    expect(find.text('Metro and train'), findsOneWidget);
    expect(find.text('Parking details to be confirmed.'), findsOneWidget);
    expect(find.textContaining('to be confirmed" are filled in'), findsOneWidget);
    expect(find.byType(InfoRowTile), findsNWidgets(2));
  });

  testWidgets('empty document shows the waiting copy', (tester) async {
    await pumpScreen(
      tester,
      const PracticalInfoScreen(),
      overrides: [...screenOverrides(sessions: const []), practicalInfoProvider.overrideWith((_) => Stream.value(const PracticalInfo()))],
    );
    expect(find.text('Practical info arrives closer to the day.'), findsOneWidget);
  });
}
