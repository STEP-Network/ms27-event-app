import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/vcard.dart';

void main() {
  test('one card per contact with N/FN/ORG/TITLE/EMAIL, CRLF line ends', () {
    final out = buildVcf(const [
      VcardContact(name: 'Mette Holm', title: 'Head of Media', company: 'Carat', email: 'mette@carat.example'),
      VcardContact(name: 'Cher'),
    ]);
    expect(out.split('BEGIN:VCARD').length - 1, 2);
    expect(out, contains('N:Holm;Mette;;;\r\nFN:Mette Holm\r\nORG:Carat\r\nTITLE:Head of Media\r\nEMAIL;TYPE=INTERNET:mette@carat.example\r\n'));
    expect(out, contains('N:;Cher;;;'));
    expect(out, isNot(contains('EMAIL;TYPE=INTERNET:\r\n')));
    expect(out.endsWith('END:VCARD\r\n'), isTrue);
  });

  test('escapes separators and collapses line breaks so a name cannot inject a property', () {
    final out = buildVcf(const [VcardContact(name: 'Evil; Inc,\r\nEMAIL:x@y.z', company: 'A\\B')]);
    expect(out, contains(r'FN:Evil\; Inc\, EMAIL:x@y.z'));
    expect(out, contains(r'ORG:A\\B'));
    expect(RegExp(r'^EMAIL', multiLine: true).hasMatch(out), isFalse);
    expect(out, isNot(contains('PHOTO')));
  });

  test('photo only when https', () {
    expect(buildVcf(const [VcardContact(name: 'A', photoUrl: 'https://x/y.jpg')]), contains('PHOTO;VALUE=URI:https://x/y.jpg'));
    expect(buildVcf(const [VcardContact(name: 'A', photoUrl: 'file:///tmp/y.jpg')]), isNot(contains('PHOTO')));
  });
}
