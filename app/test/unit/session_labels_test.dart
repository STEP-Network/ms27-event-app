import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/app_localizations.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/program/presentation/session_labels.dart';

import '../support/pump_app.dart';

/// Stage names are the organiser's to change. They used to be compiled in —
/// "Main Stage", "Main Stage, Hall A", "{room}, 1st floor" — so renaming a
/// stage in the admin reached every screen except the app. The published stage
/// record now wins; the ARB strings are only the fallback for a programme that
/// has none (the bundled fixtures, an older API).
void main() {
  setUpAll(ensureTimeZones);

  final en = lookupAppLocalizations(const Locale('en'));
  final da = lookupAppLocalizations(const Locale('da'));
  const lists = EventLists(tracks: [LabelledId(id: 'pm', label: 'Insights, Growth & Innovation')]);

  test('a main-stage session shows the stage the organiser published', () {
    final s = makeSession('m1', '09:00', '09:30').copyWith(stageName: 'The Hangar Stage');
    expect(s.kindLabel(en, lists), 'The Hangar Stage');
    expect(s.heroChipLabel(en, lists), 'The Hangar Stage');
    expect(s.placeLabel(en, lists), 'The Hangar Stage');
    expect(s.placeLabel(da, lists), 'The Hangar Stage', reason: 'a stage name is not translated chrome');
  });

  test('without a stage record the shipped strings still stand in', () {
    final s = makeSession('m1', '09:00', '09:30');
    expect(s.kindLabel(en, lists), 'Main Stage');
    expect(s.placeLabel(en, lists), 'Main Stage, Hall A');
  });

  test('a breakout prefers the stage name over the track list', () {
    final s = makeSession('b5', '14:30', '15:00', kind: SessionKind.breakout, track: 'pm');
    expect(s.placeLabel(en, lists), 'Insights, Growth & Innovation stage');
    final named = s.copyWith(stageName: 'Stage 2');
    expect(named.kindLabel(en, lists), 'Stage 2');
    expect(named.placeLabel(en, lists), 'Stage 2');
  });

  test('a masterclass place is its room, without the invented floor', () {
    final s = makeSession('mc6', '13:00', '14:00', kind: SessionKind.masterclass, room: 'Viper');
    expect(s.placeLabel(en, lists), 'Viper, 1st floor', reason: 'no stage record: the shipped phrase');
    final named = s.copyWith(stageName: 'Masterclass');
    expect(named.placeLabel(en, lists), 'Viper');
    expect(named.heroChipLabel(en, lists), 'Masterclass');
    expect(named.copyWith(room: '').placeLabel(en, lists), 'Masterclass', reason: 'no room: the stage itself');
  });

  test('a break keeps its who line as its place', () {
    final s = makeSession('i1', '12:00', '13:00', kind: SessionKind.info, who: 'Hosts').copyWith(stageName: 'Break');
    expect(s.placeLabel(en, lists), 'Hosts');
    expect(s.kindLabel(en, lists), 'Break');
  });

  test('a blank stage name counts as no stage record', () {
    final s = makeSession('m1', '09:00', '09:30').copyWith(stageName: '   ');
    expect(s.placeLabel(en, lists), 'Main Stage, Hall A');
  });
}
