import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/locale_setting.dart';
import 'package:ms27_app/features/content/presentation/app_text.dart';
import 'package:ms27_app/features/onboarding/presentation/setup_screen.dart';

import '../support/pump_app.dart';

/// The setup screen is the only place the app tells a new attendee what it
/// does with their data, and the only place notifications are explained before
/// the operating system asks (2026-11-24). Both texts are server-editable, so
/// the test covers the shipped fallback AND an organiser's override.
void main() {
  testWidgets('shows the data notice, the policy link and the notification explanation', (tester) async {
    await pumpScreen(
      tester,
      const SetupScreen(),
      overrides: [
        uiLanguageCodeProvider.overrideWithValue('en'),
        appTextsDocProvider.overrideWith((_) => Stream.value(null)),
      ],
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Your name and company come from your ticket'), findsOneWidget);
    expect(find.text('Privacy policy'), findsOneWidget);
    expect(find.text('Reminders and messages'), findsOneWidget);
    expect(find.textContaining('Your phone will ask next'), findsOneWidget);
    // The attendee-list question moved to the consent screen before this one
    // (2026-12-14). Showing it twice would let the same answer be given in two
    // places with two different timestamps.
    expect(find.text('Show me in the attendee list'), findsNothing);
  });

  testWidgets('an organiser can reword the notice and the link without a release', (tester) async {
    await pumpScreen(
      tester,
      const SetupScreen(),
      overrides: [
        uiLanguageCodeProvider.overrideWithValue('en'),
        appTextsDocProvider.overrideWith(
          (_) => Stream.value(const {
            'legal': {
              'notice': {'en': 'We only use your ticket details.', 'da': 'Vi bruger kun dine billetoplysninger.'},
              'policyLink': {'en': 'How we handle your data', 'da': 'Sådan behandler vi dine data'},
            },
          }),
        ),
      ],
    );
    await tester.pumpAndSettle();

    expect(find.text('We only use your ticket details.'), findsOneWidget);
    expect(find.text('How we handle your data'), findsOneWidget);
    expect(find.textContaining('Your name and company come from your ticket'), findsNothing);
  });

  testWidgets('Danish renders the Danish fallbacks, not the English ones', (tester) async {
    await pumpScreen(
      tester,
      const SetupScreen(),
      overrides: [
        uiLanguageCodeProvider.overrideWithValue('da'),
        appTextsDocProvider.overrideWith((_) => Stream.value(null)),
      ],
      locale: const Locale('da'),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Dit navn og firma kommer fra din billet'), findsOneWidget);
    expect(find.text('Privatlivspolitik'), findsOneWidget);
    expect(find.text('Påmindelser og beskeder'), findsOneWidget);
  });
}
