import '../clock/event_date.dart';
import '../data/social_apis.dart';
import '../models/models.dart';
import 'clash.dart';
import 'day_items.dart';

/// State of a suggested slot in the request sheet (prototype `state(s)`).
enum SlotState { free, busyForMe, busyForThem }

/// Who is busy at [startMin] for a [durationMin] meeting: my day first (sessions
/// + accepted meetings, excluding the meeting being re-proposed), then their
/// busy starts (each a 30-minute block). Slots are minutes of the event day
/// (the meeting window is defined that way); My day items are absolute.
SlotState slotStateFor({
  required int startMin,
  required List<DayItem> dayItems,
  required List<int> theirBusy,
  String? exceptId,
  int durationMin = meetingDurationMinutes,
}) {
  final end = startMin + durationMin;
  if (dayOverlaps(dayItems, EventDate.at(startMin), EventDate.at(end), exceptId: exceptId).isNotEmpty) return SlotState.busyForMe;
  if (theirBusy.any((b) => overlapsMinutes(startMin, end, b, b + meetingDurationMinutes))) return SlotState.busyForThem;
  return SlotState.free;
}

/// Suggested slots with their states: the server's answer when there is one,
/// else computed locally from the content slots and the person's busy list.
List<SlotAvailability> slotsFor({
  required List<int> suggested,
  required List<DayItem> dayItems,
  required List<int> theirBusy,
  String? exceptId,
  MeetingAvailability? server,
}) {
  if (server != null && server.slots.isNotEmpty) return server.slots;
  return [
    for (final s in suggested)
      switch (slotStateFor(startMin: s, dayItems: dayItems, theirBusy: theirBusy, exceptId: exceptId)) {
        SlotState.free => SlotAvailability(startMin: s, busyForMe: false, busyForThem: false),
        SlotState.busyForMe => SlotAvailability(startMin: s, busyForMe: true, busyForThem: false),
        SlotState.busyForThem => SlotAvailability(startMin: s, busyForMe: false, busyForThem: true),
      },
  ];
}

/// Why a typed time cannot be sent (hard) or deserves a warning (soft).
enum CustomTimeIssue { outsideWindow, offStep, overlapsMyDay, theyLookBusy }

class CustomTimeCheck {
  const CustomTimeCheck({this.error, this.warning, this.hit});

  final CustomTimeIssue? error;
  final CustomTimeIssue? warning;

  /// The day item the time overlaps (for the warning text).
  final DayItem? hit;

  bool get canSend => error == null;
}

/// Validates an "Other time" (prototype `check()`): outside `meetingHours` →
/// error; overlaps your day → soft warning naming the item; else their busy
/// block within ±30 min → soft warning. [stepMin] = 0 skips the step check.
CustomTimeCheck checkCustomTime({
  required int startMin,
  required int fromMin,
  required int toMin,
  required List<DayItem> dayItems,
  required List<int> theirBusy,
  int stepMin = 0,
  String? exceptId,
  int durationMin = meetingDurationMinutes,
}) {
  if (startMin < fromMin || startMin > toMin) return const CustomTimeCheck(error: CustomTimeIssue.outsideWindow);
  if (stepMin > 0 && (startMin - fromMin) % stepMin != 0) return const CustomTimeCheck(error: CustomTimeIssue.offStep);
  final end = startMin + durationMin;
  final hits = dayOverlaps(dayItems, EventDate.at(startMin), EventDate.at(end), exceptId: exceptId);
  if (hits.isNotEmpty) return CustomTimeCheck(warning: CustomTimeIssue.overlapsMyDay, hit: hits.first);
  if (theirBusy.any((b) => startMin < b + meetingDurationMinutes && b < end)) return const CustomTimeCheck(warning: CustomTimeIssue.theyLookBusy);
  return const CustomTimeCheck();
}

/// Keeps [currentId] when it still has a free table, otherwise the first
/// location that does (prototype `refreshLoc`); null when everything is full.
String? pickLocation(List<MeetingLocation> locations, Map<String, int>? freeTables, String? currentId) {
  bool free(MeetingLocation l) => freeTables == null || (freeTables[l.id] ?? l.tables) > 0;
  final current = locations.where((l) => l.id == currentId).firstOrNull;
  if (current != null && free(current)) return current.id;
  return locations.where(free).firstOrNull?.id;
}
