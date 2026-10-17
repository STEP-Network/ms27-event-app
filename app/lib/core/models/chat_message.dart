import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message.freezed.dart';
part 'chat_message.g.dart';

/// One chat line inside an accepted meeting (API `MeetingMessage`). [pending]
/// while the send sits in the outbox.
@freezed
abstract class ChatMessage with _$ChatMessage {
  const ChatMessage._();

  const factory ChatMessage({
    required String id,
    required String meetingId,
    required bool fromMe,
    required String body,
    required DateTime createdAt,
    @Default('text') String kind,
    DateTime? readAt,
    @Default(false) bool pending,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, Object?> json) => _$ChatMessageFromJson(json);

  /// `{id, meetingId, senderId, kind, body, createdAt, readAt}`; [myAccountId]
  /// decides which side of the screen it lands on.
  factory ChatMessage.fromApiJson(Map<String, Object?> j, {required String myAccountId}) => ChatMessage(
    id: j['id']! as String,
    meetingId: j['meetingId']! as String,
    fromMe: j['senderId'] == myAccountId,
    body: (j['body'] as String?) ?? '',
    kind: (j['kind'] as String?) ?? 'text',
    createdAt: DateTime.tryParse((j['createdAt'] as String?) ?? '') ?? DateTime.now(),
    readAt: DateTime.tryParse((j['readAt'] as String?) ?? ''),
  );

  bool get isQuick => kind == 'quick';
}
