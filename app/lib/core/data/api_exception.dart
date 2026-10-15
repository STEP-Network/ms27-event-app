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

  bool get isConflict => statusCode == 409;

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
}
