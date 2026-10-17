import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/kit/domain/kit_vars.dart';

import '../support/pump_app.dart';

void main() {
  const copy = KitLanguage(
    date: '28 JANUARY 2027',
    venue: 'THE HANGAR, COPENHAGEN',
    variants: [],
    posts: [],
    defaults: {'int': 'THE BIG DEBATE', 'intLower': 'the big debate', 'and': ' and ', 'mainStage': 'Main Stage, Hall A', 'trackStage': '{track} stage', 'masterclass': 'Masterclass, {room}'},
  );
  final sessions = [
    makeSession('m1', '09:00', '09:20', title: 'Welcome'),
    makeSession('m3', '09:40', '10:10', title: 'The big debate'),
    makeSession('b2', '10:30', '11:00', kind: SessionKind.breakout, title: 'Attention economics', track: 'dt'),
    makeSession('l1', '12:30', '13:30', kind: SessionKind.info, title: 'Lunch', who: 'Expo floor'),
    makeSession('mc6', '15:15', '16:15', kind: SessionKind.masterclass, title: 'First-party data', room: 'Charlie'),
  ];

  KitVars vars({Profile profile = const Profile(name: 'Ulrik Kristensen', company: 'STEP Network'), List<AgendaItem> agenda = const []}) =>
      resolveKitVars(copy: copy, profile: profile, lists: testLists, sessions: sessions, agenda: agenda, defaultSessionId: 'm3');

  test('fillTemplate replaces known keys and leaves unknown ones', () {
    expect(fillTemplate('Hi {name} from {company} {nope}', {'name': 'A', 'company': 'B'}), 'Hi A from B {nope}');
  });

  test('interests: first two joined with + (upper) and "and" (lower); fallback copy when none', () {
    final v = vars(profile: const Profile(interests: ['data', 'prog', 'ai']));
    expect(v['int'], 'DATA & MEASUREMENT + PROGRAMMATIC');
    expect(v['intLower'], 'Data & measurement and Programmatic');
    final none = vars();
    expect(none['int'], 'THE BIG DEBATE');
    expect(none['intLower'], 'the big debate');
  });

  test('session: first booked masterclass wins', () {
    final v = vars(agenda: const [AgendaItem(sessionId: 'b2', kind: AgendaKind.added), AgendaItem(sessionId: 'mc6', kind: AgendaKind.booked)]);
    expect(v['sess'], 'First-party data');
    expect(v['sessWhere'], 'Masterclass, Charlie, 15:15');
  });

  test('session: else the first added non-main, non-info session in programme order', () {
    final v = vars(agenda: const [AgendaItem(sessionId: 'l1', kind: AgendaKind.added), AgendaItem(sessionId: 'm1', kind: AgendaKind.added), AgendaItem(sessionId: 'b2', kind: AgendaKind.added)]);
    expect(v['sess'], 'Attention economics');
    expect(v['sessWhere'], 'Data, Tech & Measurement stage, 10:30');
  });

  test('session: else the template default; waitlisted entries do not count', () {
    final v = vars(agenda: const [AgendaItem(sessionId: 'mc6', kind: AgendaKind.waitlisted), AgendaItem(sessionId: 'm1', kind: AgendaKind.added)]);
    expect(v['sess'], 'The big debate');
    expect(v['sessWhere'], 'Main Stage, Hall A, 09:40');
    expect(v.session?.id, 'm3');
  });

  test('name and company come from the profile; empty programme yields empty session vars', () {
    final v = vars();
    expect(v['name'], 'Ulrik Kristensen');
    expect(v['company'], 'STEP Network');
    final empty = resolveKitVars(copy: copy, profile: const Profile(), lists: testLists, sessions: const [], agenda: const []);
    expect(empty['sess'], '');
    expect(empty['sessWhere'], '');
  });
}
