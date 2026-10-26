@Tags(['golden'])
library;

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/kit/domain/kit_painter.dart';
import 'package:ms27_app/features/kit/domain/kit_spec.dart';
import 'package:ms27_app/features/kit/domain/kit_vars.dart';

import '../support/pump_app.dart';

/// A 600 × 800 "photo": warm gradient with a darker block, so the cover crop and
/// the circular clip are visible without shipping a real face.
Future<ui.Image> _fakePhoto() {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  c.drawRect(
    const Rect.fromLTWH(0, 0, 600, 800),
    Paint()..shader = ui.Gradient.linear(Offset.zero, const Offset(600, 800), const [Color(0xFFE8C9A8), Color(0xFFB07A5A)]),
  );
  c.drawRect(const Rect.fromLTWH(120, 420, 360, 380), Paint()..color = const Color(0xFF3D4A7A));
  c.drawCircle(const Offset(300, 300), 150, Paint()..color = const Color(0xFFF1D6C0));
  return rec.endRecording().toImage(600, 800);
}

KitTemplates _templates() {
  final dir = Directory.current.path;
  Map<String, Object?> read(String n) => jsonDecode(File('$dir/assets/mock/$n.json').readAsStringSync()) as Map<String, Object?>;
  return KitTemplates.fromPrototypeJson(
    read('kit'),
    grads: jsonDecode(File('$dir/assets/mock/grads.json').readAsStringSync()) as List<Object?>,
    acc: jsonDecode(File('$dir/assets/mock/acc.json').readAsStringSync()) as List<Object?>,
  );
}

void main() {
  const profile = Profile(name: 'Ulrik Kristensen', title: 'VP Product & Publishers', company: 'STEP Network', interests: ['data', 'prog'], photoUrl: 'fake');
  final sessions = [
    makeSession('m3', '09:40', '10:10', title: 'The big debate: who owns the Nordic audience?'),
    makeSession('mc6', '15:15', '16:15', kind: SessionKind.masterclass, title: 'Building a first-party data strategy', room: 'Charlie', capacity: 49, base: 30),
  ];
  const agenda = [AgendaItem(sessionId: 'mc6', kind: AgendaKind.booked)];

  testWidgets('five English variants render like the prototype', (tester) async {
    final templates = _templates();
    // Image decoding and rasterising are real async engine work: run outside FakeAsync.
    final (assets, photo) = (await tester.runAsync(() async => (await KitAssets.load(), await _fakePhoto())))!;
    final copy = templates.en;
    final vars = resolveKitVars(copy: copy, profile: profile, lists: testLists, sessions: sessions, agenda: agenda, defaultSessionId: templates.defaultSessionId);
    final outDir = Platform.environment['MS27_KIT_OUT'];

    for (final (i, v) in copy.variants.indexed) {
      final spec = KitRenderSpec(
        index: i,
        variantId: v.id,
        kicker: vars.fill(v.kicker),
        headline: vars.fill(v.headline),
        subtitle: vars.fill(v.subtitle),
        gradient: [for (final c in templates.gradientFor(i, v)) colorFromHex(c)],
        accent: colorFromHex(templates.accentFor(i, v)),
        date: copy.date,
        venue: copy.venue,
        name: profile.name,
        role: profile.roleLine,
        photoUrl: profile.photoUrl,
      );
      final image = (await tester.runAsync(() => renderKitImage(spec, assets, photo: i == 2 ? null : photo)))!;
      expect(image.width, 1200);
      expect(image.height, 627);
      if (outDir != null) {
        final png = await tester.runAsync(() => image.toByteData(format: ui.ImageByteFormat.png));
        File('$outDir/kit-${v.id}-en.png').writeAsBytesSync(png!.buffer.asUint8List());
      }
      // Compared at half size: layout regressions still show, files stay small.
      await tester.pumpWidget(Center(child: RawImage(image: image, width: 600, height: 313.5)));
      await expectLater(find.byType(RawImage), matchesGoldenFile('goldens/kit_${v.id}_en.png'));
    }
  });

  /// The footer is `<date>   ·   <venue>`, and in an http build neither comes
  /// from the bundle: both are published in `share_kit_settings` and served as
  /// the `kit` frame on `/share-templates`. Until the app read that frame this
  /// image went out with `"   ·   "` under the accent rule.
  testWidgets('the footer paints the date and venue the server published', (tester) async {
    final templates = KitTemplates.fromShareTemplates(
      const [],
      kit: const {
        'en': {'date': '28 JANUARY 2027', 'venue': 'THE HANGAR, COPENHAGEN AIRPORT'},
        'da': {'date': '28. JANUAR 2027', 'venue': 'THE HANGAR, KØBENHAVNS LUFTHAVN'},
      },
      base: _templates(),
    );
    final (assets, photo) = (await tester.runAsync(() async => (await KitAssets.load(), await _fakePhoto())))!;
    final copy = templates.en;
    final vars = resolveKitVars(copy: copy, profile: profile, lists: testLists, sessions: sessions, agenda: agenda, defaultSessionId: templates.defaultSessionId);
    final v = copy.variants.first;
    final spec = KitRenderSpec(
      index: 0,
      variantId: v.id,
      kicker: vars.fill(v.kicker),
      headline: vars.fill(v.headline),
      subtitle: vars.fill(v.subtitle),
      gradient: [for (final c in templates.gradientFor(0, v)) colorFromHex(c)],
      accent: colorFromHex(templates.accentFor(0, v)),
      date: copy.date,
      venue: copy.venue,
      name: profile.name,
      role: profile.roleLine,
      photoUrl: profile.photoUrl,
    );
    expect(spec.date, '28 JANUARY 2027');
    expect(spec.venue, 'THE HANGAR, COPENHAGEN AIRPORT');

    final image = (await tester.runAsync(() => renderKitImage(spec, assets, photo: photo)))!;
    await tester.pumpWidget(Center(child: RawImage(image: image, width: 600, height: 313.5)));
    await expectLater(find.byType(RawImage), matchesGoldenFile('goldens/kit_classic_en_server_frame.png'));
  });
}
