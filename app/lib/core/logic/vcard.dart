/// vCard 3.0 writer for "Export all to contacts" (mirrors the API's
/// `/contacts.vcf`): one card per contact with N, FN, ORG, TITLE, optional
/// EMAIL, https PHOTO and NOTE. Values are escaped per RFC 2426 and CR/LF
/// collapsed so a name can never inject a property.
class VcardContact {
  const VcardContact({required this.name, this.title, this.company, this.email, this.photoUrl, this.note});

  final String name;
  final String? title;
  final String? company;
  final String? email;
  final String? photoUrl;
  final String? note;
}

String vcardEscape(String value) => value
    .replaceAll('\r\n', ' ')
    .replaceAll('\n', ' ')
    .replaceAll('\r', ' ')
    .replaceAll(r'\', r'\\')
    .replaceAll(';', r'\;')
    .replaceAll(',', r'\,');

String buildVcf(Iterable<VcardContact> contacts, {String prodId = '-//STEP Network//Media Summit 27 app//EN'}) {
  final out = StringBuffer();
  for (final c in contacts) {
    final parts = c.name.trim().split(RegExp(r'\s+'));
    final family = parts.length > 1 ? parts.last : '';
    final given = parts.length > 1 ? parts.sublist(0, parts.length - 1).join(' ') : parts.first;
    final lines = <String>[
      'BEGIN:VCARD',
      'VERSION:3.0',
      'PRODID:$prodId',
      'N:${vcardEscape(family)};${vcardEscape(given)};;;',
      'FN:${vcardEscape(c.name)}',
      if (c.company != null && c.company!.isNotEmpty) 'ORG:${vcardEscape(c.company!)}',
      if (c.title != null && c.title!.isNotEmpty) 'TITLE:${vcardEscape(c.title!)}',
      if (c.email != null && c.email!.isNotEmpty) 'EMAIL;TYPE=INTERNET:${vcardEscape(c.email!)}',
      if (c.photoUrl != null && c.photoUrl!.startsWith('https://')) 'PHOTO;VALUE=URI:${vcardEscape(c.photoUrl!)}',
      if (c.note != null && c.note!.isNotEmpty) 'NOTE:${vcardEscape(c.note!)}',
      'END:VCARD',
    ];
    out.write(lines.join('\r\n'));
    out.write('\r\n');
  }
  return out.toString();
}
