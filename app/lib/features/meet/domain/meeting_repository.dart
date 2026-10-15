import '../../../core/models/models.dart';

/// 1:1 meetings. Phase 1 only reads (for My day) and accepts/declines/cancels;
/// requesting, proposing and chat arrive in phase 3.
abstract class MeetingRepository {
  Stream<List<Meeting>> watchMeetings();
  Future<void> accept(String meetingId);
  Future<void> decline(String meetingId);
  Future<void> cancel(String meetingId);
  Future<void> refresh();
}
