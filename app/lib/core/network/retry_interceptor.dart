import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// One automatic retry for idempotent reads. A `GET` that fails with a
/// transport error (connection refused, DNS, timeouts) or a 5xx is sent once
/// more after a 250–750 ms jitter; everything else is left alone. Writes are
/// never retried here: they travel through the outbox with an
/// `Idempotency-Key` and its own backoff, so a blind retry could never
/// double-apply them, but a non-outbox write (auth, device registration) must
/// surface its first failure to the caller.
///
/// Last in the chain: the retried request re-enters the full interceptor
/// stack (auth headers, ETag, error mapping), so what the caller finally gets
/// is exactly what a fresh request would have produced.
class RetryInterceptor extends Interceptor {
  RetryInterceptor(
    this._dio, {
    Random? random,
    this.minDelay = const Duration(milliseconds: 250),
    this.maxDelay = const Duration(milliseconds: 750),
  }) : _random = random ?? Random();

  /// Marker in `RequestOptions.extra`; a request is retried at most once.
  static const retriedKey = 'ms27Retried';

  final Dio _dio;
  final Random _random;
  final Duration minDelay;
  final Duration maxDelay;

  /// Transport failures and server errors on a GET that has not been retried.
  static bool shouldRetry(DioException err) {
    final o = err.requestOptions;
    if (o.method.toUpperCase() != 'GET' || o.extra[retriedKey] == true) return false;
    final status = err.response?.statusCode;
    if (status != null) return status >= 500;
    return switch (err.type) {
      DioExceptionType.cancel || DioExceptionType.badCertificate || DioExceptionType.badResponse => false,
      _ => true,
    };
  }

  Duration _jitter() {
    final span = max(0, maxDelay.inMilliseconds - minDelay.inMilliseconds);
    return Duration(milliseconds: minDelay.inMilliseconds + (span == 0 ? 0 : _random.nextInt(span + 1)));
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (!shouldRetry(err)) {
      handler.next(err);
      return;
    }
    final delay = _jitter();
    await Future<void>.delayed(delay);
    final options = err.requestOptions..extra[retriedKey] = true;
    // Path only: query strings and headers can carry identifiers.
    final cause = err.response?.statusCode?.toString() ?? err.type.name;
    debugPrint('api retry GET ${options.path} after $cause (waited ${delay.inMilliseconds} ms)');
    try {
      handler.resolve(await _dio.fetch<Object?>(options));
    } on DioException catch (again) {
      handler.reject(again);
    }
  }
}
