import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/locale_setting.dart';
import 'package:ms27_app/features/content/presentation/app_text.dart';
import 'package:ms27_app/features/onboarding/application/auth_flow_controller.dart';
import 'package:ms27_app/features/onboarding/presentation/onboard_steps.dart';

import '../support/pump_app.dart';

const _doc = <String, Object?>{
  'onboarding': {
    'findTicket': {'en': 'Where is my ticket?', 'da': 'Hvor er min billet?'},
    'scanHint': 'Hold the camera steady.',
    'staffLink': {'da': 'Kun dansk'},
  },
  'empty': {
    'program': {'en': '   '},
    'meet': 42,
    'myDayTitle': {'en': 'All clear'},
  },
};

void main() {
  group('resolveAppText', () {
    test('reads the UI language, then English, then the plain string', () {
      expect(resolveAppText(_doc, 'onboarding.findTicket', 'en'), 'Where is my ticket?');
      expect(resolveAppText(_doc, 'onboarding.findTicket', 'da'), 'Hvor er min billet?');
      expect(resolveAppText(_doc, 'onboarding.staffLink', 'en'), isNull, reason: 'no English and no plain string');
      expect(resolveAppText(_doc, 'onboarding.scanHint', 'da'), 'Hold the camera steady.');
      expect(resolveAppText(_doc, 'empty.myDayTitle', 'da'), 'All clear', reason: 'English stands in for a missing Danish');
    });

    test('gives up quietly on anything it cannot read', () {
      for (final key in const ['', 'nope', 'empty.nope', 'onboarding.findTicket.en.deeper', 'empty.program', 'empty.meet', 'onboarding']) {
        expect(resolveAppText(_doc, key, 'en'), isNull, reason: key);
      }
      expect(resolveAppText(null, 'onboarding.findTicket', 'en'), isNull, reason: 'document never synced');
      expect(resolveAppText(const {}, 'onboarding.findTicket', 'en'), isNull);
    });
  });

  group('appTextProvider', () {
    ProviderContainer container(Map<String, Object?>? doc) {
      final c = ProviderContainer(
        overrides: [appTextsDocProvider.overrideWith((_) => Stream.value(doc)), uiLanguageCodeProvider.overrideWithValue('en')],
      );
      addTearDown(c.dispose);
      c.listen(appTextsDocProvider, (_, _) {}, fireImmediately: true);
      return c;
    }

    test('serves the document and falls back to the ARB string', () async {
      final c = container(_doc);
      await Future<void>.delayed(Duration.zero);
      expect(c.read(appTextProvider('onboarding.findTicket', 'Find your ticket')), 'Where is my ticket?');
      expect(c.read(appTextProvider('empty.program', 'Nothing here yet.')), 'Nothing here yet.');
      expect(c.read(appTextProvider('made.up.key', 'Nothing here yet.')), 'Nothing here yet.');
      expect(container(null).read(appTextProvider('onboarding.findTicket', 'Find your ticket')), 'Find your ticket');
    });

    testWidgets('onboarding shows the published copy, or the ARB string', (tester) async {
      const step = LandingStep(state: AuthFlowState(), onScan: _noop, onEmail: _noop, onStaff: _noop);
      await pumpScreen(
        tester,
        const Material(child: step),
        overrides: [appTextsDocProvider.overrideWith((_) => Stream.value(_doc)), uiLanguageCodeProvider.overrideWithValue('en')],
      );
      expect(find.text('Where is my ticket?'), findsOne);
      expect(find.text('Hold the camera steady.'), findsOne);
      // `staffLink` has no English value: the shipped string stands.
      expect(find.text("I'm exhibitor staff / organiser"), findsOne);

      await pumpScreen(
        tester,
        const Material(child: step),
        overrides: [appTextsDocProvider.overrideWith((_) => Stream.value(null)), uiLanguageCodeProvider.overrideWithValue('en')],
      );
      expect(find.text('Find your ticket'), findsOne);
      expect(find.text('Point the camera at the QR code on your ticket confirmation.'), findsOne);
    });
  });
}

void _noop() {}
