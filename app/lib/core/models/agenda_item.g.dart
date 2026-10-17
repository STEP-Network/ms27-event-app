// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agenda_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgendaItem _$AgendaItemFromJson(Map<String, dynamic> json) => _AgendaItem(
  sessionId: json['sessionId'] as String,
  kind: $enumDecode(_$AgendaKindEnumMap, json['kind']),
  pending: json['pending'] as bool? ?? false,
  waitlistPosition: (json['waitlistPosition'] as num?)?.toInt(),
);

Map<String, dynamic> _$AgendaItemToJson(_AgendaItem instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'kind': _$AgendaKindEnumMap[instance.kind]!,
      'pending': instance.pending,
      'waitlistPosition': instance.waitlistPosition,
    };

const _$AgendaKindEnumMap = {
  AgendaKind.added: 'added',
  AgendaKind.booked: 'booked',
  AgendaKind.waitlisted: 'waitlisted',
};

_MasterclassAvailability _$MasterclassAvailabilityFromJson(
  Map<String, dynamic> json,
) => _MasterclassAvailability(
  sessionId: json['sessionId'] as String,
  capacity: (json['capacity'] as num).toInt(),
  bookedByOthers: (json['bookedByOthers'] as num).toInt(),
  waitlistCount: (json['waitlistCount'] as num?)?.toInt() ?? 0,
  waitlistEnabled: json['waitlistEnabled'] as bool? ?? true,
  myStatus: json['myStatus'] as String?,
);

Map<String, dynamic> _$MasterclassAvailabilityToJson(
  _MasterclassAvailability instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'capacity': instance.capacity,
  'bookedByOthers': instance.bookedByOthers,
  'waitlistCount': instance.waitlistCount,
  'waitlistEnabled': instance.waitlistEnabled,
  'myStatus': instance.myStatus,
};
