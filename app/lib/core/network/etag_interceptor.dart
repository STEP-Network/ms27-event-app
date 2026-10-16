import 'package:dio/dio.dart';

/// Marker in `Response.extra` when a 304 was served from the in-memory copy.
const fromEtagCacheKey = 'fromEtagCache';

/// ETag support for shared GET reads: remembers the `ETag` per URL (in memory),
/// sends `If-None-Match` unless the caller set one, lets 304 through as a
/// response, and replays the cached body when it has one so callers never see
/// the empty 304. Callers that manage their own tags (the sync engine, with
/// `sync_state`) get the raw 304 back and treat it as "not modified".
class EtagInterceptor extends Interceptor {
  final Map<String, ({String etag, Object? data})> _cache = {};

  static String _key(RequestOptions o) => o.uri.toString();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.method == 'GET') {
      final cached = _cache[_key(options)];
      if (cached != null && !options.headers.containsKey('If-None-Match')) {
        options.headers['If-None-Match'] = cached.etag;
      }
      final original = options.validateStatus;
      options.validateStatus = (s) => s == 304 || original(s);
    }
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    final req = response.requestOptions;
    if (req.method != 'GET') {
      handler.next(response);
      return;
    }
    if (response.statusCode == 304) {
      final cached = _cache[_key(req)];
      if (cached == null || req.headers['If-None-Match'] != cached.etag) {
        handler.next(response);
        return;
      }
      handler.resolve(
        Response<dynamic>(
          requestOptions: req,
          statusCode: 200,
          data: cached.data,
          headers: response.headers,
          extra: {...response.extra, fromEtagCacheKey: true},
        ),
      );
      return;
    }
    final etag = response.headers.value('etag');
    if (etag != null && response.statusCode == 200) {
      _cache[_key(req)] = (etag: etag, data: response.data);
    }
    handler.next(response);
  }

  void clear() => _cache.clear();
}
