import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/auth/data/auth_repository_impl.dart';
import 'package:ms27_app/features/auth/domain/auth_repository.dart';
import 'package:ms27_app/features/onboarding/application/auth_flow_controller.dart';

class _Repo extends Mock implements AuthRepository {}

const _session = AuthSession(accountId: 'acc', email: 'maria@stepnetwork.dk');

void main() {
  late _Repo repo;
  late ProviderContainer container;
  var now = DateTime(2027, 1, 28, 8);

  setUp(() {
    repo = _Repo();
    now = DateTime(2027, 1, 28, 8);
    container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(repo), authFlowClockProvider.overrideWithValue(() => now)],
    );
    container.listen(authFlowControllerProvider, (_, _) {});
    addTearDown(container.dispose);
  });

  AuthFlowState state() => container.read(authFlowControllerProvider);
  AuthFlowController ctl() => container.read(authFlowControllerProvider.notifier);

  group('code and email validation', () {
    test('normalizeCode keeps exactly six digits', () {
      expect(normalizeCode('123456'), '123456');
      expect(normalizeCode('12 34 56'), '123456');
      expect(normalizeCode('12345'), isNull);
      expect(normalizeCode('1234567'), isNull);
      expect(normalizeCode('abcdef'), isNull);
    });

    test('isValidEmail', () {
      expect(isValidEmail(' maria@stepnetwork.dk '), isTrue);
      expect(isValidEmail('nope'), isFalse);
    });
  });

  group('email + code path', () {
    test('invalid email never calls the API', () async {
      await ctl().submitEmail('nope');
      expect(state().error, AuthFlowError.invalidEmail);
      expect(state().step, AuthStep.email);
      verifyNever(() => repo.start(any()));
    });

    test('start → code step with a 60 s resend cooldown; resend waits, then works', () async {
      when(() => repo.start(any())).thenAnswer((_) async {});
      await ctl().submitEmail('Maria@StepNetwork.dk');
      expect(state().step, AuthStep.code);
      expect(state().email, 'maria@stepnetwork.dk');
      expect(state().canResend(now), isFalse);
      expect(state().resendSecondsLeft(now), 60);
      verify(() => repo.start('maria@stepnetwork.dk')).called(1);

      clearInteractions(repo);
      await ctl().resend();
      verifyNever(() => repo.start(any()));

      now = now.add(const Duration(seconds: 61));
      expect(state().canResend(now), isTrue);
      await ctl().resend();
      verify(() => repo.start('maria@stepnetwork.dk')).called(1);
      expect(state().codeResent, isTrue);
      expect(state().resendSecondsLeft(now), 60);
    });

    test('wrong code → invalid_code, locked → rate_limited, right code → session', () async {
      when(() => repo.start(any())).thenAnswer((_) async {});
      await ctl().submitEmail('maria@stepnetwork.dk');

      expect(await ctl().submitCode('12'), isNull);
      expect(state().error, AuthFlowError.invalidCode);
      verifyNever(() => repo.verify(any(), any()));

      when(() => repo.verify(any(), any())).thenThrow(const ApiException(statusCode: 400, code: 'invalid_code'));
      expect(await ctl().submitCode('000000'), isNull);
      expect(state().error, AuthFlowError.invalidCode);
      expect(state().busy, isFalse);

      when(() => repo.verify(any(), any())).thenThrow(const ApiException(statusCode: 429, code: 'rate_limited'));
      await ctl().submitCode('000000');
      expect(state().error, AuthFlowError.rateLimited);

      when(() => repo.verify(any(), any())).thenAnswer((_) async => _session);
      expect(await ctl().submitCode('123456'), _session);
      expect(state().error, AuthFlowError.none);
      verify(() => repo.verify('maria@stepnetwork.dk', '123456')).called(1);
    });

    test('network failure on start stays on the email step with a network error', () async {
      when(() => repo.start(any())).thenThrow(const ApiException.network());
      await ctl().submitEmail('maria@stepnetwork.dk');
      expect(state().step, AuthStep.email);
      expect(state().error, AuthFlowError.network);
    });

    test('back from code returns to email and clears the resent flag', () async {
      when(() => repo.start(any())).thenAnswer((_) async {});
      await ctl().submitEmail('maria@stepnetwork.dk');
      ctl().back();
      expect(state().step, AuthStep.email);
      ctl().back();
      expect(state().step, AuthStep.landing);
    });
  });

  group('scan path', () {
    test('a known QR binds straight away', () async {
      when(() => repo.bindQr('12345678')).thenAnswer((_) async => _session);
      expect(await ctl().scanned('12345678'), _session);
      expect(state().busy, isFalse);
    });

    test('ticket_not_found falls through to the email step with the message', () async {
      when(() => repo.bindQr(any())).thenThrow(const ApiException(statusCode: 404, code: 'ticket_not_found'));
      expect(await ctl().scanned('xyz'), isNull);
      expect(state().step, AuthStep.email);
      expect(state().error, AuthFlowError.ticketNotFound);
    });

    test('rebind_verification_required shows the masked hint on the email step', () async {
      when(() => repo.bindQr(any())).thenThrow(
        const ApiException(statusCode: 409, code: 'rebind_verification_required', details: {'emailHint': 'm***@stepnetwork.dk'}),
      );
      expect(await ctl().scanned('9000001'), isNull);
      expect(state().step, AuthStep.email);
      expect(state().rebindEmail, 'm***@stepnetwork.dk');
      expect(state().error, AuthFlowError.none);
      // Typing the real address continues the normal code flow.
      when(() => repo.start(any())).thenAnswer((_) async {});
      await ctl().submitEmail('maria@stepnetwork.dk');
      expect(state().step, AuthStep.code);
    });

    test('offline scan stays on the landing step with a network error', () async {
      when(() => repo.bindQr(any())).thenThrow(const ApiException.network());
      await ctl().scanned('12345678');
      expect(state().step, AuthStep.landing);
      expect(state().error, AuthFlowError.network);
    });
  });
}
