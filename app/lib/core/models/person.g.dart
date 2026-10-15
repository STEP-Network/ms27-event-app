// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Person _$PersonFromJson(Map<String, dynamic> json) => _Person(
  id: json['id'] as String,
  name: json['name'] as String,
  role: json['role'] as String,
  group: json['group'] as String,
  colorHex: json['colorHex'] as String,
  interests:
      (json['interests'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  busyMinutes:
      (json['busyMinutes'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  photoUrl: json['photoUrl'] as String?,
);

Map<String, dynamic> _$PersonToJson(_Person instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'role': instance.role,
  'group': instance.group,
  'colorHex': instance.colorHex,
  'interests': instance.interests,
  'busyMinutes': instance.busyMinutes,
  'photoUrl': instance.photoUrl,
};
