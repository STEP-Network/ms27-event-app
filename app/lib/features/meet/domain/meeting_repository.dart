import '../../../core/data/api_exception.dart';
import '../../../core/data/apis.dart';
import '../../../core/models/models.dart';

/// A meeting write the server rejected (409 `pair_has_open_meeting`,
/// `table_unavailable`, …) after the optimistic row was reverted.
class MeetingFailure {
  const MeetingFailure({required this.personId, required this.action, required this.error});
  final String personId;
  final String action;
  final ApiException error;
}

/// 1:1 meetings: request / accept / decline / propose / cancel through the
/// outbox with optimistic rows, plus availability and free tables.
abstract class MeetingRepository {
  Stream<List<Meeting>> watchMeetings();
  Stream<MeetingFailure> get failures;
  Stream<List<MeetingLocation>> watchLocations();

  Future<void> request({required String personId, required int startMin, required MeetingLocation location, String note = ''});
  Future<void> propose({required String meetingId, required int startMin, required MeetingLocation location, String note = ''});
  Future<void> accept(String meetingId);
  Future<void> decline(String meetingId);
  Future<void> cancel(String meetingId);

  /// Restores a cancelled meeting locally (toast Undo); the server copy stays
  /// cancelled, so a new request is sent.
  Future<void> restore(Meeting meeting);

  /// `GET /meetings/availability?with=`; null when offline.
  Future<MeetingAvailability?> availability(String personId);

  /// `GET /meeting-locations/availability`; null when offline.
  Future<LocationAvailability?> freeTables(int startMin);

  Future<void> refresh();
  Future<void> refreshLocations();
}
