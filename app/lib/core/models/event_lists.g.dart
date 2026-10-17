// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_lists.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LabelledId _$LabelledIdFromJson(Map<String, dynamic> json) =>
    _LabelledId(id: json['id'] as String, label: json['label'] as String);

Map<String, dynamic> _$LabelledIdToJson(_LabelledId instance) =>
    <String, dynamic>{'id': instance.id, 'label': instance.label};

_MeetingLocation _$MeetingLocationFromJson(Map<String, dynamic> json) =>
    _MeetingLocation(
      name: json['name'] as String,
      tables: (json['tables'] as num).toInt(),
      id: json['id'] as String? ?? '',
      shortName: json['shortName'] as String?,
    );

Map<String, dynamic> _$MeetingLocationToJson(_MeetingLocation instance) =>
    <String, dynamic>{
      'name': instance.name,
      'tables': instance.tables,
      'id': instance.id,
      'shortName': instance.shortName,
    };

_ClockPreset _$ClockPresetFromJson(Map<String, dynamic> json) => _ClockPreset(
  minutes: (json['minutes'] as num).toInt(),
  label: json['label'] as String,
);

Map<String, dynamic> _$ClockPresetToJson(_ClockPreset instance) =>
    <String, dynamic>{'minutes': instance.minutes, 'label': instance.label};

_EventLists _$EventListsFromJson(Map<String, dynamic> json) => _EventLists(
  tracks:
      (json['tracks'] as List<dynamic>?)
          ?.map((e) => LabelledId.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LabelledId>[],
  interests:
      (json['interests'] as List<dynamic>?)
          ?.map((e) => LabelledId.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LabelledId>[],
  groups:
      (json['groups'] as List<dynamic>?)
          ?.map((e) => LabelledId.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LabelledId>[],
  workTypes:
      (json['workTypes'] as List<dynamic>?)
          ?.map((e) => LabelledId.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LabelledId>[],
  ratingTags:
      (json['ratingTags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  quickReplies:
      (json['quickReplies'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  meetingSlots:
      (json['meetingSlots'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  locations:
      (json['locations'] as List<dynamic>?)
          ?.map((e) => MeetingLocation.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MeetingLocation>[],
  clocks:
      (json['clocks'] as List<dynamic>?)
          ?.map((e) => ClockPreset.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ClockPreset>[],
);

Map<String, dynamic> _$EventListsToJson(_EventLists instance) =>
    <String, dynamic>{
      'tracks': instance.tracks,
      'interests': instance.interests,
      'groups': instance.groups,
      'workTypes': instance.workTypes,
      'ratingTags': instance.ratingTags,
      'quickReplies': instance.quickReplies,
      'meetingSlots': instance.meetingSlots,
      'locations': instance.locations,
      'clocks': instance.clocks,
    };
