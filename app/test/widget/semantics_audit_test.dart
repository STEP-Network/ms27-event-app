import 'dart:ui' show Tristate;

import 'package:flutter/rendering.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/current_location.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/storage/prefs.dart';
import 'package:ms27_app/features/agenda/presentation/my_day_screen.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/meet/presentation/meet_screen.dart';
import 'package:ms27_app/features/more/presentation/settings_account.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/program/presentation/program_screen.dart';
import 'package:ms27_app/features/program/presentation/session_screen.dart';
import 'package:ms27_app/features/safety/presentation/blocked_screen.dart';
import 'package:ms27_app/features/ticket/presentation/ticket_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../support/pump_app.dart';

/// Screen-reader audit: on every main screen, each semantics node that accepts a
/// tap must carry an accessible name (label, value, hint or tooltip, or the text
/// of its non-interactive children), and the selectable controls (segments,
/// chips, tabs) must expose a selected state.
void main() {
  final sessions = [
    makeSession('m1', '09:00', '09:30', title: 'Welcome to Media Summit', who: 'Hosts'),
    makeSession('m3', '09:40', '10:10', title: 'Attention is the new currency', who: 'Karen Nelson-Field', interests: ['data']),
    makeSession('b2', '10:30', '11:00', kind: SessionKind.breakout, title: 'Retail media', track: 'pm', interests: ['retail']),
    makeSession('mc2', '11:15', '12:15', kind: SessionKind.masterclass, title: 'Attention metrics in practice', room: 'Charlie', capacity: 49, base: 37),
  ];
  const agenda = [AgendaItem(sessionId: 'm1', kind: AgendaKind.added), AgendaItem(sessionId: 'm3', kind: AgendaKind.added)];
  const session = AuthSession(accountId: 'acc', email: 'maria@stepnetwork.dk', qrPayload: 'MS27|04817|MOCK', ticketType: 'Summit pass');

  List<Override> common({List<AgendaItem> items = agenda}) => [
    ...screenOverrides(
      sessions: sessions,
      agenda: items,
      availability: {'mc2': const MasterclassAvailability(sessionId: 'mc2', capacity: 49, bookedByOthers: 37)},
      people: testPeople,
      profile: const Profile(name: 'Ulrik Kristensen', company: 'STEP Network', onboarded: true, interests: ['data']),
      // So the Blocked people screen has a row — and therefore an Unblock
      // button — for the audit to look at.
      blocked: [BlockedPerson(accountId: 'p1', name: 'Mette Holm', company: 'DR', blockedAt: DateTime(2027))],
    ),
    authSessionProvider.overrideWith((_) => Stream.value(session)),
    currentLocationProvider.overrideWith(_ProgramLocation.new),
    packageInfoProvider.overrideWith((_) async => PackageInfo(appName: 'ms27', packageName: 'dk.stepnetwork.ms27_app', version: '1.0.0', buildNumber: '1')),
  ];

  final screens = <String, Widget Function()>{
    'Program': () => const ProgramScreen(),
    'Session': () => const SessionScreen(id: 'mc2'),
    'My day': () => const MyDayScreen(),
    'Ticket': () => const TicketScreen(),
    'Meet': () => const MeetScreen(),
    'Settings': () => const SettingsScreen(),
    'Blocked people': () => const BlockedScreen(),
  };

  late SharedPreferences prefs;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  for (final entry in screens.entries) {
    testWidgets('${entry.key}: every tappable node has an accessible name', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpScreen(tester, entry.value(), overrides: [...common(), prefsProvider.overrideWithValue(prefs)]);
      await tester.pump(const Duration(milliseconds: 300));
      final root = tester.binding.renderViews.single.owner!.semanticsOwner!.rootSemanticsNode!;
      final unnamed = <String>[];
      var tappables = 0;
      var selectable = 0;
      void visit(SemanticsNode node) {
        final d = node.getSemanticsData();
        if (d.flagsCollection.isSelected != Tristate.none) selectable++;
        if (d.hasAction(SemanticsAction.tap) && !d.flagsCollection.isHidden) {
          tappables++;
          var name = [d.label, d.value, d.hint, d.tooltip].where((s) => s.trim().isNotEmpty).join(' ');
          if (name.isEmpty) name = _childText(node);
          if (name.trim().isEmpty) unnamed.add('node ${node.id} at ${node.rect} (${d.actions})');
        }
        node.visitChildren((c) {
          visit(c);
          return true;
        });
      }

      visit(root);
      expect(tappables, greaterThan(0), reason: 'the audit found nothing to tap, the screen did not render');
      expect(unnamed, isEmpty, reason: 'tappable nodes without a name on ${entry.key}:\n${unnamed.join('\n')}');
      if (entry.key == 'Program' || entry.key == 'Settings' || entry.key == 'Meet') {
        expect(selectable, greaterThan(0), reason: 'segments / chips on ${entry.key} must expose a selected state');
      }
      handle.dispose();
    });
  }
}

/// Text of a node's descendants that are not themselves tappable (a card whose
/// only name is the title it contains).
String _childText(SemanticsNode node) {
  final parts = <String>[];
  node.visitChildren((c) {
    final d = c.getSemanticsData();
    if (!d.hasAction(SemanticsAction.tap)) {
      if (d.label.trim().isNotEmpty) parts.add(d.label);
      parts.add(_childText(c));
    }
    return true;
  });
  return parts.join(' ');
}

class _ProgramLocation extends CurrentLocation {
  @override
  String build() => '/program';
}
