import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_expiry.g.dart';

/// Raised by the HTTP layer on any 401: the auth repository clears the session
/// (so the router sends the user to onboarding) and the app shows a toast. The
/// value is the API error code (`invalid_session` when re-bound elsewhere).
@Riverpod(keepAlive: true)
class SessionExpiry extends _$SessionExpiry {
  @override
  String? build() => null;

  void expire(String code) => state = code;

  void clear() => state = null;
}
