/// Minutes-of-day helpers (prototype `mins` / `addM`). The event is a single day, so
/// the programme is modelled in minutes from midnight Europe/Copenhagen; `24:00`
/// (1440) is "after the event".
library;

const int minutesPerDay = 24 * 60;

/// `"09:28"` → 568. Accepts `"24:00"` → 1440.
int mins(String hhmm) {
  final parts = hhmm.split(':');
  if (parts.length != 2) throw FormatException('Expected HH:MM', hhmm);
  return int.parse(parts[0]) * 60 + int.parse(parts[1]);
}

/// 568 → `"09:28"`. Values ≥ 1440 wrap to 24:xx so the prototype's "24:00" survives.
String hhmm(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
}

/// `addM("12:30", 30)` → `"13:00"`.
String addM(String hhmmValue, int delta) => hhmm(mins(hhmmValue) + delta);

/// `"09:40"–"10:10"` style range label.
String rangeLabel(int startMin, int endMin) => '${hhmm(startMin)}–${hhmm(endMin)}';
