import 'dart:ui' show PlatformDispatcher;

import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/env.dart';
import '../data/api_exception.dart';
import '../storage/secure_storage.dart';
import 'etag_interceptor.dart';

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

/// Maps Dio errors to [ApiException] with the API's stable error codes.
class ErrorMappingInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final res = err.response;
    if (res == null) {
      handler.reject(err.copyWith(error: ApiException.network(err.message ?? 'network')));
      return;
    }
    final data = res.data;
    final errBody = data is Map ? data['error'] : null;
    final code = errBody is Map ? (errBody['code'] as String?) : null;
    final message = errBody is Map ? (errBody['message'] as String?) : null;
    handler.reject(
      err.copyWith(
        error: ApiException(
          statusCode: res.statusCode ?? 0,
          code: code ?? 'http_${res.statusCode}',
          message: message ?? '',
          details: errBody is Map ? errBody['details'] : null,
        ),
      ),
    );
  }
}

Future<String> _appVersion() async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version}+${info.buildNumber}';
}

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
    AuthInterceptor(ref.watch(secureStoreProvider), _appVersion()),
    EtagInterceptor(),
    ErrorMappingInterceptor(),
  ]);
  return dio;
}

/// Unwraps a Dio failure into the [ApiException] the interceptor attached.
ApiException apiExceptionOf(Object error) {
  if (error is ApiException) return error;
  if (error is DioException && error.error is ApiException) return error.error! as ApiException;
  return ApiException.network(error.toString());
}
