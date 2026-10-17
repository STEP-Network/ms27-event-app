import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/deeplinks/payload_router.dart';

void main() {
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
}
