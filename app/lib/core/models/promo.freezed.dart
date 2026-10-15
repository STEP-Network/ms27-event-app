// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PromoItem {

 PromoItemType get type; String get value; double? get width;
/// Create a copy of PromoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromoItemCopyWith<PromoItem> get copyWith => _$PromoItemCopyWithImpl<PromoItem>(this as PromoItem, _$identity);

  /// Serializes this PromoItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PromoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromoItem&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.width, _this.width) || other.width == _this.width));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PromoItem;
  return Object.hash(runtimeType,_this.type,_this.value,_this.width);
}

@override
String toString() {
  final _this = this as PromoItem;
  return 'PromoItem(type: ${_this.type}, value: ${_this.value}, width: ${_this.width})';
}


}

/// @nodoc
abstract mixin class $PromoItemCopyWith<$Res>  {
  factory $PromoItemCopyWith(PromoItem value, $Res Function(PromoItem) _then) = _$PromoItemCopyWithImpl;
@useResult
$Res call({
 PromoItemType type, String value, double? width
});




}
/// @nodoc
class _$PromoItemCopyWithImpl<$Res>
    implements $PromoItemCopyWith<$Res> {
  _$PromoItemCopyWithImpl(this._self, this._then);

  final PromoItem _self;
  final $Res Function(PromoItem) _then;

/// Create a copy of PromoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? value = null,Object? width = freezed,}) {
  return _then(PromoItem(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PromoItemType,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [PromoItem].
extension PromoItemPatterns on PromoItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromoItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromoItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromoItem value)  $default,){
final _that = this;
switch (_that) {
case _PromoItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromoItem value)?  $default,){
final _that = this;
switch (_that) {
case _PromoItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PromoItemType type,  String value,  double? width)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromoItem() when $default != null:
return $default(_that.type,_that.value,_that.width);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PromoItemType type,  String value,  double? width)  $default,) {final _that = this;
switch (_that) {
case _PromoItem():
return $default(_that.type,_that.value,_that.width);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PromoItemType type,  String value,  double? width)?  $default,) {final _that = this;
switch (_that) {
case _PromoItem() when $default != null:
return $default(_that.type,_that.value,_that.width);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PromoItem implements PromoItem {
  const _PromoItem({required this.type, required this.value, this.width});
  factory _PromoItem.fromJson(Map<String, dynamic> json) => _$PromoItemFromJson(json);

@override final  PromoItemType type;
@override final  String value;
@override final  double? width;

/// Create a copy of PromoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromoItemCopyWith<_PromoItem> get copyWith => __$PromoItemCopyWithImpl<_PromoItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromoItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromoItem&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value)&&(identical(other.width, width) || other.width == width));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,value,width);
}

@override
String toString() {
    return 'PromoItem(type: $type, value: $value, width: $width)';
}


}

/// @nodoc
abstract mixin class _$PromoItemCopyWith<$Res> implements $PromoItemCopyWith<$Res> {
  factory _$PromoItemCopyWith(_PromoItem value, $Res Function(_PromoItem) _then) = __$PromoItemCopyWithImpl;
@override @useResult
$Res call({
 PromoItemType type, String value, double? width
});




}
/// @nodoc
class __$PromoItemCopyWithImpl<$Res>
    implements _$PromoItemCopyWith<$Res> {
  __$PromoItemCopyWithImpl(this._self, this._then);

  final _PromoItem _self;
  final $Res Function(_PromoItem) _then;

/// Create a copy of PromoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? value = null,Object? width = freezed,}) {
  return _then(_PromoItem(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PromoItemType,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$PromoGroup {

 String get label; List<PromoItem> get items; int get weight; String? get link;
/// Create a copy of PromoGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromoGroupCopyWith<PromoGroup> get copyWith => _$PromoGroupCopyWithImpl<PromoGroup>(this as PromoGroup, _$identity);

  /// Serializes this PromoGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PromoGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromoGroup&&(identical(other.label, _this.label) || other.label == _this.label)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.link, _this.link) || other.link == _this.link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PromoGroup;
  return Object.hash(runtimeType,_this.label,const DeepCollectionEquality().hash(_this.items),_this.weight,_this.link);
}

@override
String toString() {
  final _this = this as PromoGroup;
  return 'PromoGroup(label: ${_this.label}, items: ${_this.items}, weight: ${_this.weight}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $PromoGroupCopyWith<$Res>  {
  factory $PromoGroupCopyWith(PromoGroup value, $Res Function(PromoGroup) _then) = _$PromoGroupCopyWithImpl;
@useResult
$Res call({
 String label, List<PromoItem> items, int weight, String? link
});




}
/// @nodoc
class _$PromoGroupCopyWithImpl<$Res>
    implements $PromoGroupCopyWith<$Res> {
  _$PromoGroupCopyWithImpl(this._self, this._then);

  final PromoGroup _self;
  final $Res Function(PromoGroup) _then;

/// Create a copy of PromoGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? items = null,Object? weight = null,Object? link = freezed,}) {
  return _then(PromoGroup(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PromoItem>,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PromoGroup].
extension PromoGroupPatterns on PromoGroup {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromoGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromoGroup() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromoGroup value)  $default,){
final _that = this;
switch (_that) {
case _PromoGroup():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromoGroup value)?  $default,){
final _that = this;
switch (_that) {
case _PromoGroup() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  List<PromoItem> items,  int weight,  String? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromoGroup() when $default != null:
return $default(_that.label,_that.items,_that.weight,_that.link);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  List<PromoItem> items,  int weight,  String? link)  $default,) {final _that = this;
switch (_that) {
case _PromoGroup():
return $default(_that.label,_that.items,_that.weight,_that.link);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  List<PromoItem> items,  int weight,  String? link)?  $default,) {final _that = this;
switch (_that) {
case _PromoGroup() when $default != null:
return $default(_that.label,_that.items,_that.weight,_that.link);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PromoGroup extends PromoGroup {
  const _PromoGroup({required this.label, required  List<PromoItem> items, this.weight = 1, this.link}): _items = items,super._();
  factory _PromoGroup.fromJson(Map<String, dynamic> json) => _$PromoGroupFromJson(json);

@override final  String label;
 final  List<PromoItem> _items;
@override List<PromoItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int weight;
@override final  String? link;

/// Create a copy of PromoGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromoGroupCopyWith<_PromoGroup> get copyWith => __$PromoGroupCopyWithImpl<_PromoGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromoGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromoGroup&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,const DeepCollectionEquality().hash(_items),weight,link);
}

@override
String toString() {
    return 'PromoGroup(label: $label, items: $items, weight: $weight, link: $link)';
}


}

/// @nodoc
abstract mixin class _$PromoGroupCopyWith<$Res> implements $PromoGroupCopyWith<$Res> {
  factory _$PromoGroupCopyWith(_PromoGroup value, $Res Function(_PromoGroup) _then) = __$PromoGroupCopyWithImpl;
@override @useResult
$Res call({
 String label, List<PromoItem> items, int weight, String? link
});




}
/// @nodoc
class __$PromoGroupCopyWithImpl<$Res>
    implements _$PromoGroupCopyWith<$Res> {
  __$PromoGroupCopyWithImpl(this._self, this._then);

  final _PromoGroup _self;
  final $Res Function(_PromoGroup) _then;

/// Create a copy of PromoGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? items = null,Object? weight = null,Object? link = freezed,}) {
  return _then(_PromoGroup(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PromoItem>,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
