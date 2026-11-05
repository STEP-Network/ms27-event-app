import 'package:freezed_annotation/freezed_annotation.dart';

import '../clock/event_date.dart';
import '../logic/time.dart';

part 'event_lists.freezed.dart';
part 'event_lists.g.dart';

/// A labelled id from the content lists (tracks, interests, groups, work types).
@freezed
abstract class LabelledId with _$LabelledId {
  const factory LabelledId({required String id, required String label}) = _LabelledId;

  factory LabelledId.fromJson(Map<String, Object?> json) => _$LabelledIdFromJson(json);

  /// `{"pm": "Insights, Growth & Innovation", ...}` → ordered list.
  static List<LabelledId> listFromPrototypeMap(Map<String, Object?> m) => [
    for (final e in m.entries) LabelledId(id: e.key, label: e.value! as String),
  ];

  /// API `ListItem` `{slug, label: {en, da}, sortOrder}` rows, sorted.
  static List<LabelledId> listFromApi(Object? rows, {String locale = 'en'}) {
    final items = [for (final r in (rows as List?) ?? const []) r! as Map<String, Object?>]
      ..sort((a, b) => ((a['sortOrder'] as num?) ?? 0).compareTo((b['sortOrder'] as num?) ?? 0));
    return [for (final r in items) LabelledId(id: r['slug']! as String, label: localized(r['label'], locale))];
  }
}

/// Picks [locale] from an API `{en, da}` object, falling back to `en`, then any value.
String localized(Object? value, String locale) {
  if (value is String) return value;
  if (value is Map) {
    return (value[locale] as String?) ?? (value['en'] as String?) ?? value.values.whereType<String>().firstOrNull ?? '';
  }
  return '';
}

typedef Track = LabelledId;
typedef Interest = LabelledId;
typedef Group = LabelledId;
typedef WorkType = LabelledId;

@freezed
abstract class MeetingLocation with _$MeetingLocation {
  const MeetingLocation._();

  const factory MeetingLocation({
    required String name,
    required int tables,
    @Default('') String id,
    String? shortName,
  }) = _MeetingLocation;

  factory MeetingLocation.fromJson(Map<String, Object?> json) => _$MeetingLocationFromJson(json);

  /// `{n, tables}`; the mock assigns [id] from the list position.
  factory MeetingLocation.fromPrototypeJson(Map<String, Object?> j, {String id = ''}) =>
      MeetingLocation(name: j['n']! as String, tables: j['tables']! as int, id: id);

  /// API `MeetingLocation` `{id, name: {en, da}, shortName, tableCount, floorId, x, y}`.
  factory MeetingLocation.fromApiJson(Map<String, Object?> j, {String locale = 'en'}) => MeetingLocation(
    id: j['id']! as String,
    name: localized(j['name'], locale),
    shortName: j['shortName'] as String?,
    tables: (j['tableCount'] as num?)?.toInt() ?? 0,
  );

  Map<String, Object?> toApiJson() => {
    'id': id,
    'name': {'en': name, 'da': name},
    'shortName': shortName,
    'tableCount': tables,
    'floorId': null,
    'x': null,
    'y': null,
  };

  /// "Meeting lounge A, expo floor" → "Meeting lounge A".
  String get shortLabel => shortName ?? name.split(',').first;
}

/// Dev clock preset (prototype `CLOCKS`): `HH:MM` on the event day + label.
/// Stored as minutes (the cached lists document keeps that shape); [at] is the
/// instant the chip pins the clock to (`24:00` = midnight after the event).
@freezed
abstract class ClockPreset with _$ClockPreset {
  const ClockPreset._();

  const factory ClockPreset({required int minutes, required String label}) = _ClockPreset;

  /// 2027-01-28 `HH:MM` Europe/Copenhagen as an instant.
  DateTime get at => EventDate.at(minutes).toUtc();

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
    @Default(<String>[]) List<String> quickReplies,
    @Default(<int>[]) List<int> meetingSlots,
    @Default(<MeetingLocation>[]) List<MeetingLocation> locations,
    @Default(<ClockPreset>[]) List<ClockPreset> clocks,
  }) = _EventLists;

  factory EventLists.fromJson(Map<String, Object?> json) => _$EventListsFromJson(json);

  /// `GET /lists` merged over [base]: slots, locations and clocks have no
  /// endpoint yet and stay from the seed, and so do the directory groups until
  /// the server publishes its `directory_groups` list.
  factory EventLists.fromApi(Map<String, Object?> json, {EventLists base = const EventLists(), String locale = 'en'}) {
    final published = LabelledId.listFromApi(json['directoryGroups'] ?? json['directory_groups'] ?? json['groups'], locale: locale);
    return base.copyWith(
      interests: LabelledId.listFromApi(json['interests'], locale: locale),
      workTypes: LabelledId.listFromApi(json['companyTypes'], locale: locale),
      groups: published.isEmpty ? base.groups : published,
      ratingTags: [for (final t in LabelledId.listFromApi(json['ratingTags'], locale: locale)) t.label],
      quickReplies: [for (final t in LabelledId.listFromApi(json['quickReplies'], locale: locale)) t.label],
    );
  }

  /// The group id that means "no filter" (`filteredPeople` and the directory
  /// query both treat it that way).
  static const allGroupId = 'all';

  /// Chips for the Meet tab: the published `directory_groups` list when the
  /// server sends one, else the `companyTypes` the directory's own `group`
  /// filter matches on (`accounts.work_type`). An "Everyone" chip is always
  /// first — localised here, never from content — so the row is never empty.
  List<LabelledId> directoryGroups(String everyoneLabel) => [
    LabelledId(id: allGroupId, label: everyoneLabel),
    for (final g in groups.isNotEmpty ? groups : workTypes)
      if (g.id != allGroupId) g,
  ];

  String trackName(String? id) => tracks.where((t) => t.id == id).map((t) => t.label).firstOrNull ?? '';
  String interestName(String id) => interests.where((t) => t.id == id).map((t) => t.label).firstOrNull ?? id;
  String workTypeName(String? id) => workTypes.where((t) => t.id == id).map((t) => t.label).firstOrNull ?? (id ?? '');
}
