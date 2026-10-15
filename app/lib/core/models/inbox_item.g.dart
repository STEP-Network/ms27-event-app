// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inbox_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InboxItem _$InboxItemFromJson(Map<String, dynamic> json) => _InboxItem(
  id: json['id'] as String,
  kind: $enumDecode(_$InboxKindEnumMap, json['kind']),
  title: json['title'] as String,
  body: json['body'] as String,
  atLabel: json['atLabel'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  read: json['read'] as bool? ?? false,
  sessionId: json['sessionId'] as String?,
  personId: json['personId'] as String?,
  sponsor: json['sponsor'] as String?,
  deepLink: json['deepLink'] as String?,
);

Map<String, dynamic> _$InboxItemToJson(_InboxItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$InboxKindEnumMap[instance.kind]!,
      'title': instance.title,
      'body': instance.body,
      'atLabel': instance.atLabel,
      'createdAt': instance.createdAt.toIso8601String(),
      'read': instance.read,
      'sessionId': instance.sessionId,
      'personId': instance.personId,
      'sponsor': instance.sponsor,
      'deepLink': instance.deepLink,
    };

const _$InboxKindEnumMap = {
  InboxKind.organiser: 'org',
  InboxKind.critical: 'crit',
  InboxKind.seat: 'seat',
  InboxKind.accepted: 'ok',
  InboxKind.reminder: 'remind',
  InboxKind.rate: 'rate',
  InboxKind.lead: 'lead',
  InboxKind.chat: 'chat',
  InboxKind.request: 'req',
  InboxKind.sponsored: 'spon',
  InboxKind.stamp: 'stamp',
  InboxKind.award: 'dma',
};
