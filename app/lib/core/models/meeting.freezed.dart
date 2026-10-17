// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Meeting {

 String get id; String get personId; MeetingDirection get direction; MeetingStatus get status; int get startMin; String get location; String get note; int? get tableNo; String? get locationId; int get durationMin; int get unreadCount; bool get pending; Person? get otherParty;
/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingCopyWith<Meeting> get copyWith => _$MeetingCopyWithImpl<Meeting>(this as Meeting, _$identity);

  /// Serializes this Meeting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Meeting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Meeting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.personId, _this.personId) || other.personId == _this.personId)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.startMin, _this.startMin) || other.startMin == _this.startMin)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.tableNo, _this.tableNo) || other.tableNo == _this.tableNo)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.otherParty, _this.otherParty) || other.otherParty == _this.otherParty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Meeting;
  return Object.hash(runtimeType,_this.id,_this.personId,_this.direction,_this.status,_this.startMin,_this.location,_this.note,_this.tableNo,_this.locationId,_this.durationMin,_this.unreadCount,_this.pending,_this.otherParty);
}

@override
String toString() {
  final _this = this as Meeting;
  return 'Meeting(id: ${_this.id}, personId: ${_this.personId}, direction: ${_this.direction}, status: ${_this.status}, startMin: ${_this.startMin}, location: ${_this.location}, note: ${_this.note}, tableNo: ${_this.tableNo}, locationId: ${_this.locationId}, durationMin: ${_this.durationMin}, unreadCount: ${_this.unreadCount}, pending: ${_this.pending}, otherParty: ${_this.otherParty})';
}


}

/// @nodoc
abstract mixin class $MeetingCopyWith<$Res>  {
  factory $MeetingCopyWith(Meeting value, $Res Function(Meeting) _then) = _$MeetingCopyWithImpl;
@useResult
$Res call({
 String id, String personId, MeetingDirection direction, MeetingStatus status, int startMin, String location, String note, int? tableNo, String? locationId, int durationMin, int unreadCount, bool pending, Person? otherParty
});


$PersonCopyWith<$Res>? get otherParty;

}
/// @nodoc
class _$MeetingCopyWithImpl<$Res>
    implements $MeetingCopyWith<$Res> {
  _$MeetingCopyWithImpl(this._self, this._then);

  final Meeting _self;
  final $Res Function(Meeting) _then;

/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? personId = null,Object? direction = null,Object? status = null,Object? startMin = null,Object? location = null,Object? note = null,Object? tableNo = freezed,Object? locationId = freezed,Object? durationMin = null,Object? unreadCount = null,Object? pending = null,Object? otherParty = freezed,}) {
  return _then(Meeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,personId: null == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as MeetingDirection,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MeetingStatus,startMin: null == startMin ? _self.startMin : startMin // ignore: cast_nullable_to_non_nullable
as int,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,tableNo: freezed == tableNo ? _self.tableNo : tableNo // ignore: cast_nullable_to_non_nullable
as int?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,otherParty: freezed == otherParty ? _self.otherParty : otherParty // ignore: cast_nullable_to_non_nullable
as Person?,
  ));
}
/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res>? get otherParty {
    if (_self.otherParty == null) {
    return null;
  }

  return $PersonCopyWith<$Res>(_self.otherParty!, (value) {
    return _then(_self.copyWith(otherParty: value));
  });
}
}


/// Adds pattern-matching-related methods to [Meeting].
extension MeetingPatterns on Meeting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Meeting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Meeting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Meeting value)  $default,){
final _that = this;
switch (_that) {
case _Meeting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Meeting value)?  $default,){
final _that = this;
switch (_that) {
case _Meeting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String personId,  MeetingDirection direction,  MeetingStatus status,  int startMin,  String location,  String note,  int? tableNo,  String? locationId,  int durationMin,  int unreadCount,  bool pending,  Person? otherParty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Meeting() when $default != null:
return $default(_that.id,_that.personId,_that.direction,_that.status,_that.startMin,_that.location,_that.note,_that.tableNo,_that.locationId,_that.durationMin,_that.unreadCount,_that.pending,_that.otherParty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String personId,  MeetingDirection direction,  MeetingStatus status,  int startMin,  String location,  String note,  int? tableNo,  String? locationId,  int durationMin,  int unreadCount,  bool pending,  Person? otherParty)  $default,) {final _that = this;
switch (_that) {
case _Meeting():
return $default(_that.id,_that.personId,_that.direction,_that.status,_that.startMin,_that.location,_that.note,_that.tableNo,_that.locationId,_that.durationMin,_that.unreadCount,_that.pending,_that.otherParty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String personId,  MeetingDirection direction,  MeetingStatus status,  int startMin,  String location,  String note,  int? tableNo,  String? locationId,  int durationMin,  int unreadCount,  bool pending,  Person? otherParty)?  $default,) {final _that = this;
switch (_that) {
case _Meeting() when $default != null:
return $default(_that.id,_that.personId,_that.direction,_that.status,_that.startMin,_that.location,_that.note,_that.tableNo,_that.locationId,_that.durationMin,_that.unreadCount,_that.pending,_that.otherParty);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Meeting extends Meeting {
  const _Meeting({required this.id, required this.personId, required this.direction, required this.status, required this.startMin, required this.location, this.note = '', this.tableNo, this.locationId, this.durationMin = meetingDurationMinutes, this.unreadCount = 0, this.pending = false, this.otherParty}): super._();
  factory _Meeting.fromJson(Map<String, dynamic> json) => _$MeetingFromJson(json);

@override final  String id;
@override final  String personId;
@override final  MeetingDirection direction;
@override final  MeetingStatus status;
@override final  int startMin;
@override final  String location;
@override@JsonKey() final  String note;
@override final  int? tableNo;
@override final  String? locationId;
@override@JsonKey() final  int durationMin;
@override@JsonKey() final  int unreadCount;
@override@JsonKey() final  bool pending;
@override final  Person? otherParty;

/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingCopyWith<_Meeting> get copyWith => __$MeetingCopyWithImpl<_Meeting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeetingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Meeting&&(identical(other.id, id) || other.id == id)&&(identical(other.personId, personId) || other.personId == personId)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.status, status) || other.status == status)&&(identical(other.startMin, startMin) || other.startMin == startMin)&&(identical(other.location, location) || other.location == location)&&(identical(other.note, note) || other.note == note)&&(identical(other.tableNo, tableNo) || other.tableNo == tableNo)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.otherParty, otherParty) || other.otherParty == otherParty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,personId,direction,status,startMin,location,note,tableNo,locationId,durationMin,unreadCount,pending,otherParty);
}

@override
String toString() {
    return 'Meeting(id: $id, personId: $personId, direction: $direction, status: $status, startMin: $startMin, location: $location, note: $note, tableNo: $tableNo, locationId: $locationId, durationMin: $durationMin, unreadCount: $unreadCount, pending: $pending, otherParty: $otherParty)';
}


}

/// @nodoc
abstract mixin class _$MeetingCopyWith<$Res> implements $MeetingCopyWith<$Res> {
  factory _$MeetingCopyWith(_Meeting value, $Res Function(_Meeting) _then) = __$MeetingCopyWithImpl;
@override @useResult
$Res call({
 String id, String personId, MeetingDirection direction, MeetingStatus status, int startMin, String location, String note, int? tableNo, String? locationId, int durationMin, int unreadCount, bool pending, Person? otherParty
});


@override $PersonCopyWith<$Res>? get otherParty;

}
/// @nodoc
class __$MeetingCopyWithImpl<$Res>
    implements _$MeetingCopyWith<$Res> {
  __$MeetingCopyWithImpl(this._self, this._then);

  final _Meeting _self;
  final $Res Function(_Meeting) _then;

/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? personId = null,Object? direction = null,Object? status = null,Object? startMin = null,Object? location = null,Object? note = null,Object? tableNo = freezed,Object? locationId = freezed,Object? durationMin = null,Object? unreadCount = null,Object? pending = null,Object? otherParty = freezed,}) {
  return _then(_Meeting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,personId: null == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as MeetingDirection,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MeetingStatus,startMin: null == startMin ? _self.startMin : startMin // ignore: cast_nullable_to_non_nullable
as int,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,tableNo: freezed == tableNo ? _self.tableNo : tableNo // ignore: cast_nullable_to_non_nullable
as int?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,otherParty: freezed == otherParty ? _self.otherParty : otherParty // ignore: cast_nullable_to_non_nullable
as Person?,
  ));
}

/// Create a copy of Meeting
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res>? get otherParty {
    if (_self.otherParty == null) {
    return null;
  }

  return $PersonCopyWith<$Res>(_self.otherParty!, (value) {
    return _then(_self.copyWith(otherParty: value));
  });
}
}

// dart format on
