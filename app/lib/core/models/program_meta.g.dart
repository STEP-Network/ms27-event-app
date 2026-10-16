// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StageInfo _$StageInfoFromJson(Map<String, dynamic> json) => _StageInfo(
  id: json['id'] as String,
  slug: json['slug'] as String,
  name: json['name'] as String,
  kind: json['kind'] as String,
  colour: json['colour'] as String?,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$StageInfoToJson(_StageInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name': instance.name,
      'kind': instance.kind,
      'colour': instance.colour,
      'sortOrder': instance.sortOrder,
    };

_SpeakerInfo _$SpeakerInfoFromJson(Map<String, dynamic> json) => _SpeakerInfo(
  id: json['id'] as String,
  name: json['name'] as String,
  title: json['title'] as String? ?? '',
  company: json['company'] as String? ?? '',
  photoUrl: json['photoUrl'] as String?,
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$SpeakerInfoToJson(_SpeakerInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'title': instance.title,
      'company': instance.company,
      'photoUrl': instance.photoUrl,
      'bio': instance.bio,
    };
