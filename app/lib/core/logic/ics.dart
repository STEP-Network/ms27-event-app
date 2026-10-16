/// Minimal iCalendar (RFC 5545) writer for "Add to calendar" on My day. Pure
/// Dart so the output is unit-tested byte for byte; times are written in UTC.
class IcsEvent {
  const IcsEvent({
    required this.uid,
    required this.start,
    required this.end,
    required this.summary,
    this.location = '',
    this.description = '',
  });

  final String uid;
  final DateTime start;
  final DateTime end;
  final String summary;
  final String location;
  final String description;
}

String buildIcs({
  required Iterable<IcsEvent> events,
  required String calendarName,
  required DateTime stamp,
  String prodId = '-//STEP Network//Media Summit 27 app//EN',
}) {
  final lines = <String>[
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:$prodId',
    'CALSCALE:GREGORIAN',
    'METHOD:PUBLISH',
    'X-WR-CALNAME:${icsEscape(calendarName)}',
  ];
  for (final e in events) {
    lines.addAll([
      'BEGIN:VEVENT',
      'UID:${e.uid}',
      'DTSTAMP:${icsUtc(stamp)}',
      'DTSTART:${icsUtc(e.start)}',
      'DTEND:${icsUtc(e.end)}',
      'SUMMARY:${icsEscape(e.summary)}',
      if (e.location.isNotEmpty) 'LOCATION:${icsEscape(e.location)}',
      if (e.description.isNotEmpty) 'DESCRIPTION:${icsEscape(e.description)}',
      'END:VEVENT',
    ]);
  }
  lines.add('END:VCALENDAR');
  return '${lines.map(icsFold).join('\r\n')}\r\n';
}

/// `20270128T083000Z`.
String icsUtc(DateTime t) {
  final u = t.toUtc();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${u.year}${two(u.month)}${two(u.day)}T${two(u.hour)}${two(u.minute)}${two(u.second)}Z';
}

/// Backslash, semicolon, comma and newlines are escaped in text values.
String icsEscape(String text) =>
    text.replaceAll(r'\', r'\\').replaceAll(';', r'\;').replaceAll(',', r'\,').replaceAll('\r\n', r'\n').replaceAll('\n', r'\n');

/// Content lines longer than 75 octets continue on the next line after a space.
String icsFold(String line) {
  final bytes = line.codeUnits;
  if (bytes.length <= 75) return line;
  final out = StringBuffer();
  var i = 0;
  var first = true;
  while (i < line.length) {
    final limit = first ? 75 : 74;
    final end = (i + limit).clamp(0, line.length);
    out.write(first ? line.substring(i, end) : '\r\n ${line.substring(i, end)}');
    i = end;
    first = false;
  }
  return out.toString();
}
