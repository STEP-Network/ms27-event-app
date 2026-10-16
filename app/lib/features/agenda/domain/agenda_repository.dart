import '../../../core/data/api_exception.dart';
import '../../../core/models/models.dart';

/// "Booked" turned into "waitlisted" (202): not an error on the wire, but the UI
/// needs to tell the attendee.
class ApiExceptionWaitlisted extends ApiException {
  const ApiExceptionWaitlisted() : super(statusCode: 202, code: 'waitlisted');
}

/// A write that the server rejected after the optimistic local change was reverted.
class AgendaFailure {
  const AgendaFailure({required this.sessionId, required this.action, required this.error});
  final String sessionId;
  final String action;
  final ApiException error;
}

/// The attendee's own agenda ("My day"): added sessions and masterclass seats.
/// Every write is optimistic (local first, outbox second); [failures] reports
/// terminal rejections (e.g. 409 `session_full`) after the revert.
abstract class AgendaRepository {
  Stream<List<AgendaItem>> watchItems();
  Stream<AgendaFailure> get failures;

  Future<void> add(String sessionId);
  Future<void> remove(String sessionId);
  Future<void> refresh();
}

/// Masterclass seats: booking, cancelling and the waitlist (plan: Masterclass repo).
abstract class MasterclassRepository {
  Future<void> book(String sessionId);
  Future<void> cancelBooking(String sessionId);
  Future<void> joinWaitlist(String sessionId);
  Future<void> leaveWaitlist(String sessionId);
}
