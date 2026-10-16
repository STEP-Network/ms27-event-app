// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KitVariant _$KitVariantFromJson(Map<String, dynamic> json) => _KitVariant(
  id: json['id'] as String? ?? '',
  kicker: json['kicker'] as String,
  headline: json['headline'] as String,
  subtitle: json['subtitle'] as String,
  label: json['label'] as String,
  gradient:
      (json['gradient'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  accent: json['accent'] as String?,
);

Map<String, dynamic> _$KitVariantToJson(_KitVariant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kicker': instance.kicker,
      'headline': instance.headline,
      'subtitle': instance.subtitle,
      'label': instance.label,
      'gradient': instance.gradient,
      'accent': instance.accent,
    };

_KitLanguage _$KitLanguageFromJson(Map<String, dynamic> json) => _KitLanguage(
  date: json['date'] as String,
  venue: json['venue'] as String,
  variants: (json['variants'] as List<dynamic>)
      .map((e) => KitVariant.fromJson(e as Map<String, dynamic>))
      .toList(),
  posts: (json['posts'] as List<dynamic>).map((e) => e as String).toList(),
  defaults:
      (json['defaults'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
);

Map<String, dynamic> _$KitLanguageToJson(_KitLanguage instance) =>
    <String, dynamic>{
      'date': instance.date,
      'venue': instance.venue,
      'variants': instance.variants,
      'posts': instance.posts,
      'defaults': instance.defaults,
    };

_KitTemplates _$KitTemplatesFromJson(
  Map<String, dynamic> json,
) => _KitTemplates(
  en: KitLanguage.fromJson(json['en'] as Map<String, dynamic>),
  da: KitLanguage.fromJson(json['da'] as Map<String, dynamic>),
  gradients:
      (json['gradients'] as List<dynamic>?)
          ?.map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList() ??
      const <List<String>>[],
  accents:
      (json['accents'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  defaultSessionId: json['defaultSessionId'] as String? ?? '',
  version: (json['version'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$KitTemplatesToJson(_KitTemplates instance) =>
    <String, dynamic>{
      'en': instance.en,
      'da': instance.da,
      'gradients': instance.gradients,
      'accents': instance.accents,
      'defaultSessionId': instance.defaultSessionId,
      'version': instance.version,
    };
