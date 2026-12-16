import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/shell.dart';

void main() {
  group('partner strip visibility', () {
    test('shown on tab roots except Ticket', () {
      for (final p in ['/program', '/day', '/meet', '/more']) {
        expect(stripVisibleFor(p), isTrue, reason: p);
      }
      expect(stripVisibleFor('/ticket'), isFalse);
    });

    test('shown on inbox, info, met, settings, profile', () {
      for (final p in ['/more/inbox', '/program/inbox', '/ticket/info', '/more/met', '/more/settings', '/more/profile']) {
        expect(stripVisibleFor(p), isTrue, reason: p);
      }
    });

    test('hidden on detail, map, partners, kit and outside the shell', () {
      for (final p in ['/program/session/m3', '/meet/person/p2', '/meet/chat/p2', '/program/map?loc=main', '/more/partners', '/more/kit', '/onboard', '/setup', '/dev/gallery']) {
        expect(stripVisibleFor(p), isFalse, reason: p);
      }
    });

    test('the flag can take it down everywhere, without a release', () {
      // The emergency brake: a sponsor pulls out on the morning, or a logo is
      // wrong, and the organiser switches `strip` off in the portal.
      for (final p in ['/program', '/day', '/meet', '/more', '/more/inbox']) {
        expect(stripShown(location: p, stripEnabled: true), isTrue, reason: p);
        expect(stripShown(location: p, stripEnabled: false), isFalse, reason: p);
      }
      // And it never puts the strip somewhere the route rule says it does not belong.
      expect(stripShown(location: '/ticket', stripEnabled: true), isFalse);
      expect(stripShown(location: '/program/session/m3', stripEnabled: true), isFalse);
    });
  });
}
