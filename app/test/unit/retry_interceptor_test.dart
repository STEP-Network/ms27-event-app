import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/network/dio_client.dart';
import 'package:ms27_app/core/network/etag_interceptor.dart';
import 'package:ms27_app/core/network/retry_interceptor.dart';

typedef _Handler = ResponseBody Function(RequestOptions options, int attempt);

/// Replays canned responses per attempt and records every request.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.handler);
  final _Handler handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add(options);
    return handler(options, requests.length);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(int status, Object body) =>
    ResponseBody.fromString(jsonEncode(body), status, headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});

class _Boom implements Exception {
  const _Boom();
}

void main() {
  (Dio, _FakeAdapter) build(_Handler handler) {
    final adapter = _FakeAdapter(handler);
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000/api/v1'))..httpClientAdapter = adapter;
    dio.interceptors.addAll([
      EtagInterceptor(),
      ErrorMappingInterceptor(),
      RetryInterceptor(dio, random: Random(1), minDelay: Duration.zero, maxDelay: const Duration(milliseconds: 1)),
    ]);
    return (dio, adapter);
  }

  test('a GET that hits a 5xx is retried once and the retry answers', () async {
    final (dio, adapter) = build((_, attempt) => attempt == 1 ? _json(503, {'error': {'code': 'unavailable'}}) : _json(200, {'ok': true}));
    final res = await dio.get<Object?>('/program');
    expect(res.statusCode, 200);
    expect(adapter.requests.length, 2);
    expect(adapter.requests.last.extra[RetryInterceptor.retriedKey], isTrue);
  });

  test('a GET that fails on transport is retried once', () async {
    final (dio, adapter) = build((_, attempt) => attempt == 1 ? throw const _Boom() : _json(200, {'ok': true}));
    final res = await dio.get<Object?>('/content/manifest');
    expect(res.statusCode, 200);
    expect(adapter.requests.length, 2);
  });

  test('only one retry: two 5xx in a row surface the mapped error', () async {
    final (dio, adapter) = build((_, _) => _json(500, {'error': {'code': 'internal', 'message': 'boom'}}));
    await expectLater(
      guard(() => dio.get<Object?>('/program')),
      throwsA(isA<ApiException>().having((e) => e.statusCode, 'status', 500).having((e) => e.code, 'code', 'internal')),
    );
    expect(adapter.requests.length, 2);
  });

  test('4xx is never retried', () async {
    final (dio, adapter) = build((_, _) => _json(404, {'error': {'code': 'not_found'}}));
    await expectLater(guard(() => dio.get<Object?>('/sessions/x/availability')), throwsA(isA<ApiException>()));
    expect(adapter.requests.length, 1);
  });

  test('writes are never retried, whatever the failure', () async {
    for (final method in const ['POST', 'PUT', 'PATCH', 'DELETE']) {
      final (dio, adapter) = build((_, _) => _json(503, {'error': {'code': 'unavailable'}}));
      await expectLater(guard(() => dio.request<Object?>('/sessions/mc2/book', options: Options(method: method))), throwsA(isA<ApiException>()));
      expect(adapter.requests.length, 1, reason: '$method must surface its first failure');
    }
    final (dio, adapter) = build((_, _) => throw const _Boom());
    await expectLater(guard(() => dio.post<Object?>('/auth/start', data: {'email': 'x@example.com'})), throwsA(isA<ApiException>()));
    expect(adapter.requests.length, 1);
  });

  test('shouldRetry classifies cancel and bad certificates as final', () {
    final o = RequestOptions(path: '/program', method: 'GET');
    expect(RetryInterceptor.shouldRetry(DioException(requestOptions: o, type: DioExceptionType.cancel)), isFalse);
    expect(RetryInterceptor.shouldRetry(DioException(requestOptions: o, type: DioExceptionType.badCertificate)), isFalse);
    expect(RetryInterceptor.shouldRetry(DioException(requestOptions: o, type: DioExceptionType.connectionTimeout)), isTrue);
    expect(RetryInterceptor.shouldRetry(DioException(requestOptions: o, type: DioExceptionType.connectionError)), isTrue);
  });
}
