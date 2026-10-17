import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_exception.dart';
import '../../../core/models/models.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../auth/domain/auth_repository.dart';

part 'auth_flow_controller.g.dart';

enum AuthStep { landing, email, code }

enum AuthFlowError { none, invalidEmail, invalidCode, rateLimited, ticketNotFound, network, generic }

/// Everything the onboarding screen renders (decision D6): scan first, then the
/// email + 6-digit code fallback, with the server's error codes mapped to the
/// screen's messages.
class AuthFlowState {
  const AuthFlowState({
    this.step = AuthStep.landing,
    this.email = '',
    this.busy = false,
    this.error = AuthFlowError.none,
    this.rebindEmail,
    this.resendAvailableAt,
    this.codeResent = false,
    this.staff = false,
  });

  final AuthStep step;
  final String email;
  final bool busy;
  final AuthFlowError error;

  /// Set when the scan path answered 409: the masked ticket email the server
  /// already sent a code to. The attendee types the full address, then the code.
  final String? rebindEmail;
  final DateTime? resendAvailableAt;
  final bool codeResent;

  /// Ticket-less exhibitor / organiser account: `POST /auth/staff/*`.
  final bool staff;

  bool canResend(DateTime now) => resendAvailableAt == null || !now.isBefore(resendAvailableAt!);

  int resendSecondsLeft(DateTime now) =>
      resendAvailableAt == null ? 0 : resendAvailableAt!.difference(now).inSeconds.clamp(0, 3600);

  AuthFlowState copyWith({
    AuthStep? step,
    String? email,
    bool? busy,
    AuthFlowError? error,
    String? Function()? rebindEmail,
    DateTime? Function()? resendAvailableAt,
    bool? codeResent,
    bool? staff,
  }) => AuthFlowState(
    step: step ?? this.step,
    email: email ?? this.email,
    busy: busy ?? this.busy,
    error: error ?? this.error,
    rebindEmail: rebindEmail == null ? this.rebindEmail : rebindEmail(),
    resendAvailableAt: resendAvailableAt == null ? this.resendAvailableAt : resendAvailableAt(),
    codeResent: codeResent ?? this.codeResent,
    staff: staff ?? this.staff,
  );
}

const resendCooldown = Duration(seconds: 60);

final _emailRe = RegExp(r'^.+@.+\..+$');

bool isValidEmail(String email) => _emailRe.hasMatch(email.trim());

/// Digits only, exactly six. Returns null when not a complete code.
String? normalizeCode(String raw) {
  final digits = raw.replaceAll(RegExp(r'\D'), '');
  return digits.length == 6 ? digits : null;
}

/// Injectable clock for the resend cooldown.
@Riverpod(keepAlive: true)
DateTime Function() authFlowClock(Ref ref) => DateTime.now;

@riverpod
class AuthFlowController extends _$AuthFlowController {
  @override
  AuthFlowState build() => const AuthFlowState();

  AuthRepository get _repo => ref.read(authRepositoryProvider);
  DateTime get _now => ref.read(authFlowClockProvider)();

  void showEmail({bool staff = false}) =>
      state = state.copyWith(step: AuthStep.email, error: AuthFlowError.none, rebindEmail: () => null, staff: staff);

  void back() {
    state = switch (state.step) {
      AuthStep.code => state.copyWith(step: AuthStep.email, error: AuthFlowError.none, codeResent: false),
      _ => state.copyWith(step: AuthStep.landing, error: AuthFlowError.none, staff: false),
    };
  }

  /// Scan path: `POST /auth/bind-qr`. Returns the session on success; otherwise
  /// falls through to the email / code step as the server directs.
  Future<AuthSession?> scanned(String qr) async {
    state = state.copyWith(busy: true, error: AuthFlowError.none);
    try {
      final session = await _repo.bindQr(qr);
      state = state.copyWith(busy: false);
      return session;
    } on ApiException catch (e) {
      if (e.code == ApiErrorCodes.rebindVerificationRequired) {
        state = state.copyWith(step: AuthStep.email, busy: false, error: AuthFlowError.none, rebindEmail: () => e.emailHint ?? '');
        return null;
      }
      state = state.copyWith(
        step: e.code == ApiErrorCodes.ticketNotFound ? AuthStep.email : state.step,
        busy: false,
        error: _mapError(e),
      );
      return null;
    }
  }

  /// Email path step 1.
  Future<void> submitEmail(String raw) async {
    final email = raw.trim().toLowerCase();
    if (!isValidEmail(email)) {
      state = state.copyWith(step: AuthStep.email, email: raw, error: AuthFlowError.invalidEmail);
      return;
    }
    state = state.copyWith(step: AuthStep.email, email: email, busy: true, error: AuthFlowError.none);
    try {
      await (state.staff ? _repo.staffRequestCode(email) : _repo.start(email));
      state = state.copyWith(step: AuthStep.code, busy: false, codeResent: false, resendAvailableAt: () => _now.add(resendCooldown));
    } on ApiException catch (e) {
      state = state.copyWith(busy: false, error: _mapError(e));
    }
  }

  Future<void> resend() async {
    if (!state.canResend(_now) || state.busy) return;
    state = state.copyWith(busy: true, error: AuthFlowError.none);
    try {
      await (state.staff ? _repo.staffRequestCode(state.email) : _repo.start(state.email));
      state = state.copyWith(busy: false, codeResent: true, resendAvailableAt: () => _now.add(resendCooldown));
    } on ApiException catch (e) {
      state = state.copyWith(busy: false, error: _mapError(e));
    }
  }

  /// Email path step 2. Returns the session on success.
  Future<AuthSession?> submitCode(String raw) async {
    final code = normalizeCode(raw);
    if (code == null) {
      state = state.copyWith(error: AuthFlowError.invalidCode);
      return null;
    }
    state = state.copyWith(busy: true, error: AuthFlowError.none);
    try {
      final session = await (state.staff ? _repo.staffVerify(state.email, code) : _repo.verify(state.email, code));
      state = state.copyWith(busy: false);
      return session;
    } on ApiException catch (e) {
      state = state.copyWith(busy: false, error: _mapError(e));
      return null;
    }
  }

  static AuthFlowError _mapError(ApiException e) => switch (e.code) {
    ApiErrorCodes.invalidCode => AuthFlowError.invalidCode,
    ApiErrorCodes.rateLimited => AuthFlowError.rateLimited,
    ApiErrorCodes.ticketNotFound => AuthFlowError.ticketNotFound,
    ApiErrorCodes.validationFailed => AuthFlowError.invalidEmail,
    'network' => AuthFlowError.network,
    _ => e.statusCode == 0 ? AuthFlowError.network : AuthFlowError.generic,
  };
}
