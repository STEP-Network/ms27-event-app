import 'package:freezed_annotation/freezed_annotation.dart';

part 'promo.freezed.dart';
part 'promo.g.dart';

enum PromoItemType {
  @JsonValue('logo')
  logo,
  @JsonValue('txt')
  text,
}

/// One logo or text mark in a partner-strip group. [width] is the logo width at the
/// strip's 20 px height.
@freezed
abstract class PromoItem with _$PromoItem {
  const factory PromoItem({
    required PromoItemType type,
    required String value,
    double? width,
  }) = _PromoItem;

  factory PromoItem.fromJson(Map<String, Object?> json) => _$PromoItemFromJson(json);

  /// `["logo", "step", 86]` or `["txt", "CONCEPT X"]`.
  factory PromoItem.fromPrototypeJson(List<Object?> j) => PromoItem(
    type: j[0] == 'logo' ? PromoItemType.logo : PromoItemType.text,
    value: j[1]! as String,
    width: j.length > 2 ? (j[2]! as num).toDouble() : null,
  );
}

/// `{lab, items}`: "Presented by" / "Main sponsor" / "In collaboration with".
@freezed
abstract class PromoGroup with _$PromoGroup {
  const PromoGroup._();

  const factory PromoGroup({
    required String label,
    required List<PromoItem> items,
    @Default(1) int weight,
    String? link,
  }) = _PromoGroup;

  factory PromoGroup.fromJson(Map<String, Object?> json) => _$PromoGroupFromJson(json);

  factory PromoGroup.fromPrototypeJson(Map<String, Object?> j) => PromoGroup(
    label: j['lab']! as String,
    items: [for (final i in j['items']! as List) PromoItem.fromPrototypeJson(i as List<Object?>)],
  );

  String get accessibilityLabel => '$label: ${items.map((i) => i.value).join(', ')}';
}
