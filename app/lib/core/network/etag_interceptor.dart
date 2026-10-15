import 'package:dio/dio.dart';

/// ETag skeleton for shared GET reads: remembers the `ETag` per path (in memory for
/// now; the sync engine persists per-collection tags in `sync_state`), sends
/// `If-None-Match`, and turns a 304 into the cached body so callers never see it.
class EtagInterceptor extends Interceptor {
  final Map<String, ({String etag, Object? data})> _cache = {};

  static String _key(RequestOptions o) => o.uri.toString();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.method == 'GET') {
      final cached = _cache[_key(options)];
      if (cached != null) options.headers['If-None-Match'] = cached.etag;
      // Let 304 through as a response instead of an error.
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
      handler.resolve(
        Response<dynamic>(
          requestOptions: req,
          statusCode: 200,
          data: cached?.data,
          headers: response.headers,
          extra: {...response.extra, 'fromEtagCache': true},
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
