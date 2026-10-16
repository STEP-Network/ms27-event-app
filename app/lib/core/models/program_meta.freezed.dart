// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program_meta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StageInfo {

 String get id; String get slug; String get name; String get kind; String? get colour; int get sortOrder;
/// Create a copy of StageInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StageInfoCopyWith<StageInfo> get copyWith => _$StageInfoCopyWithImpl<StageInfo>(this as StageInfo, _$identity);

  /// Serializes this StageInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StageInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StageInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.colour, _this.colour) || other.colour == _this.colour)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StageInfo;
  return Object.hash(runtimeType,_this.id,_this.slug,_this.name,_this.kind,_this.colour,_this.sortOrder);
}

@override
String toString() {
  final _this = this as StageInfo;
  return 'StageInfo(id: ${_this.id}, slug: ${_this.slug}, name: ${_this.name}, kind: ${_this.kind}, colour: ${_this.colour}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $StageInfoCopyWith<$Res>  {
  factory $StageInfoCopyWith(StageInfo value, $Res Function(StageInfo) _then) = _$StageInfoCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String name, String kind, String? colour, int sortOrder
});




}
/// @nodoc
class _$StageInfoCopyWithImpl<$Res>
    implements $StageInfoCopyWith<$Res> {
  _$StageInfoCopyWithImpl(this._self, this._then);

  final StageInfo _self;
  final $Res Function(StageInfo) _then;

/// Create a copy of StageInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? kind = null,Object? colour = freezed,Object? sortOrder = null,}) {
  return _then(StageInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,colour: freezed == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StageInfo].
extension StageInfoPatterns on StageInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StageInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StageInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StageInfo value)  $default,){
final _that = this;
switch (_that) {
case _StageInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StageInfo value)?  $default,){
final _that = this;
switch (_that) {
case _StageInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String kind,  String? colour,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StageInfo() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.kind,_that.colour,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String name,  String kind,  String? colour,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _StageInfo():
return $default(_that.id,_that.slug,_that.name,_that.kind,_that.colour,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String name,  String kind,  String? colour,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _StageInfo() when $default != null:
return $default(_that.id,_that.slug,_that.name,_that.kind,_that.colour,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StageInfo implements StageInfo {
  const _StageInfo({required this.id, required this.slug, required this.name, required this.kind, this.colour, this.sortOrder = 0});
  factory _StageInfo.fromJson(Map<String, dynamic> json) => _$StageInfoFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String name;
@override final  String kind;
@override final  String? colour;
@override@JsonKey() final  int sortOrder;

/// Create a copy of StageInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StageInfoCopyWith<_StageInfo> get copyWith => __$StageInfoCopyWithImpl<_StageInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StageInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StageInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.colour, colour) || other.colour == colour)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,slug,name,kind,colour,sortOrder);
}

@override
String toString() {
    return 'StageInfo(id: $id, slug: $slug, name: $name, kind: $kind, colour: $colour, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$StageInfoCopyWith<$Res> implements $StageInfoCopyWith<$Res> {
  factory _$StageInfoCopyWith(_StageInfo value, $Res Function(_StageInfo) _then) = __$StageInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String name, String kind, String? colour, int sortOrder
});




}
/// @nodoc
class __$StageInfoCopyWithImpl<$Res>
    implements _$StageInfoCopyWith<$Res> {
  __$StageInfoCopyWithImpl(this._self, this._then);

  final _StageInfo _self;
  final $Res Function(_StageInfo) _then;

/// Create a copy of StageInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? name = null,Object? kind = null,Object? colour = freezed,Object? sortOrder = null,}) {
  return _then(_StageInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,colour: freezed == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SpeakerInfo {

 String get id; String get name; String get title; String get company; String? get photoUrl; String? get bio;
/// Create a copy of SpeakerInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeakerInfoCopyWith<SpeakerInfo> get copyWith => _$SpeakerInfoCopyWithImpl<SpeakerInfo>(this as SpeakerInfo, _$identity);

  /// Serializes this SpeakerInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpeakerInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeakerInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.bio, _this.bio) || other.bio == _this.bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpeakerInfo;
  return Object.hash(runtimeType,_this.id,_this.name,_this.title,_this.company,_this.photoUrl,_this.bio);
}

@override
String toString() {
  final _this = this as SpeakerInfo;
  return 'SpeakerInfo(id: ${_this.id}, name: ${_this.name}, title: ${_this.title}, company: ${_this.company}, photoUrl: ${_this.photoUrl}, bio: ${_this.bio})';
}


}

/// @nodoc
abstract mixin class $SpeakerInfoCopyWith<$Res>  {
  factory $SpeakerInfoCopyWith(SpeakerInfo value, $Res Function(SpeakerInfo) _then) = _$SpeakerInfoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String title, String company, String? photoUrl, String? bio
});




}
/// @nodoc
class _$SpeakerInfoCopyWithImpl<$Res>
    implements $SpeakerInfoCopyWith<$Res> {
  _$SpeakerInfoCopyWithImpl(this._self, this._then);

  final SpeakerInfo _self;
  final $Res Function(SpeakerInfo) _then;

/// Create a copy of SpeakerInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? title = null,Object? company = null,Object? photoUrl = freezed,Object? bio = freezed,}) {
  return _then(SpeakerInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeakerInfo].
extension SpeakerInfoPatterns on SpeakerInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeakerInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeakerInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeakerInfo value)  $default,){
final _that = this;
switch (_that) {
case _SpeakerInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeakerInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SpeakerInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String title,  String company,  String? photoUrl,  String? bio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeakerInfo() when $default != null:
return $default(_that.id,_that.name,_that.title,_that.company,_that.photoUrl,_that.bio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String title,  String company,  String? photoUrl,  String? bio)  $default,) {final _that = this;
switch (_that) {
case _SpeakerInfo():
return $default(_that.id,_that.name,_that.title,_that.company,_that.photoUrl,_that.bio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String title,  String company,  String? photoUrl,  String? bio)?  $default,) {final _that = this;
switch (_that) {
case _SpeakerInfo() when $default != null:
return $default(_that.id,_that.name,_that.title,_that.company,_that.photoUrl,_that.bio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpeakerInfo implements SpeakerInfo {
  const _SpeakerInfo({required this.id, required this.name, this.title = '', this.company = '', this.photoUrl, this.bio});
  factory _SpeakerInfo.fromJson(Map<String, dynamic> json) => _$SpeakerInfoFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String title;
@override@JsonKey() final  String company;
@override final  String? photoUrl;
@override final  String? bio;

/// Create a copy of SpeakerInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeakerInfoCopyWith<_SpeakerInfo> get copyWith => __$SpeakerInfoCopyWithImpl<_SpeakerInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpeakerInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeakerInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.company, company) || other.company == company)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.bio, bio) || other.bio == bio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,title,company,photoUrl,bio);
}

@override
String toString() {
    return 'SpeakerInfo(id: $id, name: $name, title: $title, company: $company, photoUrl: $photoUrl, bio: $bio)';
}


}

/// @nodoc
abstract mixin class _$SpeakerInfoCopyWith<$Res> implements $SpeakerInfoCopyWith<$Res> {
  factory _$SpeakerInfoCopyWith(_SpeakerInfo value, $Res Function(_SpeakerInfo) _then) = __$SpeakerInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String title, String company, String? photoUrl, String? bio
});




}
/// @nodoc
class __$SpeakerInfoCopyWithImpl<$Res>
    implements _$SpeakerInfoCopyWith<$Res> {
  __$SpeakerInfoCopyWithImpl(this._self, this._then);

  final _SpeakerInfo _self;
  final $Res Function(_SpeakerInfo) _then;

/// Create a copy of SpeakerInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? title = null,Object? company = null,Object? photoUrl = freezed,Object? bio = freezed,}) {
  return _then(_SpeakerInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
