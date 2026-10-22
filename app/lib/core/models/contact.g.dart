// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Contact _$ContactFromJson(Map<String, dynamic> json) => _Contact(
  person: Person.fromJson(json['person'] as Map<String, dynamic>),
  metAt: DateTime.parse(json['metAt'] as String),
  source: json['source'] as String? ?? 'scan',
  note: json['note'] as String?,
  pending: json['pending'] as bool? ?? false,
);

Map<String, dynamic> _$ContactToJson(_Contact instance) => <String, dynamic>{
  'person': instance.person,
  'metAt': instance.metAt.toIso8601String(),
  'source': instance.source,
  'note': instance.note,
  'pending': instance.pending,
};

_Recommendation _$RecommendationFromJson(Map<String, dynamic> json) =>
    _Recommendation(
      personId: json['personId'] as String,
      sharedInterests:
          (json['sharedInterests'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      sharedSessions: (json['sharedSessions'] as num?)?.toInt() ?? 0,
      complementaryWorkType: json['complementaryWorkType'] as String?,
      score: (json['score'] as num?)?.toInt() ?? 0,
      person: json['person'] == null
          ? null
          : Person.fromJson(json['person'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecommendationToJson(_Recommendation instance) =>
    <String, dynamic>{
      'personId': instance.personId,
      'sharedInterests': instance.sharedInterests,
      'sharedSessions': instance.sharedSessions,
      'complementaryWorkType': instance.complementaryWorkType,
      'score': instance.score,
      'person': instance.person,
    };
