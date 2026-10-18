// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_lists.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LabelledId {

 String get id; String get label;
/// Create a copy of LabelledId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelledIdCopyWith<LabelledId> get copyWith => _$LabelledIdCopyWithImpl<LabelledId>(this as LabelledId, _$identity);

  /// Serializes this LabelledId to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LabelledId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelledId&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LabelledId;
  return Object.hash(runtimeType,_this.id,_this.label);
}

@override
String toString() {
  final _this = this as LabelledId;
  return 'LabelledId(id: ${_this.id}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $LabelledIdCopyWith<$Res>  {
  factory $LabelledIdCopyWith(LabelledId value, $Res Function(LabelledId) _then) = _$LabelledIdCopyWithImpl;
@useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class _$LabelledIdCopyWithImpl<$Res>
    implements $LabelledIdCopyWith<$Res> {
  _$LabelledIdCopyWithImpl(this._self, this._then);

  final LabelledId _self;
  final $Res Function(LabelledId) _then;

/// Create a copy of LabelledId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,}) {
  return _then(LabelledId(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LabelledId].
extension LabelledIdPatterns on LabelledId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelledId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelledId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelledId value)  $default,){
final _that = this;
switch (_that) {
case _LabelledId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelledId value)?  $default,){
final _that = this;
switch (_that) {
case _LabelledId() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabelledId() when $default != null:
return $default(_that.id,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label)  $default,) {final _that = this;
switch (_that) {
case _LabelledId():
return $default(_that.id,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label)?  $default,) {final _that = this;
switch (_that) {
case _LabelledId() when $default != null:
return $default(_that.id,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabelledId implements LabelledId {
  const _LabelledId({required this.id, required this.label});
  factory _LabelledId.fromJson(Map<String, dynamic> json) => _$LabelledIdFromJson(json);

@override final  String id;
@override final  String label;

/// Create a copy of LabelledId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelledIdCopyWith<_LabelledId> get copyWith => __$LabelledIdCopyWithImpl<_LabelledId>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabelledIdToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelledId&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label);
}

@override
String toString() {
    return 'LabelledId(id: $id, label: $label)';
}


}

/// @nodoc
abstract mixin class _$LabelledIdCopyWith<$Res> implements $LabelledIdCopyWith<$Res> {
  factory _$LabelledIdCopyWith(_LabelledId value, $Res Function(_LabelledId) _then) = __$LabelledIdCopyWithImpl;
@override @useResult
$Res call({
 String id, String label
});




}
/// @nodoc
class __$LabelledIdCopyWithImpl<$Res>
    implements _$LabelledIdCopyWith<$Res> {
  __$LabelledIdCopyWithImpl(this._self, this._then);

  final _LabelledId _self;
  final $Res Function(_LabelledId) _then;

/// Create a copy of LabelledId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,}) {
  return _then(_LabelledId(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MeetingLocation {

 String get name; int get tables; String get id; String? get shortName;
/// Create a copy of MeetingLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingLocationCopyWith<MeetingLocation> get copyWith => _$MeetingLocationCopyWithImpl<MeetingLocation>(this as MeetingLocation, _$identity);

  /// Serializes this MeetingLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeetingLocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingLocation&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.tables, _this.tables) || other.tables == _this.tables)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shortName, _this.shortName) || other.shortName == _this.shortName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeetingLocation;
  return Object.hash(runtimeType,_this.name,_this.tables,_this.id,_this.shortName);
}

@override
String toString() {
  final _this = this as MeetingLocation;
  return 'MeetingLocation(name: ${_this.name}, tables: ${_this.tables}, id: ${_this.id}, shortName: ${_this.shortName})';
}


}

/// @nodoc
abstract mixin class $MeetingLocationCopyWith<$Res>  {
  factory $MeetingLocationCopyWith(MeetingLocation value, $Res Function(MeetingLocation) _then) = _$MeetingLocationCopyWithImpl;
@useResult
$Res call({
 String name, int tables, String id, String? shortName
});




}
/// @nodoc
class _$MeetingLocationCopyWithImpl<$Res>
    implements $MeetingLocationCopyWith<$Res> {
  _$MeetingLocationCopyWithImpl(this._self, this._then);

  final MeetingLocation _self;
  final $Res Function(MeetingLocation) _then;

/// Create a copy of MeetingLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? tables = null,Object? id = null,Object? shortName = freezed,}) {
  return _then(MeetingLocation(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tables: null == tables ? _self.tables : tables // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingLocation].
extension MeetingLocationPatterns on MeetingLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingLocation value)  $default,){
final _that = this;
switch (_that) {
case _MeetingLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingLocation value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int tables,  String id,  String? shortName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingLocation() when $default != null:
return $default(_that.name,_that.tables,_that.id,_that.shortName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int tables,  String id,  String? shortName)  $default,) {final _that = this;
switch (_that) {
case _MeetingLocation():
return $default(_that.name,_that.tables,_that.id,_that.shortName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int tables,  String id,  String? shortName)?  $default,) {final _that = this;
switch (_that) {
case _MeetingLocation() when $default != null:
return $default(_that.name,_that.tables,_that.id,_that.shortName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeetingLocation extends MeetingLocation {
  const _MeetingLocation({required this.name, required this.tables, this.id = '', this.shortName}): super._();
  factory _MeetingLocation.fromJson(Map<String, dynamic> json) => _$MeetingLocationFromJson(json);

@override final  String name;
@override final  int tables;
@override@JsonKey() final  String id;
@override final  String? shortName;

/// Create a copy of MeetingLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingLocationCopyWith<_MeetingLocation> get copyWith => __$MeetingLocationCopyWithImpl<_MeetingLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeetingLocationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingLocation&&(identical(other.name, name) || other.name == name)&&(identical(other.tables, tables) || other.tables == tables)&&(identical(other.id, id) || other.id == id)&&(identical(other.shortName, shortName) || other.shortName == shortName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,tables,id,shortName);
}

@override
String toString() {
    return 'MeetingLocation(name: $name, tables: $tables, id: $id, shortName: $shortName)';
}


}

/// @nodoc
abstract mixin class _$MeetingLocationCopyWith<$Res> implements $MeetingLocationCopyWith<$Res> {
  factory _$MeetingLocationCopyWith(_MeetingLocation value, $Res Function(_MeetingLocation) _then) = __$MeetingLocationCopyWithImpl;
@override @useResult
$Res call({
 String name, int tables, String id, String? shortName
});




}
/// @nodoc
class __$MeetingLocationCopyWithImpl<$Res>
    implements _$MeetingLocationCopyWith<$Res> {
  __$MeetingLocationCopyWithImpl(this._self, this._then);

  final _MeetingLocation _self;
  final $Res Function(_MeetingLocation) _then;

/// Create a copy of MeetingLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? tables = null,Object? id = null,Object? shortName = freezed,}) {
  return _then(_MeetingLocation(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,tables: null == tables ? _self.tables : tables // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClockPreset {

 int get minutes; String get label;
/// Create a copy of ClockPreset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClockPresetCopyWith<ClockPreset> get copyWith => _$ClockPresetCopyWithImpl<ClockPreset>(this as ClockPreset, _$identity);

  /// Serializes this ClockPreset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClockPreset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClockPreset&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClockPreset;
  return Object.hash(runtimeType,_this.minutes,_this.label);
}

@override
String toString() {
  final _this = this as ClockPreset;
  return 'ClockPreset(minutes: ${_this.minutes}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $ClockPresetCopyWith<$Res>  {
  factory $ClockPresetCopyWith(ClockPreset value, $Res Function(ClockPreset) _then) = _$ClockPresetCopyWithImpl;
@useResult
$Res call({
 int minutes, String label
});




}
/// @nodoc
class _$ClockPresetCopyWithImpl<$Res>
    implements $ClockPresetCopyWith<$Res> {
  _$ClockPresetCopyWithImpl(this._self, this._then);

  final ClockPreset _self;
  final $Res Function(ClockPreset) _then;

/// Create a copy of ClockPreset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minutes = null,Object? label = null,}) {
  return _then(ClockPreset(
minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClockPreset].
extension ClockPresetPatterns on ClockPreset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClockPreset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClockPreset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClockPreset value)  $default,){
final _that = this;
switch (_that) {
case _ClockPreset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClockPreset value)?  $default,){
final _that = this;
switch (_that) {
case _ClockPreset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minutes,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClockPreset() when $default != null:
return $default(_that.minutes,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minutes,  String label)  $default,) {final _that = this;
switch (_that) {
case _ClockPreset():
return $default(_that.minutes,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minutes,  String label)?  $default,) {final _that = this;
switch (_that) {
case _ClockPreset() when $default != null:
return $default(_that.minutes,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClockPreset extends ClockPreset {
  const _ClockPreset({required this.minutes, required this.label}): super._();
  factory _ClockPreset.fromJson(Map<String, dynamic> json) => _$ClockPresetFromJson(json);

@override final  int minutes;
@override final  String label;

/// Create a copy of ClockPreset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClockPresetCopyWith<_ClockPreset> get copyWith => __$ClockPresetCopyWithImpl<_ClockPreset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClockPresetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClockPreset&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minutes,label);
}

@override
String toString() {
    return 'ClockPreset(minutes: $minutes, label: $label)';
}


}

/// @nodoc
abstract mixin class _$ClockPresetCopyWith<$Res> implements $ClockPresetCopyWith<$Res> {
  factory _$ClockPresetCopyWith(_ClockPreset value, $Res Function(_ClockPreset) _then) = __$ClockPresetCopyWithImpl;
@override @useResult
$Res call({
 int minutes, String label
});




}
/// @nodoc
class __$ClockPresetCopyWithImpl<$Res>
    implements _$ClockPresetCopyWith<$Res> {
  __$ClockPresetCopyWithImpl(this._self, this._then);

  final _ClockPreset _self;
  final $Res Function(_ClockPreset) _then;

/// Create a copy of ClockPreset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minutes = null,Object? label = null,}) {
  return _then(_ClockPreset(
minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EventLists {

 List<LabelledId> get tracks; List<LabelledId> get interests; List<LabelledId> get groups; List<LabelledId> get workTypes; List<String> get ratingTags; List<String> get quickReplies; List<int> get meetingSlots; List<MeetingLocation> get locations; List<ClockPreset> get clocks;
/// Create a copy of EventLists
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventListsCopyWith<EventLists> get copyWith => _$EventListsCopyWithImpl<EventLists>(this as EventLists, _$identity);

  /// Serializes this EventLists to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventLists;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventLists&&const DeepCollectionEquality().equals(other.tracks, _this.tracks)&&const DeepCollectionEquality().equals(other.interests, _this.interests)&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&const DeepCollectionEquality().equals(other.workTypes, _this.workTypes)&&const DeepCollectionEquality().equals(other.ratingTags, _this.ratingTags)&&const DeepCollectionEquality().equals(other.quickReplies, _this.quickReplies)&&const DeepCollectionEquality().equals(other.meetingSlots, _this.meetingSlots)&&const DeepCollectionEquality().equals(other.locations, _this.locations)&&const DeepCollectionEquality().equals(other.clocks, _this.clocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventLists;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tracks),const DeepCollectionEquality().hash(_this.interests),const DeepCollectionEquality().hash(_this.groups),const DeepCollectionEquality().hash(_this.workTypes),const DeepCollectionEquality().hash(_this.ratingTags),const DeepCollectionEquality().hash(_this.quickReplies),const DeepCollectionEquality().hash(_this.meetingSlots),const DeepCollectionEquality().hash(_this.locations),const DeepCollectionEquality().hash(_this.clocks));
}

@override
String toString() {
  final _this = this as EventLists;
  return 'EventLists(tracks: ${_this.tracks}, interests: ${_this.interests}, groups: ${_this.groups}, workTypes: ${_this.workTypes}, ratingTags: ${_this.ratingTags}, quickReplies: ${_this.quickReplies}, meetingSlots: ${_this.meetingSlots}, locations: ${_this.locations}, clocks: ${_this.clocks})';
}


}

/// @nodoc
abstract mixin class $EventListsCopyWith<$Res>  {
  factory $EventListsCopyWith(EventLists value, $Res Function(EventLists) _then) = _$EventListsCopyWithImpl;
@useResult
$Res call({
 List<LabelledId> tracks, List<LabelledId> interests, List<LabelledId> groups, List<LabelledId> workTypes, List<String> ratingTags, List<String> quickReplies, List<int> meetingSlots, List<MeetingLocation> locations, List<ClockPreset> clocks
});




}
/// @nodoc
class _$EventListsCopyWithImpl<$Res>
    implements $EventListsCopyWith<$Res> {
  _$EventListsCopyWithImpl(this._self, this._then);

  final EventLists _self;
  final $Res Function(EventLists) _then;

/// Create a copy of EventLists
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tracks = null,Object? interests = null,Object? groups = null,Object? workTypes = null,Object? ratingTags = null,Object? quickReplies = null,Object? meetingSlots = null,Object? locations = null,Object? clocks = null,}) {
  return _then(EventLists(
tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,workTypes: null == workTypes ? _self.workTypes : workTypes // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,ratingTags: null == ratingTags ? _self.ratingTags : ratingTags // ignore: cast_nullable_to_non_nullable
as List<String>,quickReplies: null == quickReplies ? _self.quickReplies : quickReplies // ignore: cast_nullable_to_non_nullable
as List<String>,meetingSlots: null == meetingSlots ? _self.meetingSlots : meetingSlots // ignore: cast_nullable_to_non_nullable
as List<int>,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<MeetingLocation>,clocks: null == clocks ? _self.clocks : clocks // ignore: cast_nullable_to_non_nullable
as List<ClockPreset>,
  ));
}

}


/// Adds pattern-matching-related methods to [EventLists].
extension EventListsPatterns on EventLists {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventLists value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventLists() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventLists value)  $default,){
final _that = this;
switch (_that) {
case _EventLists():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventLists value)?  $default,){
final _that = this;
switch (_that) {
case _EventLists() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LabelledId> tracks,  List<LabelledId> interests,  List<LabelledId> groups,  List<LabelledId> workTypes,  List<String> ratingTags,  List<String> quickReplies,  List<int> meetingSlots,  List<MeetingLocation> locations,  List<ClockPreset> clocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventLists() when $default != null:
return $default(_that.tracks,_that.interests,_that.groups,_that.workTypes,_that.ratingTags,_that.quickReplies,_that.meetingSlots,_that.locations,_that.clocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LabelledId> tracks,  List<LabelledId> interests,  List<LabelledId> groups,  List<LabelledId> workTypes,  List<String> ratingTags,  List<String> quickReplies,  List<int> meetingSlots,  List<MeetingLocation> locations,  List<ClockPreset> clocks)  $default,) {final _that = this;
switch (_that) {
case _EventLists():
return $default(_that.tracks,_that.interests,_that.groups,_that.workTypes,_that.ratingTags,_that.quickReplies,_that.meetingSlots,_that.locations,_that.clocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LabelledId> tracks,  List<LabelledId> interests,  List<LabelledId> groups,  List<LabelledId> workTypes,  List<String> ratingTags,  List<String> quickReplies,  List<int> meetingSlots,  List<MeetingLocation> locations,  List<ClockPreset> clocks)?  $default,) {final _that = this;
switch (_that) {
case _EventLists() when $default != null:
return $default(_that.tracks,_that.interests,_that.groups,_that.workTypes,_that.ratingTags,_that.quickReplies,_that.meetingSlots,_that.locations,_that.clocks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventLists extends EventLists {
  const _EventLists({ List<LabelledId> tracks = const <LabelledId>[],  List<LabelledId> interests = const <LabelledId>[],  List<LabelledId> groups = const <LabelledId>[],  List<LabelledId> workTypes = const <LabelledId>[],  List<String> ratingTags = const <String>[],  List<String> quickReplies = const <String>[],  List<int> meetingSlots = const <int>[],  List<MeetingLocation> locations = const <MeetingLocation>[],  List<ClockPreset> clocks = const <ClockPreset>[]}): _tracks = tracks,_interests = interests,_groups = groups,_workTypes = workTypes,_ratingTags = ratingTags,_quickReplies = quickReplies,_meetingSlots = meetingSlots,_locations = locations,_clocks = clocks,super._();
  factory _EventLists.fromJson(Map<String, dynamic> json) => _$EventListsFromJson(json);

 final  List<LabelledId> _tracks;
@override@JsonKey() List<LabelledId> get tracks {
  if (_tracks is EqualUnmodifiableListView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tracks);
}

 final  List<LabelledId> _interests;
@override@JsonKey() List<LabelledId> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

 final  List<LabelledId> _groups;
@override@JsonKey() List<LabelledId> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

 final  List<LabelledId> _workTypes;
@override@JsonKey() List<LabelledId> get workTypes {
  if (_workTypes is EqualUnmodifiableListView) return _workTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workTypes);
}

 final  List<String> _ratingTags;
@override@JsonKey() List<String> get ratingTags {
  if (_ratingTags is EqualUnmodifiableListView) return _ratingTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ratingTags);
}

 final  List<String> _quickReplies;
@override@JsonKey() List<String> get quickReplies {
  if (_quickReplies is EqualUnmodifiableListView) return _quickReplies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quickReplies);
}

 final  List<int> _meetingSlots;
@override@JsonKey() List<int> get meetingSlots {
  if (_meetingSlots is EqualUnmodifiableListView) return _meetingSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meetingSlots);
}

 final  List<MeetingLocation> _locations;
@override@JsonKey() List<MeetingLocation> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}

 final  List<ClockPreset> _clocks;
@override@JsonKey() List<ClockPreset> get clocks {
  if (_clocks is EqualUnmodifiableListView) return _clocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clocks);
}


/// Create a copy of EventLists
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventListsCopyWith<_EventLists> get copyWith => __$EventListsCopyWithImpl<_EventLists>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventListsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventLists&&const DeepCollectionEquality().equals(other.tracks, _tracks)&&const DeepCollectionEquality().equals(other.interests, _interests)&&const DeepCollectionEquality().equals(other.groups, _groups)&&const DeepCollectionEquality().equals(other.workTypes, _workTypes)&&const DeepCollectionEquality().equals(other.ratingTags, _ratingTags)&&const DeepCollectionEquality().equals(other.quickReplies, _quickReplies)&&const DeepCollectionEquality().equals(other.meetingSlots, _meetingSlots)&&const DeepCollectionEquality().equals(other.locations, _locations)&&const DeepCollectionEquality().equals(other.clocks, _clocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tracks),const DeepCollectionEquality().hash(_interests),const DeepCollectionEquality().hash(_groups),const DeepCollectionEquality().hash(_workTypes),const DeepCollectionEquality().hash(_ratingTags),const DeepCollectionEquality().hash(_quickReplies),const DeepCollectionEquality().hash(_meetingSlots),const DeepCollectionEquality().hash(_locations),const DeepCollectionEquality().hash(_clocks));
}

@override
String toString() {
    return 'EventLists(tracks: $tracks, interests: $interests, groups: $groups, workTypes: $workTypes, ratingTags: $ratingTags, quickReplies: $quickReplies, meetingSlots: $meetingSlots, locations: $locations, clocks: $clocks)';
}


}

/// @nodoc
abstract mixin class _$EventListsCopyWith<$Res> implements $EventListsCopyWith<$Res> {
  factory _$EventListsCopyWith(_EventLists value, $Res Function(_EventLists) _then) = __$EventListsCopyWithImpl;
@override @useResult
$Res call({
 List<LabelledId> tracks, List<LabelledId> interests, List<LabelledId> groups, List<LabelledId> workTypes, List<String> ratingTags, List<String> quickReplies, List<int> meetingSlots, List<MeetingLocation> locations, List<ClockPreset> clocks
});




}
/// @nodoc
class __$EventListsCopyWithImpl<$Res>
    implements _$EventListsCopyWith<$Res> {
  __$EventListsCopyWithImpl(this._self, this._then);

  final _EventLists _self;
  final $Res Function(_EventLists) _then;

/// Create a copy of EventLists
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tracks = null,Object? interests = null,Object? groups = null,Object? workTypes = null,Object? ratingTags = null,Object? quickReplies = null,Object? meetingSlots = null,Object? locations = null,Object? clocks = null,}) {
  return _then(_EventLists(
tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,workTypes: null == workTypes ? _self._workTypes : workTypes // ignore: cast_nullable_to_non_nullable
as List<LabelledId>,ratingTags: null == ratingTags ? _self._ratingTags : ratingTags // ignore: cast_nullable_to_non_nullable
as List<String>,quickReplies: null == quickReplies ? _self._quickReplies : quickReplies // ignore: cast_nullable_to_non_nullable
as List<String>,meetingSlots: null == meetingSlots ? _self._meetingSlots : meetingSlots // ignore: cast_nullable_to_non_nullable
as List<int>,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<MeetingLocation>,clocks: null == clocks ? _self._clocks : clocks // ignore: cast_nullable_to_non_nullable
as List<ClockPreset>,
  ));
}


}

// dart format on
