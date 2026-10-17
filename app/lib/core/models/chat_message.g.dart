// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => _ChatMessage(
  id: json['id'] as String,
  meetingId: json['meetingId'] as String,
  fromMe: json['fromMe'] as bool,
  body: json['body'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  kind: json['kind'] as String? ?? 'text',
  readAt: json['readAt'] == null
      ? null
      : DateTime.parse(json['readAt'] as String),
  pending: json['pending'] as bool? ?? false,
);

Map<String, dynamic> _$ChatMessageToJson(_ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'meetingId': instance.meetingId,
      'fromMe': instance.fromMe,
      'body': instance.body,
      'createdAt': instance.createdAt.toIso8601String(),
      'kind': instance.kind,
      'readAt': instance.readAt?.toIso8601String(),
      'pending': instance.pending,
    };
