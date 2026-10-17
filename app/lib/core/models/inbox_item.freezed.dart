// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inbox_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InboxItem {

 String get id; InboxKind get kind; String get title; String get body; DateTime get createdAt; String get atLabel; bool get read; String? get sessionId; String? get personId; String? get sponsor; String? get deepLink; String? get pushId;
/// Create a copy of InboxItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InboxItemCopyWith<InboxItem> get copyWith => _$InboxItemCopyWithImpl<InboxItem>(this as InboxItem, _$identity);

  /// Serializes this InboxItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InboxItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InboxItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.atLabel, _this.atLabel) || other.atLabel == _this.atLabel)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.personId, _this.personId) || other.personId == _this.personId)&&(identical(other.sponsor, _this.sponsor) || other.sponsor == _this.sponsor)&&(identical(other.deepLink, _this.deepLink) || other.deepLink == _this.deepLink)&&(identical(other.pushId, _this.pushId) || other.pushId == _this.pushId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InboxItem;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.title,_this.body,_this.createdAt,_this.atLabel,_this.read,_this.sessionId,_this.personId,_this.sponsor,_this.deepLink,_this.pushId);
}

@override
String toString() {
  final _this = this as InboxItem;
  return 'InboxItem(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, body: ${_this.body}, createdAt: ${_this.createdAt}, atLabel: ${_this.atLabel}, read: ${_this.read}, sessionId: ${_this.sessionId}, personId: ${_this.personId}, sponsor: ${_this.sponsor}, deepLink: ${_this.deepLink}, pushId: ${_this.pushId})';
}


}

/// @nodoc
abstract mixin class $InboxItemCopyWith<$Res>  {
  factory $InboxItemCopyWith(InboxItem value, $Res Function(InboxItem) _then) = _$InboxItemCopyWithImpl;
@useResult
$Res call({
 String id, InboxKind kind, String title, String body, DateTime createdAt, String atLabel, bool read, String? sessionId, String? personId, String? sponsor, String? deepLink, String? pushId
});




}
/// @nodoc
class _$InboxItemCopyWithImpl<$Res>
    implements $InboxItemCopyWith<$Res> {
  _$InboxItemCopyWithImpl(this._self, this._then);

  final InboxItem _self;
  final $Res Function(InboxItem) _then;

/// Create a copy of InboxItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? body = null,Object? createdAt = null,Object? atLabel = null,Object? read = null,Object? sessionId = freezed,Object? personId = freezed,Object? sponsor = freezed,Object? deepLink = freezed,Object? pushId = freezed,}) {
  return _then(InboxItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as InboxKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,atLabel: null == atLabel ? _self.atLabel : atLabel // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,personId: freezed == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String?,sponsor: freezed == sponsor ? _self.sponsor : sponsor // ignore: cast_nullable_to_non_nullable
as String?,deepLink: freezed == deepLink ? _self.deepLink : deepLink // ignore: cast_nullable_to_non_nullable
as String?,pushId: freezed == pushId ? _self.pushId : pushId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InboxItem].
extension InboxItemPatterns on InboxItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InboxItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InboxItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InboxItem value)  $default,){
final _that = this;
switch (_that) {
case _InboxItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InboxItem value)?  $default,){
final _that = this;
switch (_that) {
case _InboxItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  InboxKind kind,  String title,  String body,  DateTime createdAt,  String atLabel,  bool read,  String? sessionId,  String? personId,  String? sponsor,  String? deepLink,  String? pushId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InboxItem() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.body,_that.createdAt,_that.atLabel,_that.read,_that.sessionId,_that.personId,_that.sponsor,_that.deepLink,_that.pushId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  InboxKind kind,  String title,  String body,  DateTime createdAt,  String atLabel,  bool read,  String? sessionId,  String? personId,  String? sponsor,  String? deepLink,  String? pushId)  $default,) {final _that = this;
switch (_that) {
case _InboxItem():
return $default(_that.id,_that.kind,_that.title,_that.body,_that.createdAt,_that.atLabel,_that.read,_that.sessionId,_that.personId,_that.sponsor,_that.deepLink,_that.pushId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  InboxKind kind,  String title,  String body,  DateTime createdAt,  String atLabel,  bool read,  String? sessionId,  String? personId,  String? sponsor,  String? deepLink,  String? pushId)?  $default,) {final _that = this;
switch (_that) {
case _InboxItem() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.body,_that.createdAt,_that.atLabel,_that.read,_that.sessionId,_that.personId,_that.sponsor,_that.deepLink,_that.pushId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InboxItem extends InboxItem {
  const _InboxItem({required this.id, required this.kind, required this.title, required this.body, required this.createdAt, this.atLabel = '', this.read = false, this.sessionId, this.personId, this.sponsor, this.deepLink, this.pushId}): super._();
  factory _InboxItem.fromJson(Map<String, dynamic> json) => _$InboxItemFromJson(json);

@override final  String id;
@override final  InboxKind kind;
@override final  String title;
@override final  String body;
@override final  DateTime createdAt;
@override@JsonKey() final  String atLabel;
@override@JsonKey() final  bool read;
@override final  String? sessionId;
@override final  String? personId;
@override final  String? sponsor;
@override final  String? deepLink;
@override final  String? pushId;

/// Create a copy of InboxItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InboxItemCopyWith<_InboxItem> get copyWith => __$InboxItemCopyWithImpl<_InboxItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InboxItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InboxItem&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.atLabel, atLabel) || other.atLabel == atLabel)&&(identical(other.read, read) || other.read == read)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.personId, personId) || other.personId == personId)&&(identical(other.sponsor, sponsor) || other.sponsor == sponsor)&&(identical(other.deepLink, deepLink) || other.deepLink == deepLink)&&(identical(other.pushId, pushId) || other.pushId == pushId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,title,body,createdAt,atLabel,read,sessionId,personId,sponsor,deepLink,pushId);
}

@override
String toString() {
    return 'InboxItem(id: $id, kind: $kind, title: $title, body: $body, createdAt: $createdAt, atLabel: $atLabel, read: $read, sessionId: $sessionId, personId: $personId, sponsor: $sponsor, deepLink: $deepLink, pushId: $pushId)';
}


}

/// @nodoc
abstract mixin class _$InboxItemCopyWith<$Res> implements $InboxItemCopyWith<$Res> {
  factory _$InboxItemCopyWith(_InboxItem value, $Res Function(_InboxItem) _then) = __$InboxItemCopyWithImpl;
@override @useResult
$Res call({
 String id, InboxKind kind, String title, String body, DateTime createdAt, String atLabel, bool read, String? sessionId, String? personId, String? sponsor, String? deepLink, String? pushId
});




}
/// @nodoc
class __$InboxItemCopyWithImpl<$Res>
    implements _$InboxItemCopyWith<$Res> {
  __$InboxItemCopyWithImpl(this._self, this._then);

  final _InboxItem _self;
  final $Res Function(_InboxItem) _then;

/// Create a copy of InboxItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? body = null,Object? createdAt = null,Object? atLabel = null,Object? read = null,Object? sessionId = freezed,Object? personId = freezed,Object? sponsor = freezed,Object? deepLink = freezed,Object? pushId = freezed,}) {
  return _then(_InboxItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as InboxKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,atLabel: null == atLabel ? _self.atLabel : atLabel // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,personId: freezed == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String?,sponsor: freezed == sponsor ? _self.sponsor : sponsor // ignore: cast_nullable_to_non_nullable
as String?,deepLink: freezed == deepLink ? _self.deepLink : deepLink // ignore: cast_nullable_to_non_nullable
as String?,pushId: freezed == pushId ? _self.pushId : pushId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
