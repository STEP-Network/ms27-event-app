import '../../../core/models/models.dart';

/// Ticket binding (plan C3 / decision D6). The bearer token lives in secure
/// storage; the session record (no token) in the database so the UI can watch it.
abstract class AuthRepository {
  Stream<AuthSession?> watchSession();
  Future<AuthSession?> currentSession();

  /// Scan path: the confirmation QR (participant id digits) → `POST /auth/bind-qr`.
  /// Throws `ApiException` 404 `ticket_not_found` or 409
  /// `rebind_verification_required` (with the ticket email in `detailEmail`).
  Future<AuthSession> bindQr(String qr);

  /// Email path step 1: `POST /auth/start` (always succeeds silently).
  Future<void> start(String email);

  /// Email path step 2: `POST /auth/verify` with the 6-digit code.
  Future<AuthSession> verify(String email, String code);

  /// Ticket-less staff accounts (exhibitor / organiser), same two steps.
  Future<void> staffRequestCode(String email);
  Future<AuthSession> staffVerify(String email, String code);

  Future<void> logout();

  /// `DELETE /me` then local sign-out.
  Future<void> deleteAccount();

  /// Local-only teardown after a 401 (session revoked elsewhere).
  Future<void> forceSignOut();
}
