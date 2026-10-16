import '../../../core/models/models.dart';

/// The published programme, the masterclass seat state and the attendee directory.
/// Cache-first: streams come from Drift; [refresh] pulls from the API.
abstract class ProgramRepository {
  Stream<List<Session>> watchSessions();
  Stream<Session?> watchSession(String id);
  Stream<Map<String, MasterclassAvailability>> watchAvailability();
  Stream<List<Person>> watchPeople();
  Future<void> refresh({bool force = false});
}
