import 'package:dio/dio.dart';

import '../data/apis.dart';
import '../models/models.dart';
import 'dio_client.dart';
import 'etag_interceptor.dart';
import 'http_program_api.dart';

/// Shared content reads with ETags: manifest, lists, share templates and the
/// editable documents under `/content/:key`.
class HttpContentApi implements ContentApi {
  HttpContentApi(this.dio, {this.locale = const FixedLocale('en')});

  final Dio dio;
  final LocaleSource locale;

  @override
  Future<ContentManifest> fetchManifest() => guard(() async {
    final data = bodyOf(await dio.get<Object?>('/content/manifest'));
    return ContentManifest(
      versions: ((data['versions'] as Map?) ?? const {}).map((k, v) => MapEntry(k as String, (v as num).toInt())),
      serverTime: DateTime.tryParse((data['serverTime'] as String?) ?? '') ?? DateTime.now(),
    );
  });

  Future<DocFetch<Map<String, Object?>>> _get(String path, {String? etag}) async {
    final res = await dio.get<Object?>(path, options: Options(headers: {'If-None-Match': ?etag}));
    if (res.statusCode == 304 || res.extra[fromEtagCacheKey] == true) return const DocFetch.notModified();
    final body = bodyOf(res);
    return DocFetch.value(body, etag: res.headers.value('etag'), version: (body['version'] as num?)?.toInt() ?? 0);
  }

  @override
  Future<DocFetch<EventLists>> fetchLists({String? etag, EventLists base = const EventLists()}) => guard(() async {
    final doc = await _get('/lists', etag: etag);
    if (!doc.modified) return const DocFetch.notModified();
    return DocFetch.value(EventLists.fromApi(doc.value!, base: base, locale: locale.code), etag: doc.etag, version: doc.version);
  });

  @override
  Future<DocFetch<KitTemplates>> fetchShareTemplates({String? etag, KitTemplates? base}) => guard(() async {
    final doc = await _get('/share-templates', etag: etag);
    if (!doc.modified) return const DocFetch.notModified();
    final rows = (doc.value!['templates'] as List?) ?? const [];
    // `kit` is the share kit's frame (date, venue, placeholder defaults) and
    // rides this endpoint, not `/content/share_kit_settings`: one fetch, one
    // ETag, one version for the copy and the frame around it.
    return DocFetch.value(
      KitTemplates.fromShareTemplates(rows, kit: doc.value!['kit'], base: base, version: doc.version),
      etag: doc.etag,
      version: doc.version,
    );
  });

  @override
  Future<DocFetch<Map<String, Object?>>> fetchDoc(String key, {String? etag}) => guard(() async {
    final doc = await _get('/content/$key', etag: etag);
    if (!doc.modified) return const DocFetch.notModified();
    final data = doc.value!['data'];
    return DocFetch.value(data is Map ? data.cast<String, Object?>() : <String, Object?>{}, etag: doc.etag, version: doc.version);
  });

  @override
  Future<Map<String, Object?>?> fetchPartnersDoc() => _optional('/partners');

  @override
  Future<Map<String, Object?>?> fetchPartnerSlotsDoc() => _optional('/partner-slots');

  /// Public reads that may not exist on an older API yet: 404 → null.
  Future<Map<String, Object?>?> _optional(String path) => guard(() async {
    try {
      return bodyOf(await dio.get<Object?>(path));
    } on Object catch (e) {
      final api = apiExceptionOf(e);
      if (api.statusCode == 404) return null;
      rethrow;
    }
  });
}
