// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KitVariant _$KitVariantFromJson(Map<String, dynamic> json) => _KitVariant(
  kicker: json['kicker'] as String,
  headline: json['headline'] as String,
  subtitle: json['subtitle'] as String,
  label: json['label'] as String,
);

Map<String, dynamic> _$KitVariantToJson(_KitVariant instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'headline': instance.headline,
      'subtitle': instance.subtitle,
      'label': instance.label,
    };

_KitLanguage _$KitLanguageFromJson(Map<String, dynamic> json) => _KitLanguage(
  date: json['date'] as String,
  venue: json['venue'] as String,
  variants: (json['variants'] as List<dynamic>)
      .map((e) => KitVariant.fromJson(e as Map<String, dynamic>))
      .toList(),
  posts: (json['posts'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$KitLanguageToJson(_KitLanguage instance) =>
    <String, dynamic>{
      'date': instance.date,
      'venue': instance.venue,
      'variants': instance.variants,
      'posts': instance.posts,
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
);

Map<String, dynamic> _$KitTemplatesToJson(_KitTemplates instance) =>
    <String, dynamic>{
      'en': instance.en,
      'da': instance.da,
      'gradients': instance.gradients,
      'accents': instance.accents,
    };
