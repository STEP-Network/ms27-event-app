import '../../../core/models/models.dart';

/// The published programme and the masterclass seat state.
/// Cache-first: streams come from Drift; [refresh] pulls from the API.
abstract class ProgramRepository {
  Stream<List<Session>> watchSessions();
  Stream<Session?> watchSession(String id);
  Stream<Map<String, MasterclassAvailability>> watchAvailability();
  Future<void> refresh({bool force = false});
}
