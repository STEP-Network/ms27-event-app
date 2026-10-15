// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PromoItem _$PromoItemFromJson(Map<String, dynamic> json) => _PromoItem(
  type: $enumDecode(_$PromoItemTypeEnumMap, json['type']),
  value: json['value'] as String,
  width: (json['width'] as num?)?.toDouble(),
);

Map<String, dynamic> _$PromoItemToJson(_PromoItem instance) =>
    <String, dynamic>{
      'type': _$PromoItemTypeEnumMap[instance.type]!,
      'value': instance.value,
      'width': instance.width,
    };

const _$PromoItemTypeEnumMap = {
  PromoItemType.logo: 'logo',
  PromoItemType.text: 'txt',
};

_PromoGroup _$PromoGroupFromJson(Map<String, dynamic> json) => _PromoGroup(
  label: json['label'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => PromoItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  weight: (json['weight'] as num?)?.toInt() ?? 1,
  link: json['link'] as String?,
);

Map<String, dynamic> _$PromoGroupToJson(_PromoGroup instance) =>
    <String, dynamic>{
      'label': instance.label,
      'items': instance.items,
      'weight': instance.weight,
      'link': instance.link,
    };
