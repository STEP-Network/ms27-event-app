import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/analytics/analytics_sink.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/storage/prefs.dart';
import 'package:ms27_app/features/content/data/cached_content_repository.dart';
import 'package:ms27_app/features/kit/presentation/kit_providers.dart';
import 'package:ms27_app/features/kit/presentation/kit_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../support/pump_app.dart';

KitTemplates _templates() {
  final dir = Directory.current.path;
  Map<String, Object?> read(String n) => jsonDecode(File('$dir/assets/mock/$n.json').readAsStringSync()) as Map<String, Object?>;
  return KitTemplates.fromPrototypeJson(read('kit'));
}

Future<ui.Image> _tinyImage() {
  final rec = ui.PictureRecorder();
  Canvas(rec).drawRect(const Rect.fromLTWH(0, 0, 12, 6), Paint()..color = const Color(0xFF1E5AC8));
  return rec.endRecording().toImage(12, 6);
}

void main() {
  final sessions = [makeSession('m3', '09:40', '10:10', title: 'The big debate')];

  Future<List<Override>> ov(WidgetTester tester, {Profile profile = const Profile(name: 'Ulrik Kristensen', onboarded: true), bool kitAi = false}) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final image = (await tester.runAsync(_tinyImage))!;
    return [
      ...screenOverrides(sessions: sessions, profile: profile),
      prefsProvider.overrideWithValue(prefs),
      kitTemplatesProvider.overrideWith((_) => Stream.value(_templates())),
      featureFlagsDocProvider.overrideWith((_) => Stream.value({'kitAi': kitAi})),
      analyticsSinkProvider.overrideWithValue(const NoopAnalyticsSink()),
      kitImageProvider.overrideWith((ref, spec) async => image),
    ];
  }

  testWidgets('without a photo: the "Add your photo first" card, five variants, default post text', (tester) async {
    await pumpScreen(tester, const KitScreen(), overrides: await ov(tester));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Add your photo first'), findsOneWidget);
    expect(find.text('1. Classic'), findsOneWidget);
    expect(find.text('5. Find me at'), findsOneWidget);
    expect(find.text('Save image'), findsNWidgets(5));
    expect(find.text('Write a personal version with AI'), findsNothing);
    expect(find.textContaining("I'm attending Media Summit '27"), findsOneWidget);
    expect(find.textContaining('"The big debate"'), findsOneWidget, reason: 'the default session fills {sess}');
  });

  testWidgets('with a photo and kitAi: no nudge card, AI button, Dansk switches copy', (tester) async {
    await pumpScreen(
      tester,
      const KitScreen(),
      overrides: await ov(tester, profile: const Profile(name: 'Ulrik Kristensen', photoUrl: 'assets/brand/ms27-logo.png', onboarded: true), kitAi: true),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Add your photo first'), findsNothing);
    expect(find.text('Write a personal version with AI'), findsNWidgets(5));

    await tester.tap(find.text('Dansk'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('1. Klassisk'), findsOneWidget);
    expect(find.textContaining("Jeg deltager i Media Summit '27"), findsOneWidget);
  });
}
