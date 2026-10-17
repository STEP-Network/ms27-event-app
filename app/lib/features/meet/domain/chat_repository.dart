import '../../../core/models/models.dart';

/// Messages inside an accepted meeting.
abstract class ChatRepository {
  Stream<List<ChatMessage>> watchMessages(String meetingId);
  Future<void> send(String meetingId, String body, {bool quick = false});

  /// Pulls new messages (`?after=` the newest cached one).
  Future<void> refresh(String meetingId);

  /// Marks their messages read locally and on the server.
  Future<void> markRead(String meetingId);
}
