// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'person.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Person {

 String get id; String get name; String get role; String get group; String get colorHex; List<String> get interests; List<int> get busyMinutes;/// Programme sessions THIS PERSON AND I both have in our day.
///
/// The overlap, not their agenda: the server deliberately sends only the
/// intersection with my own day, because publishing every visible
/// attendee's whereabouts to a thousand people is not something the
/// directory is for. Empty when we share nothing, and empty from an older
/// server — the offline recommender then scores the other two factors.
 List<String> get sharedSessionIds;/// False only for someone who switched themselves out of the attendee list
/// but is still cached (never recommend them).
 bool get directoryVisible; String? get photoUrl; String? get title; String? get speakerId; String? get company; String? get email;
/// Create a copy of Person
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonCopyWith<Person> get copyWith => _$PersonCopyWithImpl<Person>(this as Person, _$identity);

  /// Serializes this Person to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Person;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Person&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&const DeepCollectionEquality().equals(other.interests, _this.interests)&&const DeepCollectionEquality().equals(other.busyMinutes, _this.busyMinutes)&&const DeepCollectionEquality().equals(other.sharedSessionIds, _this.sharedSessionIds)&&(identical(other.directoryVisible, _this.directoryVisible) || other.directoryVisible == _this.directoryVisible)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.speakerId, _this.speakerId) || other.speakerId == _this.speakerId)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Person;
  return Object.hash(runtimeType,_this.id,_this.name,_this.role,_this.group,_this.colorHex,const DeepCollectionEquality().hash(_this.interests),const DeepCollectionEquality().hash(_this.busyMinutes),const DeepCollectionEquality().hash(_this.sharedSessionIds),_this.directoryVisible,_this.photoUrl,_this.title,_this.speakerId,_this.company,_this.email);
}

@override
String toString() {
  final _this = this as Person;
  return 'Person(id: ${_this.id}, name: ${_this.name}, role: ${_this.role}, group: ${_this.group}, colorHex: ${_this.colorHex}, interests: ${_this.interests}, busyMinutes: ${_this.busyMinutes}, sharedSessionIds: ${_this.sharedSessionIds}, directoryVisible: ${_this.directoryVisible}, photoUrl: ${_this.photoUrl}, title: ${_this.title}, speakerId: ${_this.speakerId}, company: ${_this.company}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $PersonCopyWith<$Res>  {
  factory $PersonCopyWith(Person value, $Res Function(Person) _then) = _$PersonCopyWithImpl;
@useResult
$Res call({
 String id, String name, String role, String group, String colorHex, List<String> interests, List<int> busyMinutes, List<String> sharedSessionIds, bool directoryVisible, String? photoUrl, String? title, String? speakerId, String? company, String? email
});




}
/// @nodoc
class _$PersonCopyWithImpl<$Res>
    implements $PersonCopyWith<$Res> {
  _$PersonCopyWithImpl(this._self, this._then);

  final Person _self;
  final $Res Function(Person) _then;

/// Create a copy of Person
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? role = null,Object? group = null,Object? colorHex = null,Object? interests = null,Object? busyMinutes = null,Object? sharedSessionIds = null,Object? directoryVisible = null,Object? photoUrl = freezed,Object? title = freezed,Object? speakerId = freezed,Object? company = freezed,Object? email = freezed,}) {
  return _then(Person(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,busyMinutes: null == busyMinutes ? _self.busyMinutes : busyMinutes // ignore: cast_nullable_to_non_nullable
as List<int>,sharedSessionIds: null == sharedSessionIds ? _self.sharedSessionIds : sharedSessionIds // ignore: cast_nullable_to_non_nullable
as List<String>,directoryVisible: null == directoryVisible ? _self.directoryVisible : directoryVisible // ignore: cast_nullable_to_non_nullable
as bool,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,speakerId: freezed == speakerId ? _self.speakerId : speakerId // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Person].
extension PersonPatterns on Person {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Person value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Person() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Person value)  $default,){
final _that = this;
switch (_that) {
case _Person():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Person value)?  $default,){
final _that = this;
switch (_that) {
case _Person() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String role,  String group,  String colorHex,  List<String> interests,  List<int> busyMinutes,  List<String> sharedSessionIds,  bool directoryVisible,  String? photoUrl,  String? title,  String? speakerId,  String? company,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Person() when $default != null:
return $default(_that.id,_that.name,_that.role,_that.group,_that.colorHex,_that.interests,_that.busyMinutes,_that.sharedSessionIds,_that.directoryVisible,_that.photoUrl,_that.title,_that.speakerId,_that.company,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String role,  String group,  String colorHex,  List<String> interests,  List<int> busyMinutes,  List<String> sharedSessionIds,  bool directoryVisible,  String? photoUrl,  String? title,  String? speakerId,  String? company,  String? email)  $default,) {final _that = this;
switch (_that) {
case _Person():
return $default(_that.id,_that.name,_that.role,_that.group,_that.colorHex,_that.interests,_that.busyMinutes,_that.sharedSessionIds,_that.directoryVisible,_that.photoUrl,_that.title,_that.speakerId,_that.company,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String role,  String group,  String colorHex,  List<String> interests,  List<int> busyMinutes,  List<String> sharedSessionIds,  bool directoryVisible,  String? photoUrl,  String? title,  String? speakerId,  String? company,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _Person() when $default != null:
return $default(_that.id,_that.name,_that.role,_that.group,_that.colorHex,_that.interests,_that.busyMinutes,_that.sharedSessionIds,_that.directoryVisible,_that.photoUrl,_that.title,_that.speakerId,_that.company,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Person extends Person {
  const _Person({required this.id, required this.name, required this.role, required this.group, required this.colorHex,  List<String> interests = const <String>[],  List<int> busyMinutes = const <int>[],  List<String> sharedSessionIds = const <String>[], this.directoryVisible = true, this.photoUrl, this.title, this.speakerId, this.company, this.email}): _interests = interests,_busyMinutes = busyMinutes,_sharedSessionIds = sharedSessionIds,super._();
  factory _Person.fromJson(Map<String, dynamic> json) => _$PersonFromJson(json);

@override final  String id;
@override final  String name;
@override final  String role;
@override final  String group;
@override final  String colorHex;
 final  List<String> _interests;
@override@JsonKey() List<String> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

 final  List<int> _busyMinutes;
@override@JsonKey() List<int> get busyMinutes {
  if (_busyMinutes is EqualUnmodifiableListView) return _busyMinutes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_busyMinutes);
}

/// Programme sessions THIS PERSON AND I both have in our day.
///
/// The overlap, not their agenda: the server deliberately sends only the
/// intersection with my own day, because publishing every visible
/// attendee's whereabouts to a thousand people is not something the
/// directory is for. Empty when we share nothing, and empty from an older
/// server — the offline recommender then scores the other two factors.
 final  List<String> _sharedSessionIds;
/// Programme sessions THIS PERSON AND I both have in our day.
///
/// The overlap, not their agenda: the server deliberately sends only the
/// intersection with my own day, because publishing every visible
/// attendee's whereabouts to a thousand people is not something the
/// directory is for. Empty when we share nothing, and empty from an older
/// server — the offline recommender then scores the other two factors.
@override@JsonKey() List<String> get sharedSessionIds {
  if (_sharedSessionIds is EqualUnmodifiableListView) return _sharedSessionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sharedSessionIds);
}

/// False only for someone who switched themselves out of the attendee list
/// but is still cached (never recommend them).
@override@JsonKey() final  bool directoryVisible;
@override final  String? photoUrl;
@override final  String? title;
@override final  String? speakerId;
@override final  String? company;
@override final  String? email;

/// Create a copy of Person
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonCopyWith<_Person> get copyWith => __$PersonCopyWithImpl<_Person>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Person&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.group, group) || other.group == group)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&const DeepCollectionEquality().equals(other.interests, _interests)&&const DeepCollectionEquality().equals(other.busyMinutes, _busyMinutes)&&const DeepCollectionEquality().equals(other.sharedSessionIds, _sharedSessionIds)&&(identical(other.directoryVisible, directoryVisible) || other.directoryVisible == directoryVisible)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.speakerId, speakerId) || other.speakerId == speakerId)&&(identical(other.company, company) || other.company == company)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,role,group,colorHex,const DeepCollectionEquality().hash(_interests),const DeepCollectionEquality().hash(_busyMinutes),const DeepCollectionEquality().hash(_sharedSessionIds),directoryVisible,photoUrl,title,speakerId,company,email);
}

@override
String toString() {
    return 'Person(id: $id, name: $name, role: $role, group: $group, colorHex: $colorHex, interests: $interests, busyMinutes: $busyMinutes, sharedSessionIds: $sharedSessionIds, directoryVisible: $directoryVisible, photoUrl: $photoUrl, title: $title, speakerId: $speakerId, company: $company, email: $email)';
}


}

/// @nodoc
abstract mixin class _$PersonCopyWith<$Res> implements $PersonCopyWith<$Res> {
  factory _$PersonCopyWith(_Person value, $Res Function(_Person) _then) = __$PersonCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String role, String group, String colorHex, List<String> interests, List<int> busyMinutes, List<String> sharedSessionIds, bool directoryVisible, String? photoUrl, String? title, String? speakerId, String? company, String? email
});




}
/// @nodoc
class __$PersonCopyWithImpl<$Res>
    implements _$PersonCopyWith<$Res> {
  __$PersonCopyWithImpl(this._self, this._then);

  final _Person _self;
  final $Res Function(_Person) _then;

/// Create a copy of Person
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? role = null,Object? group = null,Object? colorHex = null,Object? interests = null,Object? busyMinutes = null,Object? sharedSessionIds = null,Object? directoryVisible = null,Object? photoUrl = freezed,Object? title = freezed,Object? speakerId = freezed,Object? company = freezed,Object? email = freezed,}) {
  return _then(_Person(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,busyMinutes: null == busyMinutes ? _self._busyMinutes : busyMinutes // ignore: cast_nullable_to_non_nullable
as List<int>,sharedSessionIds: null == sharedSessionIds ? _self._sharedSessionIds : sharedSessionIds // ignore: cast_nullable_to_non_nullable
as List<String>,directoryVisible: null == directoryVisible ? _self.directoryVisible : directoryVisible // ignore: cast_nullable_to_non_nullable
as bool,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,speakerId: freezed == speakerId ? _self.speakerId : speakerId // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
