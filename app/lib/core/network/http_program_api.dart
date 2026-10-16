import 'package:dio/dio.dart';

import '../data/apis.dart';
import '../models/models.dart';
import 'dio_client.dart';
import 'etag_interceptor.dart';

/// `GET /program` with `If-None-Match` and `?updated_since`, plus the directory
/// placeholder. [locale] picks the language of the localized fields.
class HttpProgramApi implements ProgramApi {
  HttpProgramApi(this.dio, {this.locale = const _SystemLocale()});

  final Dio dio;
  final LocaleSource locale;

  @override
  Future<ProgramFetch> fetchProgram({
    String? etag,
    DateTime? updatedSince,
    List<StageInfo> stages = const [],
    List<SpeakerInfo> speakers = const [],
  }) => guard(() async {
    // A delta can only be mapped with the stages it refers to; without them ask
    // for the full programme.
    final delta = updatedSince != null && stages.isNotEmpty;
    final res = await dio.get<Object?>(
      '/program',
      queryParameters: {if (delta) 'updated_since': updatedSince.toUtc().toIso8601String()},
      options: Options(headers: {'If-None-Match': ?etag}),
    );
    if (res.statusCode == 304 || res.extra[fromEtagCacheKey] == true) return const ProgramNotModified();
    final body = bodyOf(res);
    final version = (body['version'] as num?)?.toInt() ?? 0;
    final newEtag = res.headers.value('etag');
    final lang = locale.code;
    if (body.containsKey('changed')) {
      final byId = {for (final s in stages) s.id: s};
      final spk = {for (final s in speakers) s.id: s};
      return ProgramDelta(
        version: version,
        etag: newEtag,
        changed: [
          for (final j in (body['changed'] as List?) ?? const [])
            Session.fromApiJson(j! as Map<String, Object?>, stages: byId, speakers: spk, locale: lang, version: version),
        ],
        deletedIds: ((body['deletedIds'] as List?) ?? const []).cast<String>(),
      );
    }
    final newStages = [for (final j in (body['stages'] as List?) ?? const []) StageInfo.fromApi(j! as Map<String, Object?>, locale: lang)];
    final newSpeakers = [for (final j in (body['speakers'] as List?) ?? const []) SpeakerInfo.fromApi(j! as Map<String, Object?>, locale: lang)];
    final byId = {for (final s in newStages) s.id: s};
    final spk = {for (final s in newSpeakers) s.id: s};
    return ProgramFull(
      version: version,
      etag: newEtag,
      stages: newStages,
      speakers: newSpeakers,
      sessions: [
        for (final j in (body['sessions'] as List?) ?? const [])
          Session.fromApiJson(j! as Map<String, Object?>, stages: byId, speakers: spk, locale: lang, version: version),
      ],
    );
  });

  @override
  Future<List<Person>> fetchDirectory() async => const [];
}

/// `/sessions/:id/{book,availability}`. Booking writes normally travel through the
/// outbox; these direct calls serve the availability poll and tests.
class HttpMasterclassApi implements MasterclassApi {
  HttpMasterclassApi(this.dio);
  final Dio dio;

  @override
  Future<MasterclassAvailability> fetchAvailability(String sessionId) => guard(() async {
    final res = await dio.get<Object?>('/sessions/$sessionId/availability');
    return MasterclassAvailability.fromApi(sessionId, bodyOf(res));
  });

  @override
  Future<BookOutcome> book(String sessionId) => guard(() async {
    final res = await dio.post<Object?>('/sessions/$sessionId/book');
    return BookOutcome.fromJson(bodyOf(res));
  });

  @override
  Future<void> cancel(String sessionId) => guard(() async {
    await dio.delete<Object?>('/sessions/$sessionId/book');
  });
}

/// Where the API layer learns the UI language without depending on Flutter.
abstract class LocaleSource {
  String get code;
}

class _SystemLocale implements LocaleSource {
  const _SystemLocale();
  @override
  String get code => 'en';
}

class FixedLocale implements LocaleSource {
  const FixedLocale(this.code);
  @override
  final String code;
}
