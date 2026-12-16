/// Error envelope from the API (`{error: {code, message}}`) or a transport failure.
class ApiException implements Exception {
  const ApiException({required this.statusCode, required this.code, this.message = '', this.details});

  const ApiException.network([this.message = 'network']) : statusCode = 0, code = 'network', details = null;

  final int statusCode;
  final String code;
  final String message;
  final Object? details;

  /// 5xx and transport errors are retried by the outbox; 4xx are terminal.
  bool get isRetryable => statusCode == 0 || statusCode == 408 || statusCode == 429 || statusCode >= 500;

  /// No response at all (offline, DNS, timeout): retried without limit.
  bool get isTransport => statusCode == 0;

  bool get isConflict => statusCode == 409;

  bool get isUnauthorized => statusCode == 401;

  /// `details.emailHint` on a 409 `rebind_verification_required`: the masked
  /// ticket email the server already sent a code to (`m***@stepnetwork.dk`).
  String? get emailHint {
    final d = details;
    return d is Map ? (d['emailHint'] ?? d['email']) as String? : null;
  }

  @override
  String toString() => 'ApiException($statusCode $code${message.isEmpty ? '' : ': $message'})';
}

/// Stable error codes shared with the portal API.
abstract final class ApiErrorCodes {
  static const ticketNotFound = 'ticket_not_found';
  static const invalidCode = 'invalid_code';
  static const rateLimited = 'rate_limited';
  static const sessionFull = 'session_full';
  static const bookingClosed = 'booking_closed';
  static const notInAgenda = 'not_in_agenda';
  static const validationFailed = 'validation_failed';
  static const forbidden = 'forbidden';
  static const unauthorized = 'unauthorized';
  static const notBookable = 'not_bookable';
  static const conflict = 'conflict';
  static const pairHasOpenMeeting = 'pair_has_open_meeting';
  static const tableUnavailable = 'table_unavailable';
  static const slotUnavailable = 'slot_unavailable';
  static const chatNotAllowed = 'chat_not_allowed';
  static const notFound = 'not_found';
  static const ratingWindowClosed = 'rating_window_closed';
  static const questionTooLong = 'question_too_long';
  static const alreadyVoted = 'already_voted';
  static const consentMissing = 'consent_missing';

  /// She has already answered this stand, and the answer cannot be flipped:
  /// approving would release what a refusal withheld, and refusing would not
  /// take back what the sponsor already lawfully holds.
  static const alreadyDecided = 'already_decided';

  /// Scan path: the ticket is bound to another active device.
  static const rebindVerificationRequired = 'rebind_verification_required';

  /// 401 from a revoked session (re-bound on another device).
  static const invalidSession = 'invalid_session';
}
