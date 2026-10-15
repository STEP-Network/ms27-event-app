import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'secure_storage.g.dart';

/// Keys for the OS keychain / keystore. Tokens and the device id live here only.
abstract final class SecureKeys {
  static const authToken = 'auth_token';
  static const deviceId = 'device_id';
}

@Riverpod(keepAlive: true)
FlutterSecureStorage secureStorage(Ref ref) => const FlutterSecureStorage(
  iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device),
);

/// Small typed facade so callers never touch raw keys.
class SecureStore {
  SecureStore(this._storage);

  final FlutterSecureStorage _storage;

  Future<String?> readToken() => _storage.read(key: SecureKeys.authToken);

  Future<void> writeToken(String? token) => token == null
      ? _storage.delete(key: SecureKeys.authToken)
      : _storage.write(key: SecureKeys.authToken, value: token);

  /// Stable per-install identifier, generated once and kept in secure storage.
  Future<String> deviceId() async {
    final existing = await _storage.read(key: SecureKeys.deviceId);
    if (existing != null && existing.isNotEmpty) return existing;
    final id = const Uuid().v4();
    await _storage.write(key: SecureKeys.deviceId, value: id);
    return id;
  }

  Future<void> clearSession() => _storage.delete(key: SecureKeys.authToken);
}

@Riverpod(keepAlive: true)
SecureStore secureStore(Ref ref) => SecureStore(ref.watch(secureStorageProvider));
