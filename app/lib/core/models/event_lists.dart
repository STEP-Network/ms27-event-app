import 'package:freezed_annotation/freezed_annotation.dart';

import '../logic/time.dart';

part 'event_lists.freezed.dart';
part 'event_lists.g.dart';

/// A labelled id from the content lists (tracks, interests, groups, work types).
@freezed
abstract class LabelledId with _$LabelledId {
  const factory LabelledId({required String id, required String label}) = _LabelledId;

  factory LabelledId.fromJson(Map<String, Object?> json) => _$LabelledIdFromJson(json);

  /// `{"pm": "Performance & Monetization", ...}` → ordered list.
  static List<LabelledId> listFromPrototypeMap(Map<String, Object?> m) => [
    for (final e in m.entries) LabelledId(id: e.key, label: e.value! as String),
  ];
}

typedef Track = LabelledId;
typedef Interest = LabelledId;
typedef Group = LabelledId;
typedef WorkType = LabelledId;

@freezed
abstract class MeetingLocation with _$MeetingLocation {
  const factory MeetingLocation({required String name, required int tables}) = _MeetingLocation;

  factory MeetingLocation.fromJson(Map<String, Object?> json) => _$MeetingLocationFromJson(json);

  /// `{n, tables}`.
  factory MeetingLocation.fromPrototypeJson(Map<String, Object?> j) =>
      MeetingLocation(name: j['n']! as String, tables: j['tables']! as int);
}

/// Dev clock preset (prototype `CLOCKS`): minutes of day + label.
@freezed
abstract class ClockPreset with _$ClockPreset {
  const factory ClockPreset({required int minutes, required String label}) = _ClockPreset;

  factory ClockPreset.fromJson(Map<String, Object?> json) => _$ClockPresetFromJson(json);

  /// `["09:28", "09:28 morning"]`.
  factory ClockPreset.fromPrototypeJson(List<Object?> j) =>
      ClockPreset(minutes: mins(j[0]! as String), label: j[1]! as String);
}

/// Everything list-shaped the app needs from content, in one document.
@freezed
abstract class EventLists with _$EventLists {
  const EventLists._();

  const factory EventLists({
    @Default(<LabelledId>[]) List<LabelledId> tracks,
    @Default(<LabelledId>[]) List<LabelledId> interests,
    @Default(<LabelledId>[]) List<LabelledId> groups,
    @Default(<LabelledId>[]) List<LabelledId> workTypes,
    @Default(<String>[]) List<String> ratingTags,
    @Default(<int>[]) List<int> meetingSlots,
    @Default(<MeetingLocation>[]) List<MeetingLocation> locations,
    @Default(<ClockPreset>[]) List<ClockPreset> clocks,
  }) = _EventLists;

  factory EventLists.fromJson(Map<String, Object?> json) => _$EventListsFromJson(json);

  String trackName(String? id) => tracks.where((t) => t.id == id).map((t) => t.label).firstOrNull ?? '';
  String interestName(String id) => interests.where((t) => t.id == id).map((t) => t.label).firstOrNull ?? id;
}
