import '../clock/event_date.dart';
import 'day_items.dart';

/// One local notification to schedule: id is a stable hash of the day item id,
/// so rescheduling after a change replaces instead of duplicating.
class ReminderPlan {
  const ReminderPlan({required this.id, required this.itemId, required this.at, required this.title, required this.body, required this.payload});

  final int id;
  final String itemId;
  final DateTime at;
  final String title;
  final String body;
  final String payload;
}

/// FNV-1a over the item id, folded to a positive 31-bit int (what both
/// notification platforms accept). Stable across launches and platforms.
int reminderId(String itemId) {
  var hash = 0x811C9DC5;
  for (final unit in itemId.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xFFFFFFFF;
  }
  return hash & 0x7FFFFFFF;
}

/// Reminders for every day item starting after [now] (fire at start − [lead]).
/// Empty when reminders are off.
List<ReminderPlan> planReminders({
  required List<DayItem> items,
  required DateTime now,
  required bool enabled,
  required Duration lead,
  required String Function(DayItem item) title,
  required String Function(DayItem item) body,
  required String Function(DayItem item) payload,
}) {
  if (!enabled) return const [];
  return [
    for (final item in items)
      if (EventDate.at(item.startMin).subtract(lead).isAfter(now))
        ReminderPlan(
          id: reminderId(item.id),
          itemId: item.id,
          at: EventDate.at(item.startMin).subtract(lead),
          title: title(item),
          body: body(item),
          payload: payload(item),
        ),
  ];
}

/// What to cancel and what to (re)schedule to move from [current] (id → fire
/// time) to [desired]. Unchanged reminders are left alone.
({List<int> cancel, List<ReminderPlan> schedule}) diffReminders(Map<int, DateTime> current, List<ReminderPlan> desired) {
  final wanted = {for (final p in desired) p.id: p};
  return (
    cancel: [for (final e in current.entries) if (!wanted.containsKey(e.key) || !wanted[e.key]!.at.isAtSameMomentAs(e.value)) e.key],
    schedule: [for (final p in desired) if (current[p.id] == null || !current[p.id]!.isAtSameMomentAs(p.at)) p],
  );
}
