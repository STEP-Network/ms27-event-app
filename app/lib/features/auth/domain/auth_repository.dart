import '../../../core/models/models.dart';

/// Ticket binding. The bearer token lives in secure storage; the session record (no
/// token) in the database so the UI can watch it.
abstract class AuthRepository {
  Stream<AuthSession?> watchSession();
  Future<AuthSession?> currentSession();

  /// Mock: any valid email binds. Real flow (plan C3) arrives in phase 2.
  Future<AuthSession> bindByEmail(String email);

  Future<void> logout();
}
