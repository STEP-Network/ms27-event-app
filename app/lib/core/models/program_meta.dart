import 'package:freezed_annotation/freezed_annotation.dart';

import 'event_lists.dart';

part 'program_meta.freezed.dart';
part 'program_meta.g.dart';

/// A stage from `GET /program` (`{id, slug, name, kind, colour, sortOrder}`).
/// Breakout stages double as the programme's tracks (slug = track id).
@freezed
abstract class StageInfo with _$StageInfo {
  const factory StageInfo({
    required String id,
    required String slug,
    required String name,
    required String kind,
    String? colour,
    @Default(0) int sortOrder,
  }) = _StageInfo;

  factory StageInfo.fromJson(Map<String, Object?> json) => _$StageInfoFromJson(json);

  factory StageInfo.fromApi(Map<String, Object?> j, {String locale = 'en'}) => StageInfo(
    id: j['id']! as String,
    slug: (j['slug'] as String?) ?? j['id']! as String,
    name: localized(j['name'], locale),
    kind: (j['kind'] as String?) ?? 'main',
    colour: j['colour'] as String?,
    sortOrder: (j['sortOrder'] as num?)?.toInt() ?? 0,
  );
}

/// A speaker from `GET /program`.
@freezed
abstract class SpeakerInfo with _$SpeakerInfo {
  const factory SpeakerInfo({
    required String id,
    required String name,
    @Default('') String title,
    @Default('') String company,
    String? photoUrl,
    String? bio,
  }) = _SpeakerInfo;

  factory SpeakerInfo.fromJson(Map<String, Object?> json) => _$SpeakerInfoFromJson(json);

  factory SpeakerInfo.fromApi(Map<String, Object?> j, {String locale = 'en'}) => SpeakerInfo(
    id: j['id']! as String,
    name: (j['name'] as String?) ?? '',
    title: (j['title'] as String?) ?? '',
    company: (j['company'] as String?) ?? '',
    photoUrl: j['photoUrl'] as String?,
    bio: j['bio'] == null ? null : localized(j['bio'], locale),
  );
}
