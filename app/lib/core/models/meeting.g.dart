// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Meeting _$MeetingFromJson(Map<String, dynamic> json) => _Meeting(
  id: json['id'] as String,
  personId: json['personId'] as String,
  direction: $enumDecode(_$MeetingDirectionEnumMap, json['direction']),
  status: $enumDecode(_$MeetingStatusEnumMap, json['status']),
  startMin: (json['startMin'] as num).toInt(),
  location: json['location'] as String,
  note: json['note'] as String? ?? '',
  tableNo: (json['tableNo'] as num?)?.toInt(),
  locationId: json['locationId'] as String?,
  durationMin: (json['durationMin'] as num?)?.toInt() ?? meetingDurationMinutes,
  unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
  pending: json['pending'] as bool? ?? false,
  otherParty: json['otherParty'] == null
      ? null
      : Person.fromJson(json['otherParty'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MeetingToJson(_Meeting instance) => <String, dynamic>{
  'id': instance.id,
  'personId': instance.personId,
  'direction': _$MeetingDirectionEnumMap[instance.direction]!,
  'status': _$MeetingStatusEnumMap[instance.status]!,
  'startMin': instance.startMin,
  'location': instance.location,
  'note': instance.note,
  'tableNo': instance.tableNo,
  'locationId': instance.locationId,
  'durationMin': instance.durationMin,
  'unreadCount': instance.unreadCount,
  'pending': instance.pending,
  'otherParty': instance.otherParty,
};

const _$MeetingDirectionEnumMap = {
  MeetingDirection.incoming: 'in',
  MeetingDirection.outgoing: 'out',
};

const _$MeetingStatusEnumMap = {
  MeetingStatus.pending: 'pending',
  MeetingStatus.accepted: 'accepted',
  MeetingStatus.declined: 'declined',
  MeetingStatus.cancelled: 'cancelled',
  MeetingStatus.expired: 'expired',
};
