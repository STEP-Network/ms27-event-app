// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Poll _$PollFromJson(Map<String, dynamic> json) => _Poll(
  question: json['question'] as String,
  options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
  votes: (json['votes'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$PollToJson(_Poll instance) => <String, dynamic>{
  'question': instance.question,
  'options': instance.options,
  'votes': instance.votes,
};

_Session _$SessionFromJson(Map<String, dynamic> json) => _Session(
  id: json['id'] as String,
  kind: $enumDecode(_$SessionKindEnumMap, json['kind']),
  title: json['title'] as String,
  who: json['who'] as String,
  startsAt: DateTime.parse(json['startsAt'] as String),
  endsAt: DateTime.parse(json['endsAt'] as String),
  loc: json['loc'] as String,
  interests:
      (json['interests'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  speakerIds:
      (json['speakerIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  description: json['description'] as String? ?? '',
  track: json['track'] as String?,
  room: json['room'] as String?,
  stageName: json['stageName'] as String? ?? '',
  capacity: (json['capacity'] as num?)?.toInt(),
  baseBooked: (json['baseBooked'] as num?)?.toInt(),
  poll: json['poll'] == null
      ? null
      : Poll.fromJson(json['poll'] as Map<String, dynamic>),
  qaEnabled: json['qaEnabled'] as bool? ?? false,
  slidesUrl: json['slidesUrl'] as String?,
  recordingUrl: json['recordingUrl'] as String?,
  materialsReleasedAt: json['materialsReleasedAt'] == null
      ? null
      : DateTime.parse(json['materialsReleasedAt'] as String),
  version: (json['version'] as num?)?.toInt() ?? 0,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$SessionToJson(_Session instance) => <String, dynamic>{
  'id': instance.id,
  'kind': _$SessionKindEnumMap[instance.kind]!,
  'title': instance.title,
  'who': instance.who,
  'startsAt': instance.startsAt.toIso8601String(),
  'endsAt': instance.endsAt.toIso8601String(),
  'loc': instance.loc,
  'interests': instance.interests,
  'speakerIds': instance.speakerIds,
  'description': instance.description,
  'track': instance.track,
  'room': instance.room,
  'stageName': instance.stageName,
  'capacity': instance.capacity,
  'baseBooked': instance.baseBooked,
  'poll': instance.poll,
  'qaEnabled': instance.qaEnabled,
  'slidesUrl': instance.slidesUrl,
  'recordingUrl': instance.recordingUrl,
  'materialsReleasedAt': instance.materialsReleasedAt?.toIso8601String(),
  'version': instance.version,
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

const _$SessionKindEnumMap = {
  SessionKind.main: 'main',
  SessionKind.breakout: 'breakout',
  SessionKind.masterclass: 'masterclass',
  SessionKind.info: 'info',
};
