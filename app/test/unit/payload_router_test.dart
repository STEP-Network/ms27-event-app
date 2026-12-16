import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/router.dart';
import 'package:ms27_app/core/deeplinks/payload_router.dart';

void main() {
  group('the chat cut (spec §11, cut order #2)', () {
    test('closes every branch that carries chat, and only chat', () {
      for (final path in ['/meet/chat/p4', '/day/chat/p4']) {
        expect(chatRouteBlocked(Uri.parse(path), chatEnabled: false), isTrue, reason: path);
        expect(chatRouteBlocked(Uri.parse(path), chatEnabled: true), isFalse, reason: path);
      }
      // A push payload and a deep link land on the same paths, so one rule covers them.
      expect(chatRouteBlocked(Uri.parse(PayloadRouter.resolveLink('ms27://meet/chat/p4')!), chatEnabled: false), isTrue);
    });

    test('leaves everything else alone', () {
      for (final path in ['/meet', '/meet/person/p4', '/meet/met', '/program', '/day', '/more/settings', '/more/inbox', '/chat']) {
        expect(chatRouteBlocked(Uri.parse(path), chatEnabled: false), isFalse, reason: path);
      }
    });
  });

  test('maps the documented links to in-app routes', () {
    expect(PayloadRouter.resolveLink('ms27://program/session/m3'), '/program/session/m3');
    expect(PayloadRouter.resolveLink('ms27://meet/person/p2'), '/meet/person/p2');
    expect(PayloadRouter.resolveLink('ms27://more/map?loc=Charlie'), '/more/map?loc=Charlie');
    expect(PayloadRouter.resolveLink('ms27://more/map'), '/more/map');
    expect(PayloadRouter.resolveLink('ms27://more/inbox'), '/more/inbox');
    expect(PayloadRouter.resolveLink('ms27://ticket'), '/ticket');
    expect(PayloadRouter.resolveLink('ms27:///day/session/8f1c-uuid'), '/day/session/8f1c-uuid');
    expect(PayloadRouter.resolveLink('ms27://meet/chat/p4'), '/meet/chat/p4');
    expect(PayloadRouter.resolveLink('ms27://more/settings'), '/more/settings');
    expect(PayloadRouter.resolveLink('ms27://more/met'), '/more/met');
    expect(PayloadRouter.resolveLink('ms27://meet/met'), '/meet/met');
  });

  test('reads contact codes from the QR link or the bare code, nothing else', () {
    expect(PayloadRouter.contactCode('ms27://c/ABCDEFGHJK'), 'ABCDEFGHJK');
    expect(PayloadRouter.contactCode(' codeab '), 'CODEAB');
    expect(PayloadRouter.contactCode('MS27|04817|MOCKMOCKMOCKMOCK'), isNull);
    expect(PayloadRouter.contactCode('ms27://meet/person/p2'), isNull);
    expect(PayloadRouter.contactCode('ABC'), isNull);
    expect(PayloadRouter.contactCode('ABCDE1'), isNull);
    expect(PayloadRouter.contactLink('CODEAB'), 'ms27://c/CODEAB');
    expect(PayloadRouter.resolveLink('ms27://c/CODEAB'), isNull);
  });

  test('rejects other schemes, unknown shapes and unsafe ids', () {
    expect(PayloadRouter.resolveLink('https://mediasummit.io/program/session/m3'), isNull);
    expect(PayloadRouter.resolveLink('ms27://settings'), isNull);
    expect(PayloadRouter.resolveLink('ms27://program/session'), isNull);
    expect(PayloadRouter.resolveLink('ms27://program/session/../x'), isNull);
    expect(PayloadRouter.resolveLink('ms27://program/session/a/b'), isNull);
    expect(PayloadRouter.resolveLink('ms27://more/map?loc=<script>'), '/more/map');
    expect(PayloadRouter.resolveLink('not a url at all ://'), isNull);
    expect(PayloadRouter.resolveLink(''), isNull);
  });

  test('builds the links the reminders and pushes use', () {
    expect(PayloadRouter.mapLink('Main Stage'), 'ms27://more/map?loc=Main+Stage');
    expect(PayloadRouter.resolveLink(PayloadRouter.mapLink('Main Stage')), '/more/map?loc=Main+Stage');
    expect(PayloadRouter.resolveLink(PayloadRouter.sessionLink('mc6')), '/program/session/mc6');
  });

  group('a stand asking for her details (2026-12-16)', () {
    test('routes to the request list, carrying the lead id', () {
      expect(
        PayloadRouter.resolveLink('ms27://more/requests?lead=abc123'),
        '/more/requests?lead=abc123',
      );
    });

    test('without an id it still lands on the list', () {
      // Which is the right place when the request has already been answered
      // on another device: the sheet would be a dead end, the list is not.
      expect(PayloadRouter.resolveLink('ms27://more/requests'), '/more/requests');
    });

    test('a junk id is dropped rather than passed through', () {
      expect(PayloadRouter.resolveLink('ms27://more/requests?lead=../../x'), '/more/requests');
    });

    test('the link builder and the parser agree', () {
      expect(PayloadRouter.resolveLink(PayloadRouter.leadRequestLink('lead-7')), '/more/requests?lead=lead-7');
    });

    test('the old shape the server first sent resolves to nothing', () {
      // `ms27://leads/<id>` is outside the grammar — which is how the first
      // version of this notification ended up pointing at Settings.
      expect(PayloadRouter.resolveLink('ms27://leads/abc123'), isNull);
    });
  });
}
