// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Contact {

 Person get person; DateTime get metAt; String get source; String? get note; bool get pending;
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCopyWith<Contact> get copyWith => _$ContactCopyWithImpl<Contact>(this as Contact, _$identity);

  /// Serializes this Contact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Contact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contact&&(identical(other.person, _this.person) || other.person == _this.person)&&(identical(other.metAt, _this.metAt) || other.metAt == _this.metAt)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.pending, _this.pending) || other.pending == _this.pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Contact;
  return Object.hash(runtimeType,_this.person,_this.metAt,_this.source,_this.note,_this.pending);
}

@override
String toString() {
  final _this = this as Contact;
  return 'Contact(person: ${_this.person}, metAt: ${_this.metAt}, source: ${_this.source}, note: ${_this.note}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res>  {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) = _$ContactCopyWithImpl;
@useResult
$Res call({
 Person person, DateTime metAt, String source, String? note, bool pending
});


$PersonCopyWith<$Res> get person;

}
/// @nodoc
class _$ContactCopyWithImpl<$Res>
    implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? person = null,Object? metAt = null,Object? source = null,Object? note = freezed,Object? pending = null,}) {
  return _then(Contact(
person: null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person,metAt: null == metAt ? _self.metAt : metAt // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get person {
  
  return $PersonCopyWith<$Res>(_self.person, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}


/// Adds pattern-matching-related methods to [Contact].
extension ContactPatterns on Contact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contact value)  $default,){
final _that = this;
switch (_that) {
case _Contact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contact value)?  $default,){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Person person,  DateTime metAt,  String source,  String? note,  bool pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.person,_that.metAt,_that.source,_that.note,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Person person,  DateTime metAt,  String source,  String? note,  bool pending)  $default,) {final _that = this;
switch (_that) {
case _Contact():
return $default(_that.person,_that.metAt,_that.source,_that.note,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Person person,  DateTime metAt,  String source,  String? note,  bool pending)?  $default,) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.person,_that.metAt,_that.source,_that.note,_that.pending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Contact extends Contact {
  const _Contact({required this.person, required this.metAt, this.source = 'scan', this.note, this.pending = false}): super._();
  factory _Contact.fromJson(Map<String, dynamic> json) => _$ContactFromJson(json);

@override final  Person person;
@override final  DateTime metAt;
@override@JsonKey() final  String source;
@override final  String? note;
@override@JsonKey() final  bool pending;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactCopyWith<_Contact> get copyWith => __$ContactCopyWithImpl<_Contact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contact&&(identical(other.person, person) || other.person == person)&&(identical(other.metAt, metAt) || other.metAt == metAt)&&(identical(other.source, source) || other.source == source)&&(identical(other.note, note) || other.note == note)&&(identical(other.pending, pending) || other.pending == pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,person,metAt,source,note,pending);
}

@override
String toString() {
    return 'Contact(person: $person, metAt: $metAt, source: $source, note: $note, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) = __$ContactCopyWithImpl;
@override @useResult
$Res call({
 Person person, DateTime metAt, String source, String? note, bool pending
});


@override $PersonCopyWith<$Res> get person;

}
/// @nodoc
class __$ContactCopyWithImpl<$Res>
    implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? person = null,Object? metAt = null,Object? source = null,Object? note = freezed,Object? pending = null,}) {
  return _then(_Contact(
person: null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person,metAt: null == metAt ? _self.metAt : metAt // ignore: cast_nullable_to_non_nullable
as DateTime,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get person {
  
  return $PersonCopyWith<$Res>(_self.person, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}


/// @nodoc
mixin _$Recommendation {

 String get personId; List<String> get sharedInterests; int get sharedSessions; String? get complementaryWorkType; int get score; Person? get person;
/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationCopyWith<Recommendation> get copyWith => _$RecommendationCopyWithImpl<Recommendation>(this as Recommendation, _$identity);

  /// Serializes this Recommendation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Recommendation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recommendation&&(identical(other.personId, _this.personId) || other.personId == _this.personId)&&const DeepCollectionEquality().equals(other.sharedInterests, _this.sharedInterests)&&(identical(other.sharedSessions, _this.sharedSessions) || other.sharedSessions == _this.sharedSessions)&&(identical(other.complementaryWorkType, _this.complementaryWorkType) || other.complementaryWorkType == _this.complementaryWorkType)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.person, _this.person) || other.person == _this.person));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Recommendation;
  return Object.hash(runtimeType,_this.personId,const DeepCollectionEquality().hash(_this.sharedInterests),_this.sharedSessions,_this.complementaryWorkType,_this.score,_this.person);
}

@override
String toString() {
  final _this = this as Recommendation;
  return 'Recommendation(personId: ${_this.personId}, sharedInterests: ${_this.sharedInterests}, sharedSessions: ${_this.sharedSessions}, complementaryWorkType: ${_this.complementaryWorkType}, score: ${_this.score}, person: ${_this.person})';
}


}

/// @nodoc
abstract mixin class $RecommendationCopyWith<$Res>  {
  factory $RecommendationCopyWith(Recommendation value, $Res Function(Recommendation) _then) = _$RecommendationCopyWithImpl;
@useResult
$Res call({
 String personId, List<String> sharedInterests, int sharedSessions, String? complementaryWorkType, int score, Person? person
});


$PersonCopyWith<$Res>? get person;

}
/// @nodoc
class _$RecommendationCopyWithImpl<$Res>
    implements $RecommendationCopyWith<$Res> {
  _$RecommendationCopyWithImpl(this._self, this._then);

  final Recommendation _self;
  final $Res Function(Recommendation) _then;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? personId = null,Object? sharedInterests = null,Object? sharedSessions = null,Object? complementaryWorkType = freezed,Object? score = null,Object? person = freezed,}) {
  return _then(Recommendation(
personId: null == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String,sharedInterests: null == sharedInterests ? _self.sharedInterests : sharedInterests // ignore: cast_nullable_to_non_nullable
as List<String>,sharedSessions: null == sharedSessions ? _self.sharedSessions : sharedSessions // ignore: cast_nullable_to_non_nullable
as int,complementaryWorkType: freezed == complementaryWorkType ? _self.complementaryWorkType : complementaryWorkType // ignore: cast_nullable_to_non_nullable
as String?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,person: freezed == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person?,
  ));
}
/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res>? get person {
    if (_self.person == null) {
    return null;
  }

  return $PersonCopyWith<$Res>(_self.person!, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}


/// Adds pattern-matching-related methods to [Recommendation].
extension RecommendationPatterns on Recommendation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Recommendation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Recommendation value)  $default,){
final _that = this;
switch (_that) {
case _Recommendation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Recommendation value)?  $default,){
final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String personId,  List<String> sharedInterests,  int sharedSessions,  String? complementaryWorkType,  int score,  Person? person)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
return $default(_that.personId,_that.sharedInterests,_that.sharedSessions,_that.complementaryWorkType,_that.score,_that.person);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String personId,  List<String> sharedInterests,  int sharedSessions,  String? complementaryWorkType,  int score,  Person? person)  $default,) {final _that = this;
switch (_that) {
case _Recommendation():
return $default(_that.personId,_that.sharedInterests,_that.sharedSessions,_that.complementaryWorkType,_that.score,_that.person);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String personId,  List<String> sharedInterests,  int sharedSessions,  String? complementaryWorkType,  int score,  Person? person)?  $default,) {final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
return $default(_that.personId,_that.sharedInterests,_that.sharedSessions,_that.complementaryWorkType,_that.score,_that.person);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Recommendation extends Recommendation {
  const _Recommendation({required this.personId,  List<String> sharedInterests = const <String>[], this.sharedSessions = 0, this.complementaryWorkType, this.score = 0, this.person}): _sharedInterests = sharedInterests,super._();
  factory _Recommendation.fromJson(Map<String, dynamic> json) => _$RecommendationFromJson(json);

@override final  String personId;
 final  List<String> _sharedInterests;
@override@JsonKey() List<String> get sharedInterests {
  if (_sharedInterests is EqualUnmodifiableListView) return _sharedInterests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sharedInterests);
}

@override@JsonKey() final  int sharedSessions;
@override final  String? complementaryWorkType;
@override@JsonKey() final  int score;
@override final  Person? person;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationCopyWith<_Recommendation> get copyWith => __$RecommendationCopyWithImpl<_Recommendation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecommendationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recommendation&&(identical(other.personId, personId) || other.personId == personId)&&const DeepCollectionEquality().equals(other.sharedInterests, _sharedInterests)&&(identical(other.sharedSessions, sharedSessions) || other.sharedSessions == sharedSessions)&&(identical(other.complementaryWorkType, complementaryWorkType) || other.complementaryWorkType == complementaryWorkType)&&(identical(other.score, score) || other.score == score)&&(identical(other.person, person) || other.person == person));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,personId,const DeepCollectionEquality().hash(_sharedInterests),sharedSessions,complementaryWorkType,score,person);
}

@override
String toString() {
    return 'Recommendation(personId: $personId, sharedInterests: $sharedInterests, sharedSessions: $sharedSessions, complementaryWorkType: $complementaryWorkType, score: $score, person: $person)';
}


}

/// @nodoc
abstract mixin class _$RecommendationCopyWith<$Res> implements $RecommendationCopyWith<$Res> {
  factory _$RecommendationCopyWith(_Recommendation value, $Res Function(_Recommendation) _then) = __$RecommendationCopyWithImpl;
@override @useResult
$Res call({
 String personId, List<String> sharedInterests, int sharedSessions, String? complementaryWorkType, int score, Person? person
});


@override $PersonCopyWith<$Res>? get person;

}
/// @nodoc
class __$RecommendationCopyWithImpl<$Res>
    implements _$RecommendationCopyWith<$Res> {
  __$RecommendationCopyWithImpl(this._self, this._then);

  final _Recommendation _self;
  final $Res Function(_Recommendation) _then;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? personId = null,Object? sharedInterests = null,Object? sharedSessions = null,Object? complementaryWorkType = freezed,Object? score = null,Object? person = freezed,}) {
  return _then(_Recommendation(
personId: null == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String,sharedInterests: null == sharedInterests ? _self._sharedInterests : sharedInterests // ignore: cast_nullable_to_non_nullable
as List<String>,sharedSessions: null == sharedSessions ? _self.sharedSessions : sharedSessions // ignore: cast_nullable_to_non_nullable
as int,complementaryWorkType: freezed == complementaryWorkType ? _self.complementaryWorkType : complementaryWorkType // ignore: cast_nullable_to_non_nullable
as String?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,person: freezed == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person?,
  ));
}

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res>? get person {
    if (_self.person == null) {
    return null;
  }

  return $PersonCopyWith<$Res>(_self.person!, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}

// dart format on
