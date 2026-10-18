import 'dart:io' show Platform;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../data/api_exception.dart';
import '../data/apis.dart';
import '../storage/secure_storage.dart';
import 'etag_interceptor.dart';
import 'retry_interceptor.dart';
import 'session_expiry.dart';

part 'dio_client.g.dart';

/// Adds the bearer token, device id, locale and app version to every request. The
/// single place that reads the token out of secure storage.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._store, this._appVersion);

  final SecureStore _store;
  final Future<String> _appVersion;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _store.readToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['X-Device-Id'] = await _store.deviceId();
    options.headers['Accept-Language'] = PlatformDispatcher.instance.locale.toLanguageTag();
    options.headers['X-App-Version'] = await _appVersion;
    handler.next(options);
  }
}

/// Maps Dio errors to [ApiException] with the API's stable error codes and
/// reports 401s (outside `/auth/*`) so the session can be torn down. Hands the
/// mapped error on with `next` (not `reject`) so interceptors after it, the
/// retry, still run; with nothing left in the chain the error is thrown as is.
class ErrorMappingInterceptor extends Interceptor {
  ErrorMappingInterceptor({this.onUnauthorized});

  final void Function(String code)? onUnauthorized;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final res = err.response;
    if (res == null) {
      handler.next(err.copyWith(error: ApiException.network(err.message ?? 'network')));
      return;
    }
    final data = res.data;
    final errBody = data is Map ? data['error'] : null;
    final code = errBody is Map ? (errBody['code'] as String?) : null;
    final message = errBody is Map ? (errBody['message'] as String?) : null;
    final mapped = ApiException(
      statusCode: res.statusCode ?? 0,
      code: code ?? 'http_${res.statusCode}',
      message: message ?? '',
      details: errBody is Map ? errBody['details'] : null,
    );
    if (mapped.isUnauthorized && !err.requestOptions.path.startsWith('/auth/')) {
      debugPrint('api 401 on ${err.requestOptions.method} ${err.requestOptions.path} (${mapped.code})');
      onUnauthorized?.call(mapped.code);
    }
    handler.next(err.copyWith(error: mapped));
  }
}

Future<String> appVersionLabel() async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version}+${info.buildNumber}';
}

/// The device record for auth calls; the id is the same one sent as `X-Device-Id`.
Future<DeviceInfo> deviceInfoOf(SecureStore store, {String locale = 'en'}) async => DeviceInfo(
  id: await store.deviceId(),
  platform: kIsWeb
      ? 'web'
      : Platform.isIOS
          ? 'ios'
          : 'android',
  appVersion: await appVersionLabel(),
  locale: locale,
);

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.addAll([
    AuthInterceptor(ref.watch(secureStoreProvider), appVersionLabel()),
    EtagInterceptor(),
    ErrorMappingInterceptor(onUnauthorized: (code) => ref.read(sessionExpiryProvider.notifier).expire(code)),
    // Last: a retried GET re-enters the whole chain above.
    RetryInterceptor(dio),
  ]);
  return dio;
}

/// Unwraps a Dio failure into the [ApiException] the interceptor attached.
ApiException apiExceptionOf(Object error) {
  if (error is ApiException) return error;
  if (error is DioException && error.error is ApiException) return error.error! as ApiException;
  return ApiException.network(error.toString());
}

/// Runs [call] and rethrows any failure as a plain [ApiException].
Future<T> guard<T>(Future<T> Function() call) async {
  try {
    return await call();
  } catch (e) {
    throw apiExceptionOf(e);
  }
}

Map<String, Object?> bodyOf(Response<dynamic> res) {
  final data = res.data;
  return data is Map ? data.cast<String, Object?>() : const {};
}
