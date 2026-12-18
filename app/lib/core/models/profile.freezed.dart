// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Profile {

 String get name; String get title; String get company; String? get photoUrl; String get workType; List<String> get interests; bool get visible; bool get showTitle; bool get showCompany; bool get showPhoto;/// Her trade and her interests on the directory card (2026-12-17). The
/// ticket text covers name, company and title and says "ikke andre
/// oplysninger fra tilmeldingen" — these two are not from the
/// registration, she typed them into the app, so they are hers to take
/// back. Default shown: they are shown today, and the switch is there so
/// she can choose, not so we choose for her.
 bool get showWorkType; bool get showInterests; bool get remindersOn; bool get onboarded; String get kitLanguage;/// The consent screen's own answers (2026-12-14), kept apart from the
/// profile fields because they are a record, not a setting: three-valued
/// (null = nobody has asked), stamped with the device's own clock, and
/// carrying the wording that was on screen.
 DateTime? get consentAnsweredAt; String? get consentVersion;/// When she asked to be left off the attendee list (art. 21), null when
/// she has not (2026-12-17). A record like the two above, not a setting:
/// one way, and the organisers still owe the sponsors who already hold
/// the list a correction, which no switch can do.
 DateTime? get directoryObjectionAt;
/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCopyWith<Profile> get copyWith => _$ProfileCopyWithImpl<Profile>(this as Profile, _$identity);

  /// Serializes this Profile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Profile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Profile&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.workType, _this.workType) || other.workType == _this.workType)&&const DeepCollectionEquality().equals(other.interests, _this.interests)&&(identical(other.visible, _this.visible) || other.visible == _this.visible)&&(identical(other.showTitle, _this.showTitle) || other.showTitle == _this.showTitle)&&(identical(other.showCompany, _this.showCompany) || other.showCompany == _this.showCompany)&&(identical(other.showPhoto, _this.showPhoto) || other.showPhoto == _this.showPhoto)&&(identical(other.showWorkType, _this.showWorkType) || other.showWorkType == _this.showWorkType)&&(identical(other.showInterests, _this.showInterests) || other.showInterests == _this.showInterests)&&(identical(other.remindersOn, _this.remindersOn) || other.remindersOn == _this.remindersOn)&&(identical(other.onboarded, _this.onboarded) || other.onboarded == _this.onboarded)&&(identical(other.kitLanguage, _this.kitLanguage) || other.kitLanguage == _this.kitLanguage)&&(identical(other.consentAnsweredAt, _this.consentAnsweredAt) || other.consentAnsweredAt == _this.consentAnsweredAt)&&(identical(other.consentVersion, _this.consentVersion) || other.consentVersion == _this.consentVersion)&&(identical(other.directoryObjectionAt, _this.directoryObjectionAt) || other.directoryObjectionAt == _this.directoryObjectionAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Profile;
  return Object.hash(runtimeType,_this.name,_this.title,_this.company,_this.photoUrl,_this.workType,const DeepCollectionEquality().hash(_this.interests),_this.visible,_this.showTitle,_this.showCompany,_this.showPhoto,_this.showWorkType,_this.showInterests,_this.remindersOn,_this.onboarded,_this.kitLanguage,_this.consentAnsweredAt,_this.consentVersion,_this.directoryObjectionAt);
}

@override
String toString() {
  final _this = this as Profile;
  return 'Profile(name: ${_this.name}, title: ${_this.title}, company: ${_this.company}, photoUrl: ${_this.photoUrl}, workType: ${_this.workType}, interests: ${_this.interests}, visible: ${_this.visible}, showTitle: ${_this.showTitle}, showCompany: ${_this.showCompany}, showPhoto: ${_this.showPhoto}, showWorkType: ${_this.showWorkType}, showInterests: ${_this.showInterests}, remindersOn: ${_this.remindersOn}, onboarded: ${_this.onboarded}, kitLanguage: ${_this.kitLanguage}, consentAnsweredAt: ${_this.consentAnsweredAt}, consentVersion: ${_this.consentVersion}, directoryObjectionAt: ${_this.directoryObjectionAt})';
}


}

/// @nodoc
abstract mixin class $ProfileCopyWith<$Res>  {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) _then) = _$ProfileCopyWithImpl;
@useResult
$Res call({
 String name, String title, String company, String? photoUrl, String workType, List<String> interests, bool visible, bool showTitle, bool showCompany, bool showPhoto, bool showWorkType, bool showInterests, bool remindersOn, bool onboarded, String kitLanguage, DateTime? consentAnsweredAt, String? consentVersion, DateTime? directoryObjectionAt
});




}
/// @nodoc
class _$ProfileCopyWithImpl<$Res>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._self, this._then);

  final Profile _self;
  final $Res Function(Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? title = null,Object? company = null,Object? photoUrl = freezed,Object? workType = null,Object? interests = null,Object? visible = null,Object? showTitle = null,Object? showCompany = null,Object? showPhoto = null,Object? showWorkType = null,Object? showInterests = null,Object? remindersOn = null,Object? onboarded = null,Object? kitLanguage = null,Object? consentAnsweredAt = freezed,Object? consentVersion = freezed,Object? directoryObjectionAt = freezed,}) {
  return _then(Profile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,workType: null == workType ? _self.workType : workType // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,showTitle: null == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
as bool,showCompany: null == showCompany ? _self.showCompany : showCompany // ignore: cast_nullable_to_non_nullable
as bool,showPhoto: null == showPhoto ? _self.showPhoto : showPhoto // ignore: cast_nullable_to_non_nullable
as bool,showWorkType: null == showWorkType ? _self.showWorkType : showWorkType // ignore: cast_nullable_to_non_nullable
as bool,showInterests: null == showInterests ? _self.showInterests : showInterests // ignore: cast_nullable_to_non_nullable
as bool,remindersOn: null == remindersOn ? _self.remindersOn : remindersOn // ignore: cast_nullable_to_non_nullable
as bool,onboarded: null == onboarded ? _self.onboarded : onboarded // ignore: cast_nullable_to_non_nullable
as bool,kitLanguage: null == kitLanguage ? _self.kitLanguage : kitLanguage // ignore: cast_nullable_to_non_nullable
as String,consentAnsweredAt: freezed == consentAnsweredAt ? _self.consentAnsweredAt : consentAnsweredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,consentVersion: freezed == consentVersion ? _self.consentVersion : consentVersion // ignore: cast_nullable_to_non_nullable
as String?,directoryObjectionAt: freezed == directoryObjectionAt ? _self.directoryObjectionAt : directoryObjectionAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Profile].
extension ProfilePatterns on Profile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Profile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Profile value)  $default,){
final _that = this;
switch (_that) {
case _Profile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Profile value)?  $default,){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String title,  String company,  String? photoUrl,  String workType,  List<String> interests,  bool visible,  bool showTitle,  bool showCompany,  bool showPhoto,  bool showWorkType,  bool showInterests,  bool remindersOn,  bool onboarded,  String kitLanguage,  DateTime? consentAnsweredAt,  String? consentVersion,  DateTime? directoryObjectionAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.name,_that.title,_that.company,_that.photoUrl,_that.workType,_that.interests,_that.visible,_that.showTitle,_that.showCompany,_that.showPhoto,_that.showWorkType,_that.showInterests,_that.remindersOn,_that.onboarded,_that.kitLanguage,_that.consentAnsweredAt,_that.consentVersion,_that.directoryObjectionAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String title,  String company,  String? photoUrl,  String workType,  List<String> interests,  bool visible,  bool showTitle,  bool showCompany,  bool showPhoto,  bool showWorkType,  bool showInterests,  bool remindersOn,  bool onboarded,  String kitLanguage,  DateTime? consentAnsweredAt,  String? consentVersion,  DateTime? directoryObjectionAt)  $default,) {final _that = this;
switch (_that) {
case _Profile():
return $default(_that.name,_that.title,_that.company,_that.photoUrl,_that.workType,_that.interests,_that.visible,_that.showTitle,_that.showCompany,_that.showPhoto,_that.showWorkType,_that.showInterests,_that.remindersOn,_that.onboarded,_that.kitLanguage,_that.consentAnsweredAt,_that.consentVersion,_that.directoryObjectionAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String title,  String company,  String? photoUrl,  String workType,  List<String> interests,  bool visible,  bool showTitle,  bool showCompany,  bool showPhoto,  bool showWorkType,  bool showInterests,  bool remindersOn,  bool onboarded,  String kitLanguage,  DateTime? consentAnsweredAt,  String? consentVersion,  DateTime? directoryObjectionAt)?  $default,) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.name,_that.title,_that.company,_that.photoUrl,_that.workType,_that.interests,_that.visible,_that.showTitle,_that.showCompany,_that.showPhoto,_that.showWorkType,_that.showInterests,_that.remindersOn,_that.onboarded,_that.kitLanguage,_that.consentAnsweredAt,_that.consentVersion,_that.directoryObjectionAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Profile extends Profile {
  const _Profile({this.name = '', this.title = '', this.company = '', this.photoUrl, this.workType = '',  List<String> interests = const <String>[], this.visible = true, this.showTitle = true, this.showCompany = true, this.showPhoto = true, this.showWorkType = true, this.showInterests = true, this.remindersOn = true, this.onboarded = false, this.kitLanguage = 'en', this.consentAnsweredAt, this.consentVersion, this.directoryObjectionAt}): _interests = interests,super._();
  factory _Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String title;
@override@JsonKey() final  String company;
@override final  String? photoUrl;
@override@JsonKey() final  String workType;
 final  List<String> _interests;
@override@JsonKey() List<String> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

@override@JsonKey() final  bool visible;
@override@JsonKey() final  bool showTitle;
@override@JsonKey() final  bool showCompany;
@override@JsonKey() final  bool showPhoto;
/// Her trade and her interests on the directory card (2026-12-17). The
/// ticket text covers name, company and title and says "ikke andre
/// oplysninger fra tilmeldingen" — these two are not from the
/// registration, she typed them into the app, so they are hers to take
/// back. Default shown: they are shown today, and the switch is there so
/// she can choose, not so we choose for her.
@override@JsonKey() final  bool showWorkType;
@override@JsonKey() final  bool showInterests;
@override@JsonKey() final  bool remindersOn;
@override@JsonKey() final  bool onboarded;
@override@JsonKey() final  String kitLanguage;
/// The consent screen's own answers (2026-12-14), kept apart from the
/// profile fields because they are a record, not a setting: three-valued
/// (null = nobody has asked), stamped with the device's own clock, and
/// carrying the wording that was on screen.
@override final  DateTime? consentAnsweredAt;
@override final  String? consentVersion;
/// When she asked to be left off the attendee list (art. 21), null when
/// she has not (2026-12-17). A record like the two above, not a setting:
/// one way, and the organisers still owe the sponsors who already hold
/// the list a correction, which no switch can do.
@override final  DateTime? directoryObjectionAt;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCopyWith<_Profile> get copyWith => __$ProfileCopyWithImpl<_Profile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Profile&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title)&&(identical(other.company, company) || other.company == company)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.workType, workType) || other.workType == workType)&&const DeepCollectionEquality().equals(other.interests, _interests)&&(identical(other.visible, visible) || other.visible == visible)&&(identical(other.showTitle, showTitle) || other.showTitle == showTitle)&&(identical(other.showCompany, showCompany) || other.showCompany == showCompany)&&(identical(other.showPhoto, showPhoto) || other.showPhoto == showPhoto)&&(identical(other.showWorkType, showWorkType) || other.showWorkType == showWorkType)&&(identical(other.showInterests, showInterests) || other.showInterests == showInterests)&&(identical(other.remindersOn, remindersOn) || other.remindersOn == remindersOn)&&(identical(other.onboarded, onboarded) || other.onboarded == onboarded)&&(identical(other.kitLanguage, kitLanguage) || other.kitLanguage == kitLanguage)&&(identical(other.consentAnsweredAt, consentAnsweredAt) || other.consentAnsweredAt == consentAnsweredAt)&&(identical(other.consentVersion, consentVersion) || other.consentVersion == consentVersion)&&(identical(other.directoryObjectionAt, directoryObjectionAt) || other.directoryObjectionAt == directoryObjectionAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,title,company,photoUrl,workType,const DeepCollectionEquality().hash(_interests),visible,showTitle,showCompany,showPhoto,showWorkType,showInterests,remindersOn,onboarded,kitLanguage,consentAnsweredAt,consentVersion,directoryObjectionAt);
}

@override
String toString() {
    return 'Profile(name: $name, title: $title, company: $company, photoUrl: $photoUrl, workType: $workType, interests: $interests, visible: $visible, showTitle: $showTitle, showCompany: $showCompany, showPhoto: $showPhoto, showWorkType: $showWorkType, showInterests: $showInterests, remindersOn: $remindersOn, onboarded: $onboarded, kitLanguage: $kitLanguage, consentAnsweredAt: $consentAnsweredAt, consentVersion: $consentVersion, directoryObjectionAt: $directoryObjectionAt)';
}


}

/// @nodoc
abstract mixin class _$ProfileCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$ProfileCopyWith(_Profile value, $Res Function(_Profile) _then) = __$ProfileCopyWithImpl;
@override @useResult
$Res call({
 String name, String title, String company, String? photoUrl, String workType, List<String> interests, bool visible, bool showTitle, bool showCompany, bool showPhoto, bool showWorkType, bool showInterests, bool remindersOn, bool onboarded, String kitLanguage, DateTime? consentAnsweredAt, String? consentVersion, DateTime? directoryObjectionAt
});




}
/// @nodoc
class __$ProfileCopyWithImpl<$Res>
    implements _$ProfileCopyWith<$Res> {
  __$ProfileCopyWithImpl(this._self, this._then);

  final _Profile _self;
  final $Res Function(_Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? title = null,Object? company = null,Object? photoUrl = freezed,Object? workType = null,Object? interests = null,Object? visible = null,Object? showTitle = null,Object? showCompany = null,Object? showPhoto = null,Object? showWorkType = null,Object? showInterests = null,Object? remindersOn = null,Object? onboarded = null,Object? kitLanguage = null,Object? consentAnsweredAt = freezed,Object? consentVersion = freezed,Object? directoryObjectionAt = freezed,}) {
  return _then(_Profile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,workType: null == workType ? _self.workType : workType // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,showTitle: null == showTitle ? _self.showTitle : showTitle // ignore: cast_nullable_to_non_nullable
as bool,showCompany: null == showCompany ? _self.showCompany : showCompany // ignore: cast_nullable_to_non_nullable
as bool,showPhoto: null == showPhoto ? _self.showPhoto : showPhoto // ignore: cast_nullable_to_non_nullable
as bool,showWorkType: null == showWorkType ? _self.showWorkType : showWorkType // ignore: cast_nullable_to_non_nullable
as bool,showInterests: null == showInterests ? _self.showInterests : showInterests // ignore: cast_nullable_to_non_nullable
as bool,remindersOn: null == remindersOn ? _self.remindersOn : remindersOn // ignore: cast_nullable_to_non_nullable
as bool,onboarded: null == onboarded ? _self.onboarded : onboarded // ignore: cast_nullable_to_non_nullable
as bool,kitLanguage: null == kitLanguage ? _self.kitLanguage : kitLanguage // ignore: cast_nullable_to_non_nullable
as String,consentAnsweredAt: freezed == consentAnsweredAt ? _self.consentAnsweredAt : consentAnsweredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,consentVersion: freezed == consentVersion ? _self.consentVersion : consentVersion // ignore: cast_nullable_to_non_nullable
as String?,directoryObjectionAt: freezed == directoryObjectionAt ? _self.directoryObjectionAt : directoryObjectionAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$AuthSession {

 String get accountId; String get email; String get role; String? get qrPayload; String? get ticketType; String? get contactCode; String? get companyName; String? get standNo;/// Where the governing lead-sharing answer comes from: `ticket` when the
/// purchase settled it, `app` when the consent screen did, `unanswered`
/// when nobody has. Only the last means the app may ask (2026-12-14).
 Map<String, bool> get features;
/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSessionCopyWith<AuthSession> get copyWith => _$AuthSessionCopyWithImpl<AuthSession>(this as AuthSession, _$identity);

  /// Serializes this AuthSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSession&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.qrPayload, _this.qrPayload) || other.qrPayload == _this.qrPayload)&&(identical(other.ticketType, _this.ticketType) || other.ticketType == _this.ticketType)&&(identical(other.contactCode, _this.contactCode) || other.contactCode == _this.contactCode)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.standNo, _this.standNo) || other.standNo == _this.standNo)&&const DeepCollectionEquality().equals(other.features, _this.features));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthSession;
  return Object.hash(runtimeType,_this.accountId,_this.email,_this.role,_this.qrPayload,_this.ticketType,_this.contactCode,_this.companyName,_this.standNo,const DeepCollectionEquality().hash(_this.features));
}

@override
String toString() {
  final _this = this as AuthSession;
  return 'AuthSession(accountId: ${_this.accountId}, email: ${_this.email}, role: ${_this.role}, qrPayload: ${_this.qrPayload}, ticketType: ${_this.ticketType}, contactCode: ${_this.contactCode}, companyName: ${_this.companyName}, standNo: ${_this.standNo}, features: ${_this.features})';
}


}

/// @nodoc
abstract mixin class $AuthSessionCopyWith<$Res>  {
  factory $AuthSessionCopyWith(AuthSession value, $Res Function(AuthSession) _then) = _$AuthSessionCopyWithImpl;
@useResult
$Res call({
 String accountId, String email, String role, String? qrPayload, String? ticketType, String? contactCode, String? companyName, String? standNo, Map<String, bool> features
});




}
/// @nodoc
class _$AuthSessionCopyWithImpl<$Res>
    implements $AuthSessionCopyWith<$Res> {
  _$AuthSessionCopyWithImpl(this._self, this._then);

  final AuthSession _self;
  final $Res Function(AuthSession) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? email = null,Object? role = null,Object? qrPayload = freezed,Object? ticketType = freezed,Object? contactCode = freezed,Object? companyName = freezed,Object? standNo = freezed,Object? features = null,}) {
  return _then(AuthSession(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,qrPayload: freezed == qrPayload ? _self.qrPayload : qrPayload // ignore: cast_nullable_to_non_nullable
as String?,ticketType: freezed == ticketType ? _self.ticketType : ticketType // ignore: cast_nullable_to_non_nullable
as String?,contactCode: freezed == contactCode ? _self.contactCode : contactCode // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,standNo: freezed == standNo ? _self.standNo : standNo // ignore: cast_nullable_to_non_nullable
as String?,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthSession].
extension AuthSessionPatterns on AuthSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthSession value)  $default,){
final _that = this;
switch (_that) {
case _AuthSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthSession value)?  $default,){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accountId,  String email,  String role,  String? qrPayload,  String? ticketType,  String? contactCode,  String? companyName,  String? standNo,  Map<String, bool> features)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.accountId,_that.email,_that.role,_that.qrPayload,_that.ticketType,_that.contactCode,_that.companyName,_that.standNo,_that.features);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accountId,  String email,  String role,  String? qrPayload,  String? ticketType,  String? contactCode,  String? companyName,  String? standNo,  Map<String, bool> features)  $default,) {final _that = this;
switch (_that) {
case _AuthSession():
return $default(_that.accountId,_that.email,_that.role,_that.qrPayload,_that.ticketType,_that.contactCode,_that.companyName,_that.standNo,_that.features);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accountId,  String email,  String role,  String? qrPayload,  String? ticketType,  String? contactCode,  String? companyName,  String? standNo,  Map<String, bool> features)?  $default,) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.accountId,_that.email,_that.role,_that.qrPayload,_that.ticketType,_that.contactCode,_that.companyName,_that.standNo,_that.features);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthSession extends AuthSession {
  const _AuthSession({required this.accountId, required this.email, this.role = 'attendee', this.qrPayload, this.ticketType, this.contactCode, this.companyName, this.standNo,  Map<String, bool> features = const <String, bool>{}}): _features = features,super._();
  factory _AuthSession.fromJson(Map<String, dynamic> json) => _$AuthSessionFromJson(json);

@override final  String accountId;
@override final  String email;
@override@JsonKey() final  String role;
@override final  String? qrPayload;
@override final  String? ticketType;
@override final  String? contactCode;
@override final  String? companyName;
@override final  String? standNo;
/// Where the governing lead-sharing answer comes from: `ticket` when the
/// purchase settled it, `app` when the consent screen did, `unanswered`
/// when nobody has. Only the last means the app may ask (2026-12-14).
 final  Map<String, bool> _features;
/// Where the governing lead-sharing answer comes from: `ticket` when the
/// purchase settled it, `app` when the consent screen did, `unanswered`
/// when nobody has. Only the last means the app may ask (2026-12-14).
@override@JsonKey() Map<String, bool> get features {
  if (_features is EqualUnmodifiableMapView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_features);
}


/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthSessionCopyWith<_AuthSession> get copyWith => __$AuthSessionCopyWithImpl<_AuthSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthSession&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.qrPayload, qrPayload) || other.qrPayload == qrPayload)&&(identical(other.ticketType, ticketType) || other.ticketType == ticketType)&&(identical(other.contactCode, contactCode) || other.contactCode == contactCode)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.standNo, standNo) || other.standNo == standNo)&&const DeepCollectionEquality().equals(other.features, _features));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accountId,email,role,qrPayload,ticketType,contactCode,companyName,standNo,const DeepCollectionEquality().hash(_features));
}

@override
String toString() {
    return 'AuthSession(accountId: $accountId, email: $email, role: $role, qrPayload: $qrPayload, ticketType: $ticketType, contactCode: $contactCode, companyName: $companyName, standNo: $standNo, features: $features)';
}


}

/// @nodoc
abstract mixin class _$AuthSessionCopyWith<$Res> implements $AuthSessionCopyWith<$Res> {
  factory _$AuthSessionCopyWith(_AuthSession value, $Res Function(_AuthSession) _then) = __$AuthSessionCopyWithImpl;
@override @useResult
$Res call({
 String accountId, String email, String role, String? qrPayload, String? ticketType, String? contactCode, String? companyName, String? standNo, Map<String, bool> features
});




}
/// @nodoc
class __$AuthSessionCopyWithImpl<$Res>
    implements _$AuthSessionCopyWith<$Res> {
  __$AuthSessionCopyWithImpl(this._self, this._then);

  final _AuthSession _self;
  final $Res Function(_AuthSession) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? email = null,Object? role = null,Object? qrPayload = freezed,Object? ticketType = freezed,Object? contactCode = freezed,Object? companyName = freezed,Object? standNo = freezed,Object? features = null,}) {
  return _then(_AuthSession(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,qrPayload: freezed == qrPayload ? _self.qrPayload : qrPayload // ignore: cast_nullable_to_non_nullable
as String?,ticketType: freezed == ticketType ? _self.ticketType : ticketType // ignore: cast_nullable_to_non_nullable
as String?,contactCode: freezed == contactCode ? _self.contactCode : contactCode // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,standNo: freezed == standNo ? _self.standNo : standNo // ignore: cast_nullable_to_non_nullable
as String?,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,
  ));
}


}

// dart format on
