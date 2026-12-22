// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Poll {

 String get question; List<String> get options; List<int> get votes;
/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PollCopyWith<Poll> get copyWith => _$PollCopyWithImpl<Poll>(this as Poll, _$identity);

  /// Serializes this Poll to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Poll;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Poll&&(identical(other.question, _this.question) || other.question == _this.question)&&const DeepCollectionEquality().equals(other.options, _this.options)&&const DeepCollectionEquality().equals(other.votes, _this.votes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Poll;
  return Object.hash(runtimeType,_this.question,const DeepCollectionEquality().hash(_this.options),const DeepCollectionEquality().hash(_this.votes));
}

@override
String toString() {
  final _this = this as Poll;
  return 'Poll(question: ${_this.question}, options: ${_this.options}, votes: ${_this.votes})';
}


}

/// @nodoc
abstract mixin class $PollCopyWith<$Res>  {
  factory $PollCopyWith(Poll value, $Res Function(Poll) _then) = _$PollCopyWithImpl;
@useResult
$Res call({
 String question, List<String> options, List<int> votes
});




}
/// @nodoc
class _$PollCopyWithImpl<$Res>
    implements $PollCopyWith<$Res> {
  _$PollCopyWithImpl(this._self, this._then);

  final Poll _self;
  final $Res Function(Poll) _then;

/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? options = null,Object? votes = null,}) {
  return _then(Poll(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>,votes: null == votes ? _self.votes : votes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [Poll].
extension PollPatterns on Poll {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Poll value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Poll() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Poll value)  $default,){
final _that = this;
switch (_that) {
case _Poll():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Poll value)?  $default,){
final _that = this;
switch (_that) {
case _Poll() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String question,  List<String> options,  List<int> votes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Poll() when $default != null:
return $default(_that.question,_that.options,_that.votes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String question,  List<String> options,  List<int> votes)  $default,) {final _that = this;
switch (_that) {
case _Poll():
return $default(_that.question,_that.options,_that.votes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String question,  List<String> options,  List<int> votes)?  $default,) {final _that = this;
switch (_that) {
case _Poll() when $default != null:
return $default(_that.question,_that.options,_that.votes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Poll implements Poll {
  const _Poll({required this.question, required  List<String> options, required  List<int> votes}): _options = options,_votes = votes;
  factory _Poll.fromJson(Map<String, dynamic> json) => _$PollFromJson(json);

@override final  String question;
 final  List<String> _options;
@override List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<int> _votes;
@override List<int> get votes {
  if (_votes is EqualUnmodifiableListView) return _votes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_votes);
}


/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PollCopyWith<_Poll> get copyWith => __$PollCopyWithImpl<_Poll>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PollToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Poll&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other.options, _options)&&const DeepCollectionEquality().equals(other.votes, _votes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,question,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_votes));
}

@override
String toString() {
    return 'Poll(question: $question, options: $options, votes: $votes)';
}


}

/// @nodoc
abstract mixin class _$PollCopyWith<$Res> implements $PollCopyWith<$Res> {
  factory _$PollCopyWith(_Poll value, $Res Function(_Poll) _then) = __$PollCopyWithImpl;
@override @useResult
$Res call({
 String question, List<String> options, List<int> votes
});




}
/// @nodoc
class __$PollCopyWithImpl<$Res>
    implements _$PollCopyWith<$Res> {
  __$PollCopyWithImpl(this._self, this._then);

  final _Poll _self;
  final $Res Function(_Poll) _then;

/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? options = null,Object? votes = null,}) {
  return _then(_Poll(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,votes: null == votes ? _self._votes : votes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$Session {

 String get id; SessionKind get kind; String get title; String get who; DateTime get startsAt; DateTime get endsAt; String get loc; List<String> get interests;/// Programme speaker ids — the person screen's speaker view looks up
/// "her sessions" through these (2026-12-22).
 List<String> get speakerIds; String get description; String? get track; String? get room;/// The published stage's own name ("Main Stage", "Data, Tech &
/// Measurement"). Empty when the programme carries no stage record for
/// this session, which is the only case where the UI falls back to the
/// translated constants.
 String get stageName; int? get capacity; int? get baseBooked; Poll? get poll; bool get qaEnabled; String? get slidesUrl; String? get recordingUrl; DateTime? get materialsReleasedAt; int get version; DateTime? get updatedAt;
/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCopyWith<Session> get copyWith => _$SessionCopyWithImpl<Session>(this as Session, _$identity);

  /// Serializes this Session to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Session;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Session&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.who, _this.who) || other.who == _this.who)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&const DeepCollectionEquality().equals(other.interests, _this.interests)&&const DeepCollectionEquality().equals(other.speakerIds, _this.speakerIds)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.track, _this.track) || other.track == _this.track)&&(identical(other.room, _this.room) || other.room == _this.room)&&(identical(other.stageName, _this.stageName) || other.stageName == _this.stageName)&&(identical(other.capacity, _this.capacity) || other.capacity == _this.capacity)&&(identical(other.baseBooked, _this.baseBooked) || other.baseBooked == _this.baseBooked)&&(identical(other.poll, _this.poll) || other.poll == _this.poll)&&(identical(other.qaEnabled, _this.qaEnabled) || other.qaEnabled == _this.qaEnabled)&&(identical(other.slidesUrl, _this.slidesUrl) || other.slidesUrl == _this.slidesUrl)&&(identical(other.recordingUrl, _this.recordingUrl) || other.recordingUrl == _this.recordingUrl)&&(identical(other.materialsReleasedAt, _this.materialsReleasedAt) || other.materialsReleasedAt == _this.materialsReleasedAt)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Session;
  return Object.hashAll([runtimeType,_this.id,_this.kind,_this.title,_this.who,_this.startsAt,_this.endsAt,_this.loc,const DeepCollectionEquality().hash(_this.interests),const DeepCollectionEquality().hash(_this.speakerIds),_this.description,_this.track,_this.room,_this.stageName,_this.capacity,_this.baseBooked,_this.poll,_this.qaEnabled,_this.slidesUrl,_this.recordingUrl,_this.materialsReleasedAt,_this.version,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as Session;
  return 'Session(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, who: ${_this.who}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, loc: ${_this.loc}, interests: ${_this.interests}, speakerIds: ${_this.speakerIds}, description: ${_this.description}, track: ${_this.track}, room: ${_this.room}, stageName: ${_this.stageName}, capacity: ${_this.capacity}, baseBooked: ${_this.baseBooked}, poll: ${_this.poll}, qaEnabled: ${_this.qaEnabled}, slidesUrl: ${_this.slidesUrl}, recordingUrl: ${_this.recordingUrl}, materialsReleasedAt: ${_this.materialsReleasedAt}, version: ${_this.version}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SessionCopyWith<$Res>  {
  factory $SessionCopyWith(Session value, $Res Function(Session) _then) = _$SessionCopyWithImpl;
@useResult
$Res call({
 String id, SessionKind kind, String title, String who, DateTime startsAt, DateTime endsAt, String loc, List<String> interests, List<String> speakerIds, String description, String? track, String? room, String stageName, int? capacity, int? baseBooked, Poll? poll, bool qaEnabled, String? slidesUrl, String? recordingUrl, DateTime? materialsReleasedAt, int version, DateTime? updatedAt
});


$PollCopyWith<$Res>? get poll;

}
/// @nodoc
class _$SessionCopyWithImpl<$Res>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._self, this._then);

  final Session _self;
  final $Res Function(Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? who = null,Object? startsAt = null,Object? endsAt = null,Object? loc = null,Object? interests = null,Object? speakerIds = null,Object? description = null,Object? track = freezed,Object? room = freezed,Object? stageName = null,Object? capacity = freezed,Object? baseBooked = freezed,Object? poll = freezed,Object? qaEnabled = null,Object? slidesUrl = freezed,Object? recordingUrl = freezed,Object? materialsReleasedAt = freezed,Object? version = null,Object? updatedAt = freezed,}) {
  return _then(Session(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SessionKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,who: null == who ? _self.who : who // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,speakerIds: null == speakerIds ? _self.speakerIds : speakerIds // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,stageName: null == stageName ? _self.stageName : stageName // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,baseBooked: freezed == baseBooked ? _self.baseBooked : baseBooked // ignore: cast_nullable_to_non_nullable
as int?,poll: freezed == poll ? _self.poll : poll // ignore: cast_nullable_to_non_nullable
as Poll?,qaEnabled: null == qaEnabled ? _self.qaEnabled : qaEnabled // ignore: cast_nullable_to_non_nullable
as bool,slidesUrl: freezed == slidesUrl ? _self.slidesUrl : slidesUrl // ignore: cast_nullable_to_non_nullable
as String?,recordingUrl: freezed == recordingUrl ? _self.recordingUrl : recordingUrl // ignore: cast_nullable_to_non_nullable
as String?,materialsReleasedAt: freezed == materialsReleasedAt ? _self.materialsReleasedAt : materialsReleasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PollCopyWith<$Res>? get poll {
    if (_self.poll == null) {
    return null;
  }

  return $PollCopyWith<$Res>(_self.poll!, (value) {
    return _then(_self.copyWith(poll: value));
  });
}
}


/// Adds pattern-matching-related methods to [Session].
extension SessionPatterns on Session {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Session value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Session() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Session value)  $default,){
final _that = this;
switch (_that) {
case _Session():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Session value)?  $default,){
final _that = this;
switch (_that) {
case _Session() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  SessionKind kind,  String title,  String who,  DateTime startsAt,  DateTime endsAt,  String loc,  List<String> interests,  List<String> speakerIds,  String description,  String? track,  String? room,  String stageName,  int? capacity,  int? baseBooked,  Poll? poll,  bool qaEnabled,  String? slidesUrl,  String? recordingUrl,  DateTime? materialsReleasedAt,  int version,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.who,_that.startsAt,_that.endsAt,_that.loc,_that.interests,_that.speakerIds,_that.description,_that.track,_that.room,_that.stageName,_that.capacity,_that.baseBooked,_that.poll,_that.qaEnabled,_that.slidesUrl,_that.recordingUrl,_that.materialsReleasedAt,_that.version,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  SessionKind kind,  String title,  String who,  DateTime startsAt,  DateTime endsAt,  String loc,  List<String> interests,  List<String> speakerIds,  String description,  String? track,  String? room,  String stageName,  int? capacity,  int? baseBooked,  Poll? poll,  bool qaEnabled,  String? slidesUrl,  String? recordingUrl,  DateTime? materialsReleasedAt,  int version,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Session():
return $default(_that.id,_that.kind,_that.title,_that.who,_that.startsAt,_that.endsAt,_that.loc,_that.interests,_that.speakerIds,_that.description,_that.track,_that.room,_that.stageName,_that.capacity,_that.baseBooked,_that.poll,_that.qaEnabled,_that.slidesUrl,_that.recordingUrl,_that.materialsReleasedAt,_that.version,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  SessionKind kind,  String title,  String who,  DateTime startsAt,  DateTime endsAt,  String loc,  List<String> interests,  List<String> speakerIds,  String description,  String? track,  String? room,  String stageName,  int? capacity,  int? baseBooked,  Poll? poll,  bool qaEnabled,  String? slidesUrl,  String? recordingUrl,  DateTime? materialsReleasedAt,  int version,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.who,_that.startsAt,_that.endsAt,_that.loc,_that.interests,_that.speakerIds,_that.description,_that.track,_that.room,_that.stageName,_that.capacity,_that.baseBooked,_that.poll,_that.qaEnabled,_that.slidesUrl,_that.recordingUrl,_that.materialsReleasedAt,_that.version,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Session extends Session {
  const _Session({required this.id, required this.kind, required this.title, required this.who, required this.startsAt, required this.endsAt, required this.loc,  List<String> interests = const <String>[],  List<String> speakerIds = const <String>[], this.description = '', this.track, this.room, this.stageName = '', this.capacity, this.baseBooked, this.poll, this.qaEnabled = false, this.slidesUrl, this.recordingUrl, this.materialsReleasedAt, this.version = 0, this.updatedAt}): _interests = interests,_speakerIds = speakerIds,super._();
  factory _Session.fromJson(Map<String, dynamic> json) => _$SessionFromJson(json);

@override final  String id;
@override final  SessionKind kind;
@override final  String title;
@override final  String who;
@override final  DateTime startsAt;
@override final  DateTime endsAt;
@override final  String loc;
 final  List<String> _interests;
@override@JsonKey() List<String> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

/// Programme speaker ids — the person screen's speaker view looks up
/// "her sessions" through these (2026-12-22).
 final  List<String> _speakerIds;
/// Programme speaker ids — the person screen's speaker view looks up
/// "her sessions" through these (2026-12-22).
@override@JsonKey() List<String> get speakerIds {
  if (_speakerIds is EqualUnmodifiableListView) return _speakerIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_speakerIds);
}

@override@JsonKey() final  String description;
@override final  String? track;
@override final  String? room;
/// The published stage's own name ("Main Stage", "Data, Tech &
/// Measurement"). Empty when the programme carries no stage record for
/// this session, which is the only case where the UI falls back to the
/// translated constants.
@override@JsonKey() final  String stageName;
@override final  int? capacity;
@override final  int? baseBooked;
@override final  Poll? poll;
@override@JsonKey() final  bool qaEnabled;
@override final  String? slidesUrl;
@override final  String? recordingUrl;
@override final  DateTime? materialsReleasedAt;
@override@JsonKey() final  int version;
@override final  DateTime? updatedAt;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCopyWith<_Session> get copyWith => __$SessionCopyWithImpl<_Session>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Session&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.who, who) || other.who == who)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.loc, loc) || other.loc == loc)&&const DeepCollectionEquality().equals(other.interests, _interests)&&const DeepCollectionEquality().equals(other.speakerIds, _speakerIds)&&(identical(other.description, description) || other.description == description)&&(identical(other.track, track) || other.track == track)&&(identical(other.room, room) || other.room == room)&&(identical(other.stageName, stageName) || other.stageName == stageName)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.baseBooked, baseBooked) || other.baseBooked == baseBooked)&&(identical(other.poll, poll) || other.poll == poll)&&(identical(other.qaEnabled, qaEnabled) || other.qaEnabled == qaEnabled)&&(identical(other.slidesUrl, slidesUrl) || other.slidesUrl == slidesUrl)&&(identical(other.recordingUrl, recordingUrl) || other.recordingUrl == recordingUrl)&&(identical(other.materialsReleasedAt, materialsReleasedAt) || other.materialsReleasedAt == materialsReleasedAt)&&(identical(other.version, version) || other.version == version)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,kind,title,who,startsAt,endsAt,loc,const DeepCollectionEquality().hash(_interests),const DeepCollectionEquality().hash(_speakerIds),description,track,room,stageName,capacity,baseBooked,poll,qaEnabled,slidesUrl,recordingUrl,materialsReleasedAt,version,updatedAt]);
}

@override
String toString() {
    return 'Session(id: $id, kind: $kind, title: $title, who: $who, startsAt: $startsAt, endsAt: $endsAt, loc: $loc, interests: $interests, speakerIds: $speakerIds, description: $description, track: $track, room: $room, stageName: $stageName, capacity: $capacity, baseBooked: $baseBooked, poll: $poll, qaEnabled: $qaEnabled, slidesUrl: $slidesUrl, recordingUrl: $recordingUrl, materialsReleasedAt: $materialsReleasedAt, version: $version, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SessionCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$SessionCopyWith(_Session value, $Res Function(_Session) _then) = __$SessionCopyWithImpl;
@override @useResult
$Res call({
 String id, SessionKind kind, String title, String who, DateTime startsAt, DateTime endsAt, String loc, List<String> interests, List<String> speakerIds, String description, String? track, String? room, String stageName, int? capacity, int? baseBooked, Poll? poll, bool qaEnabled, String? slidesUrl, String? recordingUrl, DateTime? materialsReleasedAt, int version, DateTime? updatedAt
});


@override $PollCopyWith<$Res>? get poll;

}
/// @nodoc
class __$SessionCopyWithImpl<$Res>
    implements _$SessionCopyWith<$Res> {
  __$SessionCopyWithImpl(this._self, this._then);

  final _Session _self;
  final $Res Function(_Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? who = null,Object? startsAt = null,Object? endsAt = null,Object? loc = null,Object? interests = null,Object? speakerIds = null,Object? description = null,Object? track = freezed,Object? room = freezed,Object? stageName = null,Object? capacity = freezed,Object? baseBooked = freezed,Object? poll = freezed,Object? qaEnabled = null,Object? slidesUrl = freezed,Object? recordingUrl = freezed,Object? materialsReleasedAt = freezed,Object? version = null,Object? updatedAt = freezed,}) {
  return _then(_Session(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SessionKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,who: null == who ? _self.who : who // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,speakerIds: null == speakerIds ? _self._speakerIds : speakerIds // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,stageName: null == stageName ? _self.stageName : stageName // ignore: cast_nullable_to_non_nullable
as String,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,baseBooked: freezed == baseBooked ? _self.baseBooked : baseBooked // ignore: cast_nullable_to_non_nullable
as int?,poll: freezed == poll ? _self.poll : poll // ignore: cast_nullable_to_non_nullable
as Poll?,qaEnabled: null == qaEnabled ? _self.qaEnabled : qaEnabled // ignore: cast_nullable_to_non_nullable
as bool,slidesUrl: freezed == slidesUrl ? _self.slidesUrl : slidesUrl // ignore: cast_nullable_to_non_nullable
as String?,recordingUrl: freezed == recordingUrl ? _self.recordingUrl : recordingUrl // ignore: cast_nullable_to_non_nullable
as String?,materialsReleasedAt: freezed == materialsReleasedAt ? _self.materialsReleasedAt : materialsReleasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PollCopyWith<$Res>? get poll {
    if (_self.poll == null) {
    return null;
  }

  return $PollCopyWith<$Res>(_self.poll!, (value) {
    return _then(_self.copyWith(poll: value));
  });
}
}

// dart format on
