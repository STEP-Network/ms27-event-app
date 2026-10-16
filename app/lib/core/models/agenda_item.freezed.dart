// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agenda_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgendaItem {

 String get sessionId; AgendaKind get kind; bool get pending; int? get waitlistPosition;
/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AgendaItemCopyWith<AgendaItem> get copyWith => _$AgendaItemCopyWithImpl<AgendaItem>(this as AgendaItem, _$identity);

  /// Serializes this AgendaItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AgendaItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgendaItem&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.waitlistPosition, _this.waitlistPosition) || other.waitlistPosition == _this.waitlistPosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AgendaItem;
  return Object.hash(runtimeType,_this.sessionId,_this.kind,_this.pending,_this.waitlistPosition);
}

@override
String toString() {
  final _this = this as AgendaItem;
  return 'AgendaItem(sessionId: ${_this.sessionId}, kind: ${_this.kind}, pending: ${_this.pending}, waitlistPosition: ${_this.waitlistPosition})';
}


}

/// @nodoc
abstract mixin class $AgendaItemCopyWith<$Res>  {
  factory $AgendaItemCopyWith(AgendaItem value, $Res Function(AgendaItem) _then) = _$AgendaItemCopyWithImpl;
@useResult
$Res call({
 String sessionId, AgendaKind kind, bool pending, int? waitlistPosition
});




}
/// @nodoc
class _$AgendaItemCopyWithImpl<$Res>
    implements $AgendaItemCopyWith<$Res> {
  _$AgendaItemCopyWithImpl(this._self, this._then);

  final AgendaItem _self;
  final $Res Function(AgendaItem) _then;

/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? kind = null,Object? pending = null,Object? waitlistPosition = freezed,}) {
  return _then(AgendaItem(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AgendaKind,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,waitlistPosition: freezed == waitlistPosition ? _self.waitlistPosition : waitlistPosition // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AgendaItem].
extension AgendaItemPatterns on AgendaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AgendaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AgendaItem value)  $default,){
final _that = this;
switch (_that) {
case _AgendaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AgendaItem value)?  $default,){
final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  AgendaKind kind,  bool pending,  int? waitlistPosition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
return $default(_that.sessionId,_that.kind,_that.pending,_that.waitlistPosition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  AgendaKind kind,  bool pending,  int? waitlistPosition)  $default,) {final _that = this;
switch (_that) {
case _AgendaItem():
return $default(_that.sessionId,_that.kind,_that.pending,_that.waitlistPosition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  AgendaKind kind,  bool pending,  int? waitlistPosition)?  $default,) {final _that = this;
switch (_that) {
case _AgendaItem() when $default != null:
return $default(_that.sessionId,_that.kind,_that.pending,_that.waitlistPosition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AgendaItem extends AgendaItem {
  const _AgendaItem({required this.sessionId, required this.kind, this.pending = false, this.waitlistPosition}): super._();
  factory _AgendaItem.fromJson(Map<String, dynamic> json) => _$AgendaItemFromJson(json);

@override final  String sessionId;
@override final  AgendaKind kind;
@override@JsonKey() final  bool pending;
@override final  int? waitlistPosition;

/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AgendaItemCopyWith<_AgendaItem> get copyWith => __$AgendaItemCopyWithImpl<_AgendaItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AgendaItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AgendaItem&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.waitlistPosition, waitlistPosition) || other.waitlistPosition == waitlistPosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,kind,pending,waitlistPosition);
}

@override
String toString() {
    return 'AgendaItem(sessionId: $sessionId, kind: $kind, pending: $pending, waitlistPosition: $waitlistPosition)';
}


}

/// @nodoc
abstract mixin class _$AgendaItemCopyWith<$Res> implements $AgendaItemCopyWith<$Res> {
  factory _$AgendaItemCopyWith(_AgendaItem value, $Res Function(_AgendaItem) _then) = __$AgendaItemCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, AgendaKind kind, bool pending, int? waitlistPosition
});




}
/// @nodoc
class __$AgendaItemCopyWithImpl<$Res>
    implements _$AgendaItemCopyWith<$Res> {
  __$AgendaItemCopyWithImpl(this._self, this._then);

  final _AgendaItem _self;
  final $Res Function(_AgendaItem) _then;

/// Create a copy of AgendaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? kind = null,Object? pending = null,Object? waitlistPosition = freezed,}) {
  return _then(_AgendaItem(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AgendaKind,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,waitlistPosition: freezed == waitlistPosition ? _self.waitlistPosition : waitlistPosition // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MasterclassAvailability {

 String get sessionId; int get capacity; int get bookedByOthers; int get waitlistCount; bool get waitlistEnabled; String? get myStatus;
/// Create a copy of MasterclassAvailability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MasterclassAvailabilityCopyWith<MasterclassAvailability> get copyWith => _$MasterclassAvailabilityCopyWithImpl<MasterclassAvailability>(this as MasterclassAvailability, _$identity);

  /// Serializes this MasterclassAvailability to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MasterclassAvailability;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MasterclassAvailability&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.bookedByOthers, _this.bookedByOthers) || other.bookedByOthers == _this.bookedByOthers)&&(identical(other.waitlistCount, _this.waitlistCount) || other.waitlistCount == _this.waitlistCount)&&(identical(other.waitlistEnabled, _this.waitlistEnabled) || other.waitlistEnabled == _this.waitlistEnabled)&&(identical(other.myStatus, _this.myStatus) || other.myStatus == _this.myStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MasterclassAvailability;
  return Object.hash(runtimeType,_this.sessionId,_this.capacity,_this.bookedByOthers,_this.waitlistCount,_this.waitlistEnabled,_this.myStatus);
}

@override
String toString() {
  final _this = this as MasterclassAvailability;
  return 'MasterclassAvailability(sessionId: ${_this.sessionId}, capacity: ${_this.capacity}, bookedByOthers: ${_this.bookedByOthers}, waitlistCount: ${_this.waitlistCount}, waitlistEnabled: ${_this.waitlistEnabled}, myStatus: ${_this.myStatus})';
}


}

/// @nodoc
abstract mixin class $MasterclassAvailabilityCopyWith<$Res>  {
  factory $MasterclassAvailabilityCopyWith(MasterclassAvailability value, $Res Function(MasterclassAvailability) _then) = _$MasterclassAvailabilityCopyWithImpl;
@useResult
$Res call({
 String sessionId, int capacity, int bookedByOthers, int waitlistCount, bool waitlistEnabled, String? myStatus
});




}
/// @nodoc
class _$MasterclassAvailabilityCopyWithImpl<$Res>
    implements $MasterclassAvailabilityCopyWith<$Res> {
  _$MasterclassAvailabilityCopyWithImpl(this._self, this._then);

  final MasterclassAvailability _self;
  final $Res Function(MasterclassAvailability) _then;

/// Create a copy of MasterclassAvailability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? capacity = null,Object? bookedByOthers = null,Object? waitlistCount = null,Object? waitlistEnabled = null,Object? myStatus = freezed,}) {
  return _then(MasterclassAvailability(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,bookedByOthers: null == bookedByOthers ? _self.bookedByOthers : bookedByOthers // ignore: cast_nullable_to_non_nullable
as int,waitlistCount: null == waitlistCount ? _self.waitlistCount : waitlistCount // ignore: cast_nullable_to_non_nullable
as int,waitlistEnabled: null == waitlistEnabled ? _self.waitlistEnabled : waitlistEnabled // ignore: cast_nullable_to_non_nullable
as bool,myStatus: freezed == myStatus ? _self.myStatus : myStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MasterclassAvailability].
extension MasterclassAvailabilityPatterns on MasterclassAvailability {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MasterclassAvailability value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MasterclassAvailability() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MasterclassAvailability value)  $default,){
final _that = this;
switch (_that) {
case _MasterclassAvailability():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MasterclassAvailability value)?  $default,){
final _that = this;
switch (_that) {
case _MasterclassAvailability() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  int capacity,  int bookedByOthers,  int waitlistCount,  bool waitlistEnabled,  String? myStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MasterclassAvailability() when $default != null:
return $default(_that.sessionId,_that.capacity,_that.bookedByOthers,_that.waitlistCount,_that.waitlistEnabled,_that.myStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  int capacity,  int bookedByOthers,  int waitlistCount,  bool waitlistEnabled,  String? myStatus)  $default,) {final _that = this;
switch (_that) {
case _MasterclassAvailability():
return $default(_that.sessionId,_that.capacity,_that.bookedByOthers,_that.waitlistCount,_that.waitlistEnabled,_that.myStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  int capacity,  int bookedByOthers,  int waitlistCount,  bool waitlistEnabled,  String? myStatus)?  $default,) {final _that = this;
switch (_that) {
case _MasterclassAvailability() when $default != null:
return $default(_that.sessionId,_that.capacity,_that.bookedByOthers,_that.waitlistCount,_that.waitlistEnabled,_that.myStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MasterclassAvailability implements MasterclassAvailability {
  const _MasterclassAvailability({required this.sessionId, required this.capacity, required this.bookedByOthers, this.waitlistCount = 0, this.waitlistEnabled = true, this.myStatus});
  factory _MasterclassAvailability.fromJson(Map<String, dynamic> json) => _$MasterclassAvailabilityFromJson(json);

@override final  String sessionId;
@override final  int capacity;
@override final  int bookedByOthers;
@override@JsonKey() final  int waitlistCount;
@override@JsonKey() final  bool waitlistEnabled;
@override final  String? myStatus;

/// Create a copy of MasterclassAvailability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MasterclassAvailabilityCopyWith<_MasterclassAvailability> get copyWith => __$MasterclassAvailabilityCopyWithImpl<_MasterclassAvailability>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MasterclassAvailabilityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MasterclassAvailability&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.bookedByOthers, bookedByOthers) || other.bookedByOthers == bookedByOthers)&&(identical(other.waitlistCount, waitlistCount) || other.waitlistCount == waitlistCount)&&(identical(other.waitlistEnabled, waitlistEnabled) || other.waitlistEnabled == waitlistEnabled)&&(identical(other.myStatus, myStatus) || other.myStatus == myStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,capacity,bookedByOthers,waitlistCount,waitlistEnabled,myStatus);
}

@override
String toString() {
    return 'MasterclassAvailability(sessionId: $sessionId, capacity: $capacity, bookedByOthers: $bookedByOthers, waitlistCount: $waitlistCount, waitlistEnabled: $waitlistEnabled, myStatus: $myStatus)';
}


}

/// @nodoc
abstract mixin class _$MasterclassAvailabilityCopyWith<$Res> implements $MasterclassAvailabilityCopyWith<$Res> {
  factory _$MasterclassAvailabilityCopyWith(_MasterclassAvailability value, $Res Function(_MasterclassAvailability) _then) = __$MasterclassAvailabilityCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, int capacity, int bookedByOthers, int waitlistCount, bool waitlistEnabled, String? myStatus
});




}
/// @nodoc
class __$MasterclassAvailabilityCopyWithImpl<$Res>
    implements _$MasterclassAvailabilityCopyWith<$Res> {
  __$MasterclassAvailabilityCopyWithImpl(this._self, this._then);

  final _MasterclassAvailability _self;
  final $Res Function(_MasterclassAvailability) _then;

/// Create a copy of MasterclassAvailability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? capacity = null,Object? bookedByOthers = null,Object? waitlistCount = null,Object? waitlistEnabled = null,Object? myStatus = freezed,}) {
  return _then(_MasterclassAvailability(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,bookedByOthers: null == bookedByOthers ? _self.bookedByOthers : bookedByOthers // ignore: cast_nullable_to_non_nullable
as int,waitlistCount: null == waitlistCount ? _self.waitlistCount : waitlistCount // ignore: cast_nullable_to_non_nullable
as int,waitlistEnabled: null == waitlistEnabled ? _self.waitlistEnabled : waitlistEnabled // ignore: cast_nullable_to_non_nullable
as bool,myStatus: freezed == myStatus ? _self.myStatus : myStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Rating {

 String get sessionId; int get stars; List<String> get tags; String get feedback; bool get anonymous;
/// Create a copy of Rating
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RatingCopyWith<Rating> get copyWith => _$RatingCopyWithImpl<Rating>(this as Rating, _$identity);

  /// Serializes this Rating to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Rating;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rating&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.stars, _this.stars) || other.stars == _this.stars)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.anonymous, _this.anonymous) || other.anonymous == _this.anonymous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Rating;
  return Object.hash(runtimeType,_this.sessionId,_this.stars,const DeepCollectionEquality().hash(_this.tags),_this.feedback,_this.anonymous);
}

@override
String toString() {
  final _this = this as Rating;
  return 'Rating(sessionId: ${_this.sessionId}, stars: ${_this.stars}, tags: ${_this.tags}, feedback: ${_this.feedback}, anonymous: ${_this.anonymous})';
}


}

/// @nodoc
abstract mixin class $RatingCopyWith<$Res>  {
  factory $RatingCopyWith(Rating value, $Res Function(Rating) _then) = _$RatingCopyWithImpl;
@useResult
$Res call({
 String sessionId, int stars, List<String> tags, String feedback, bool anonymous
});




}
/// @nodoc
class _$RatingCopyWithImpl<$Res>
    implements $RatingCopyWith<$Res> {
  _$RatingCopyWithImpl(this._self, this._then);

  final Rating _self;
  final $Res Function(Rating) _then;

/// Create a copy of Rating
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? stars = null,Object? tags = null,Object? feedback = null,Object? anonymous = null,}) {
  return _then(Rating(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,anonymous: null == anonymous ? _self.anonymous : anonymous // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Rating].
extension RatingPatterns on Rating {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Rating value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Rating() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Rating value)  $default,){
final _that = this;
switch (_that) {
case _Rating():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Rating value)?  $default,){
final _that = this;
switch (_that) {
case _Rating() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  int stars,  List<String> tags,  String feedback,  bool anonymous)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Rating() when $default != null:
return $default(_that.sessionId,_that.stars,_that.tags,_that.feedback,_that.anonymous);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  int stars,  List<String> tags,  String feedback,  bool anonymous)  $default,) {final _that = this;
switch (_that) {
case _Rating():
return $default(_that.sessionId,_that.stars,_that.tags,_that.feedback,_that.anonymous);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  int stars,  List<String> tags,  String feedback,  bool anonymous)?  $default,) {final _that = this;
switch (_that) {
case _Rating() when $default != null:
return $default(_that.sessionId,_that.stars,_that.tags,_that.feedback,_that.anonymous);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Rating implements Rating {
  const _Rating({required this.sessionId, required this.stars,  List<String> tags = const <String>[], this.feedback = '', this.anonymous = true}): _tags = tags;
  factory _Rating.fromJson(Map<String, dynamic> json) => _$RatingFromJson(json);

@override final  String sessionId;
@override final  int stars;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  String feedback;
@override@JsonKey() final  bool anonymous;

/// Create a copy of Rating
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingCopyWith<_Rating> get copyWith => __$RatingCopyWithImpl<_Rating>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RatingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rating&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.stars, stars) || other.stars == stars)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.anonymous, anonymous) || other.anonymous == anonymous));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,stars,const DeepCollectionEquality().hash(_tags),feedback,anonymous);
}

@override
String toString() {
    return 'Rating(sessionId: $sessionId, stars: $stars, tags: $tags, feedback: $feedback, anonymous: $anonymous)';
}


}

/// @nodoc
abstract mixin class _$RatingCopyWith<$Res> implements $RatingCopyWith<$Res> {
  factory _$RatingCopyWith(_Rating value, $Res Function(_Rating) _then) = __$RatingCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, int stars, List<String> tags, String feedback, bool anonymous
});




}
/// @nodoc
class __$RatingCopyWithImpl<$Res>
    implements _$RatingCopyWith<$Res> {
  __$RatingCopyWithImpl(this._self, this._then);

  final _Rating _self;
  final $Res Function(_Rating) _then;

/// Create a copy of Rating
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? stars = null,Object? tags = null,Object? feedback = null,Object? anonymous = null,}) {
  return _then(_Rating(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String,anonymous: null == anonymous ? _self.anonymous : anonymous // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
