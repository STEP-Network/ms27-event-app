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
  });
}
