import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/l10n/locale_setting.dart';
import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/network/session_expiry.dart';
import '../../../core/storage/secure_storage.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../domain/auth_repository.dart';

part 'auth_repository_impl.g.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._db, this._api, this._profileApi, this._secure, this._profiles, {this.locale = _en});

  static String _en() => 'en';

  final AppDatabase _db;
  final AuthApi _api;
  final ProfileApi _profileApi;
  final SecureStore _secure;
  final CachedProfileRepository _profiles;
  final String Function() locale;

  static AuthSession? _decode(String? raw) =>
      raw == null ? null : AuthSession.fromJson(jsonDecode(raw) as Map<String, Object?>);

  @override
  Stream<AuthSession?> watchSession() => _db.kvWatch(sessionKvKey).map(_decode);

  @override
  Future<AuthSession?> currentSession() async => _decode(await _db.kvGet(sessionKvKey));

  Future<DeviceInfo> _device() => deviceInfoOf(_secure, locale: locale());

  @override
  Future<void> start(String email) async => _api.start(email: email.trim().toLowerCase(), device: await _device());

  @override
  Future<AuthSession> verify(String email, String code) async =>
      _store(await _api.verify(email: email.trim().toLowerCase(), code: code, device: await _device()));

  @override
  Future<AuthSession> bindQr(String qr) async => _store(await _api.bindQr(qr: qr.trim(), device: await _device()));

  @override
  Future<void> staffRequestCode(String email) async => _api.staffRequestCode(email: email.trim().toLowerCase(), device: await _device());

  @override
  Future<AuthSession> staffVerify(String email, String code) async =>
      _store(await _api.staffVerify(email: email.trim().toLowerCase(), code: code, device: await _device()));

  Future<AuthSession> _store(BindResult result) async {
    await _secure.writeToken(result.token);
    // Name and company come from the ticket; keep local preferences if any.
    final existing = await _profiles.current();
    await _db.kvSet(
      'profile',
      jsonEncode(
        result.profile
            .copyWith(
              kitLanguage: existing.kitLanguage,
              remindersOn: existing.remindersOn,
              onboarded: !result.onboardingRequired,
            )
            .toJson(),
      ),
    );
    await _db.kvSet(sessionKvKey, jsonEncode(result.session.toJson()));
    return result.session;
  }

  @override
  Future<void> logout() async {
    try {
      await _api.logout();
    } catch (e) {
      debugPrint('logout call failed, clearing locally anyway: $e');
    }
    await forceSignOut();
  }

  @override
  Future<void> deleteAccount() async {
    await _profileApi.deleteAccount();
    await forceSignOut();
  }

  @override
  Future<void> forceSignOut() async {
    await _secure.clearSession();
    await _db.clearPersonalData();
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  final repo = AuthRepositoryImpl(
    ref.watch(appDatabaseProvider),
    ref.watch(authApiProvider),
    ref.watch(profileApiProvider),
    ref.watch(secureStoreProvider),
    ref.watch(cachedProfileRepositoryProvider),
    locale: () => ref.read(uiLanguageCodeProvider),
  );
  // Any 401 outside /auth tears the session down; the router then shows onboarding.
  ref.listen(sessionExpiryProvider, (_, code) {
    if (code != null) repo.forceSignOut();
  });
  return repo;
}

@Riverpod(keepAlive: true)
Stream<AuthSession?> authSession(Ref ref) => ref.watch(authRepositoryProvider).watchSession();

/// Routing gate: null while loading, otherwise whether a ticket is bound, the
/// consent screen has been answered and onboarding is complete. The three are
/// separate so a first run interrupted halfway resumes where it stopped.
class AppGate {
  const AppGate({required this.bound, required this.consentAnswered, required this.onboarded});
  final bool bound;

  /// The notice has been through, in the wording this build shows.
  ///
  /// It used to mean only "a timestamp exists", which quietly made the text
  /// unchangeable: a rewritten notice reached new accounts and nobody else,
  /// so every bump to `kConsentVersion` was a bump nobody would ever read
  /// (2026-12-17). Comparing the version is what lets the wording be fixed.
  ///
  /// A stored version that is null — an account from a build before the
  /// stamp existed — counts as not answered. We cannot say which text that
  /// person saw, and the honest move is to show her the current one.
  final bool consentAnswered;
  final bool onboarded;
  bool get inApp => bound && consentAnswered && onboarded;
}

@Riverpod(keepAlive: true)
AppGate? appGate(Ref ref) {
  final session = ref.watch(authSessionProvider);
  final profile = ref.watch(profileProvider);
  if (session.isLoading || profile.isLoading) return null;
  return AppGate(
    bound: session.value != null,
    consentAnswered: profile.value?.consentAnsweredAt != null && profile.value?.consentVersion == kConsentVersion,
    onboarded: profile.value?.onboarded ?? false,
  );
}
