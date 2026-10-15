import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/storage/secure_storage.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../../profile/domain/profile_repository.dart';
import '../domain/auth_repository.dart';

part 'auth_repository_impl.g.dart';

const _kvKey = 'auth_session';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._db, this._api, this._secure, this._profiles);

  final AppDatabase _db;
  final AuthApi _api;
  final SecureStore _secure;
  final ProfileRepository _profiles;

  static AuthSession? _decode(String? raw) =>
      raw == null ? null : AuthSession.fromJson(jsonDecode(raw) as Map<String, Object?>);

  @override
  Stream<AuthSession?> watchSession() => _db.kvWatch(_kvKey).map(_decode);

  @override
  Future<AuthSession?> currentSession() async => _decode(await _db.kvGet(_kvKey));

  @override
  Future<AuthSession> bindByEmail(String email) async {
    final result = await _api.bindByEmail(email: email.trim(), deviceId: await _secure.deviceId());
    await _secure.writeToken(result.token);
    await _db.kvSet(_kvKey, jsonEncode(result.session.toJson()));
    // Name and company come from the ticket; keep local preferences if any.
    final existing = await _profiles.current();
    await _db.kvSet(
      'profile',
      jsonEncode(
        existing
            .copyWith(
              name: result.profile.name,
              company: result.profile.company,
              title: result.profile.title,
              onboarded: !result.onboardingRequired && existing.onboarded,
            )
            .toJson(),
      ),
    );
    return result.session;
  }

  @override
  Future<void> logout() async {
    try {
      await _api.logout();
    } catch (e) {
      debugPrint('logout call failed, clearing locally anyway: $e');
    }
    await _secure.clearSession();
    await _db.clearPersonalData();
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(
  ref.watch(appDatabaseProvider),
  ref.watch(authApiProvider),
  ref.watch(secureStoreProvider),
  ref.watch(profileRepositoryProvider),
);

@Riverpod(keepAlive: true)
Stream<AuthSession?> authSession(Ref ref) => ref.watch(authRepositoryProvider).watchSession();

/// Routing gate: null while loading, otherwise whether a ticket is bound and
/// onboarding is complete.
class AppGate {
  const AppGate({required this.bound, required this.onboarded});
  final bool bound;
  final bool onboarded;
  bool get inApp => bound && onboarded;
}

@Riverpod(keepAlive: true)
AppGate? appGate(Ref ref) {
  final session = ref.watch(authSessionProvider);
  final profile = ref.watch(profileProvider);
  if (session.isLoading || profile.isLoading) return null;
  return AppGate(bound: session.value != null, onboarded: profile.value?.onboarded ?? false);
}
