import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/app_localizations.dart';
import 'package:ms27_app/app/l10n/locale_setting.dart';
import 'package:ms27_app/app/shell/partner_strip.dart';
import 'package:ms27_app/app/theme/ms_theme.dart';
import 'package:ms27_app/core/analytics/analytics_sink.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/widgets/ms_live_badge.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;

/// `MediaQuery.disableAnimations` (iOS Reduce Motion, Android "remove
/// animations") must stop the strip's auto-rotation and the live badge's pulse.
void main() {
  Widget host(Widget child, {required bool reduce, List<Override> overrides = const []}) => ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: msLightTheme(),
      localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, c) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: reduce), child: c!),
      home: Scaffold(body: Align(alignment: Alignment.topCenter, child: child)),
    ),
  );

  double badgeDotOpacity(WidgetTester tester) =>
      tester.widget<Opacity>(find.descendant(of: find.byType(MsLiveBadge), matching: find.byType(Opacity))).opacity;

  testWidgets('live badge pulses normally', (tester) async {
    await tester.pumpWidget(host(const MsLiveBadge(label: 'Live'), reduce: false));
    await tester.pump(const Duration(milliseconds: 400));
    expect(badgeDotOpacity(tester), lessThan(1));
  });

  testWidgets('live badge holds still under reduced motion', (tester) async {
    await tester.pumpWidget(host(const MsLiveBadge(label: 'Live'), reduce: true));
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 400));
      expect(badgeDotOpacity(tester), 1);
    }
  });

  final slides = [
    for (var i = 0; i < 3; i++)
      PartnerSlide(id: 's$i', label: const {'en': 'Partners'}, items: [PartnerSlideItem(text: 'Partner $i')]),
  ];
  List<Override> stripOverrides() => [
    partnerSlidesProvider.overrideWith((_) => Stream.value(slides)),
    uiLanguageCodeProvider.overrideWithValue('en'),
    analyticsSinkProvider.overrideWithValue(const NoopAnalyticsSink()),
  ];

  testWidgets('strip rotates every 5 s normally', (tester) async {
    await tester.pumpWidget(host(const PartnerStrip(), reduce: false, overrides: stripOverrides()));
    await tester.pump();
    await tester.pump();
    expect(find.text('PARTNER 0'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('PARTNER 1'), findsOneWidget);
  });

  testWidgets('strip does not auto-rotate under reduced motion', (tester) async {
    await tester.pumpWidget(host(const PartnerStrip(), reduce: true, overrides: stripOverrides()));
    await tester.pump();
    await tester.pump();
    expect(find.text('PARTNER 0'), findsOneWidget);
    await tester.pump(const Duration(seconds: 12));
    await tester.pump();
    expect(find.text('PARTNER 0'), findsOneWidget);
    expect(find.text('PARTNER 1'), findsNothing);
  });
}
