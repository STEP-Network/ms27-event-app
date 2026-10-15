// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KitVariant {

 String get kicker; String get headline; String get subtitle; String get label;
/// Create a copy of KitVariant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KitVariantCopyWith<KitVariant> get copyWith => _$KitVariantCopyWithImpl<KitVariant>(this as KitVariant, _$identity);

  /// Serializes this KitVariant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KitVariant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KitVariant&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KitVariant;
  return Object.hash(runtimeType,_this.kicker,_this.headline,_this.subtitle,_this.label);
}

@override
String toString() {
  final _this = this as KitVariant;
  return 'KitVariant(kicker: ${_this.kicker}, headline: ${_this.headline}, subtitle: ${_this.subtitle}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $KitVariantCopyWith<$Res>  {
  factory $KitVariantCopyWith(KitVariant value, $Res Function(KitVariant) _then) = _$KitVariantCopyWithImpl;
@useResult
$Res call({
 String kicker, String headline, String subtitle, String label
});




}
/// @nodoc
class _$KitVariantCopyWithImpl<$Res>
    implements $KitVariantCopyWith<$Res> {
  _$KitVariantCopyWithImpl(this._self, this._then);

  final KitVariant _self;
  final $Res Function(KitVariant) _then;

/// Create a copy of KitVariant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? headline = null,Object? subtitle = null,Object? label = null,}) {
  return _then(KitVariant(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [KitVariant].
extension KitVariantPatterns on KitVariant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KitVariant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KitVariant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KitVariant value)  $default,){
final _that = this;
switch (_that) {
case _KitVariant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KitVariant value)?  $default,){
final _that = this;
switch (_that) {
case _KitVariant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  String headline,  String subtitle,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KitVariant() when $default != null:
return $default(_that.kicker,_that.headline,_that.subtitle,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  String headline,  String subtitle,  String label)  $default,) {final _that = this;
switch (_that) {
case _KitVariant():
return $default(_that.kicker,_that.headline,_that.subtitle,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  String headline,  String subtitle,  String label)?  $default,) {final _that = this;
switch (_that) {
case _KitVariant() when $default != null:
return $default(_that.kicker,_that.headline,_that.subtitle,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KitVariant implements KitVariant {
  const _KitVariant({required this.kicker, required this.headline, required this.subtitle, required this.label});
  factory _KitVariant.fromJson(Map<String, dynamic> json) => _$KitVariantFromJson(json);

@override final  String kicker;
@override final  String headline;
@override final  String subtitle;
@override final  String label;

/// Create a copy of KitVariant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KitVariantCopyWith<_KitVariant> get copyWith => __$KitVariantCopyWithImpl<_KitVariant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KitVariantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KitVariant&&(identical(other.kicker, kicker) || other.kicker == kicker)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,headline,subtitle,label);
}

@override
String toString() {
    return 'KitVariant(kicker: $kicker, headline: $headline, subtitle: $subtitle, label: $label)';
}


}

/// @nodoc
abstract mixin class _$KitVariantCopyWith<$Res> implements $KitVariantCopyWith<$Res> {
  factory _$KitVariantCopyWith(_KitVariant value, $Res Function(_KitVariant) _then) = __$KitVariantCopyWithImpl;
@override @useResult
$Res call({
 String kicker, String headline, String subtitle, String label
});




}
/// @nodoc
class __$KitVariantCopyWithImpl<$Res>
    implements _$KitVariantCopyWith<$Res> {
  __$KitVariantCopyWithImpl(this._self, this._then);

  final _KitVariant _self;
  final $Res Function(_KitVariant) _then;

/// Create a copy of KitVariant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? headline = null,Object? subtitle = null,Object? label = null,}) {
  return _then(_KitVariant(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$KitLanguage {

 String get date; String get venue; List<KitVariant> get variants; List<String> get posts;
/// Create a copy of KitLanguage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KitLanguageCopyWith<KitLanguage> get copyWith => _$KitLanguageCopyWithImpl<KitLanguage>(this as KitLanguage, _$identity);

  /// Serializes this KitLanguage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KitLanguage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KitLanguage&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.venue, _this.venue) || other.venue == _this.venue)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&const DeepCollectionEquality().equals(other.posts, _this.posts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KitLanguage;
  return Object.hash(runtimeType,_this.date,_this.venue,const DeepCollectionEquality().hash(_this.variants),const DeepCollectionEquality().hash(_this.posts));
}

@override
String toString() {
  final _this = this as KitLanguage;
  return 'KitLanguage(date: ${_this.date}, venue: ${_this.venue}, variants: ${_this.variants}, posts: ${_this.posts})';
}


}

/// @nodoc
abstract mixin class $KitLanguageCopyWith<$Res>  {
  factory $KitLanguageCopyWith(KitLanguage value, $Res Function(KitLanguage) _then) = _$KitLanguageCopyWithImpl;
@useResult
$Res call({
 String date, String venue, List<KitVariant> variants, List<String> posts
});




}
/// @nodoc
class _$KitLanguageCopyWithImpl<$Res>
    implements $KitLanguageCopyWith<$Res> {
  _$KitLanguageCopyWithImpl(this._self, this._then);

  final KitLanguage _self;
  final $Res Function(KitLanguage) _then;

/// Create a copy of KitLanguage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? venue = null,Object? variants = null,Object? posts = null,}) {
  return _then(KitLanguage(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,venue: null == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<KitVariant>,posts: null == posts ? _self.posts : posts // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [KitLanguage].
extension KitLanguagePatterns on KitLanguage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KitLanguage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KitLanguage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KitLanguage value)  $default,){
final _that = this;
switch (_that) {
case _KitLanguage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KitLanguage value)?  $default,){
final _that = this;
switch (_that) {
case _KitLanguage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String venue,  List<KitVariant> variants,  List<String> posts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KitLanguage() when $default != null:
return $default(_that.date,_that.venue,_that.variants,_that.posts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String venue,  List<KitVariant> variants,  List<String> posts)  $default,) {final _that = this;
switch (_that) {
case _KitLanguage():
return $default(_that.date,_that.venue,_that.variants,_that.posts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String venue,  List<KitVariant> variants,  List<String> posts)?  $default,) {final _that = this;
switch (_that) {
case _KitLanguage() when $default != null:
return $default(_that.date,_that.venue,_that.variants,_that.posts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KitLanguage implements KitLanguage {
  const _KitLanguage({required this.date, required this.venue, required  List<KitVariant> variants, required  List<String> posts}): _variants = variants,_posts = posts;
  factory _KitLanguage.fromJson(Map<String, dynamic> json) => _$KitLanguageFromJson(json);

@override final  String date;
@override final  String venue;
 final  List<KitVariant> _variants;
@override List<KitVariant> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

 final  List<String> _posts;
@override List<String> get posts {
  if (_posts is EqualUnmodifiableListView) return _posts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_posts);
}


/// Create a copy of KitLanguage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KitLanguageCopyWith<_KitLanguage> get copyWith => __$KitLanguageCopyWithImpl<_KitLanguage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KitLanguageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KitLanguage&&(identical(other.date, date) || other.date == date)&&(identical(other.venue, venue) || other.venue == venue)&&const DeepCollectionEquality().equals(other.variants, _variants)&&const DeepCollectionEquality().equals(other.posts, _posts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,venue,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_posts));
}

@override
String toString() {
    return 'KitLanguage(date: $date, venue: $venue, variants: $variants, posts: $posts)';
}


}

/// @nodoc
abstract mixin class _$KitLanguageCopyWith<$Res> implements $KitLanguageCopyWith<$Res> {
  factory _$KitLanguageCopyWith(_KitLanguage value, $Res Function(_KitLanguage) _then) = __$KitLanguageCopyWithImpl;
@override @useResult
$Res call({
 String date, String venue, List<KitVariant> variants, List<String> posts
});




}
/// @nodoc
class __$KitLanguageCopyWithImpl<$Res>
    implements _$KitLanguageCopyWith<$Res> {
  __$KitLanguageCopyWithImpl(this._self, this._then);

  final _KitLanguage _self;
  final $Res Function(_KitLanguage) _then;

/// Create a copy of KitLanguage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? venue = null,Object? variants = null,Object? posts = null,}) {
  return _then(_KitLanguage(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,venue: null == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<KitVariant>,posts: null == posts ? _self._posts : posts // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$KitTemplates {

 KitLanguage get en; KitLanguage get da; List<List<String>> get gradients; List<String> get accents;
/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KitTemplatesCopyWith<KitTemplates> get copyWith => _$KitTemplatesCopyWithImpl<KitTemplates>(this as KitTemplates, _$identity);

  /// Serializes this KitTemplates to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KitTemplates;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KitTemplates&&(identical(other.en, _this.en) || other.en == _this.en)&&(identical(other.da, _this.da) || other.da == _this.da)&&const DeepCollectionEquality().equals(other.gradients, _this.gradients)&&const DeepCollectionEquality().equals(other.accents, _this.accents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KitTemplates;
  return Object.hash(runtimeType,_this.en,_this.da,const DeepCollectionEquality().hash(_this.gradients),const DeepCollectionEquality().hash(_this.accents));
}

@override
String toString() {
  final _this = this as KitTemplates;
  return 'KitTemplates(en: ${_this.en}, da: ${_this.da}, gradients: ${_this.gradients}, accents: ${_this.accents})';
}


}

/// @nodoc
abstract mixin class $KitTemplatesCopyWith<$Res>  {
  factory $KitTemplatesCopyWith(KitTemplates value, $Res Function(KitTemplates) _then) = _$KitTemplatesCopyWithImpl;
@useResult
$Res call({
 KitLanguage en, KitLanguage da, List<List<String>> gradients, List<String> accents
});


$KitLanguageCopyWith<$Res> get en;$KitLanguageCopyWith<$Res> get da;

}
/// @nodoc
class _$KitTemplatesCopyWithImpl<$Res>
    implements $KitTemplatesCopyWith<$Res> {
  _$KitTemplatesCopyWithImpl(this._self, this._then);

  final KitTemplates _self;
  final $Res Function(KitTemplates) _then;

/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? en = null,Object? da = null,Object? gradients = null,Object? accents = null,}) {
  return _then(KitTemplates(
en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as KitLanguage,da: null == da ? _self.da : da // ignore: cast_nullable_to_non_nullable
as KitLanguage,gradients: null == gradients ? _self.gradients : gradients // ignore: cast_nullable_to_non_nullable
as List<List<String>>,accents: null == accents ? _self.accents : accents // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KitLanguageCopyWith<$Res> get en {
  
  return $KitLanguageCopyWith<$Res>(_self.en, (value) {
    return _then(_self.copyWith(en: value));
  });
}/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KitLanguageCopyWith<$Res> get da {
  
  return $KitLanguageCopyWith<$Res>(_self.da, (value) {
    return _then(_self.copyWith(da: value));
  });
}
}


/// Adds pattern-matching-related methods to [KitTemplates].
extension KitTemplatesPatterns on KitTemplates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KitTemplates value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KitTemplates() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KitTemplates value)  $default,){
final _that = this;
switch (_that) {
case _KitTemplates():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KitTemplates value)?  $default,){
final _that = this;
switch (_that) {
case _KitTemplates() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( KitLanguage en,  KitLanguage da,  List<List<String>> gradients,  List<String> accents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KitTemplates() when $default != null:
return $default(_that.en,_that.da,_that.gradients,_that.accents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( KitLanguage en,  KitLanguage da,  List<List<String>> gradients,  List<String> accents)  $default,) {final _that = this;
switch (_that) {
case _KitTemplates():
return $default(_that.en,_that.da,_that.gradients,_that.accents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( KitLanguage en,  KitLanguage da,  List<List<String>> gradients,  List<String> accents)?  $default,) {final _that = this;
switch (_that) {
case _KitTemplates() when $default != null:
return $default(_that.en,_that.da,_that.gradients,_that.accents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KitTemplates implements KitTemplates {
  const _KitTemplates({required this.en, required this.da,  List<List<String>> gradients = const <List<String>>[],  List<String> accents = const <String>[]}): _gradients = gradients,_accents = accents;
  factory _KitTemplates.fromJson(Map<String, dynamic> json) => _$KitTemplatesFromJson(json);

@override final  KitLanguage en;
@override final  KitLanguage da;
 final  List<List<String>> _gradients;
@override@JsonKey() List<List<String>> get gradients {
  if (_gradients is EqualUnmodifiableListView) return _gradients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gradients);
}

 final  List<String> _accents;
@override@JsonKey() List<String> get accents {
  if (_accents is EqualUnmodifiableListView) return _accents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accents);
}


/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KitTemplatesCopyWith<_KitTemplates> get copyWith => __$KitTemplatesCopyWithImpl<_KitTemplates>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KitTemplatesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KitTemplates&&(identical(other.en, en) || other.en == en)&&(identical(other.da, da) || other.da == da)&&const DeepCollectionEquality().equals(other.gradients, _gradients)&&const DeepCollectionEquality().equals(other.accents, _accents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,en,da,const DeepCollectionEquality().hash(_gradients),const DeepCollectionEquality().hash(_accents));
}

@override
String toString() {
    return 'KitTemplates(en: $en, da: $da, gradients: $gradients, accents: $accents)';
}


}

/// @nodoc
abstract mixin class _$KitTemplatesCopyWith<$Res> implements $KitTemplatesCopyWith<$Res> {
  factory _$KitTemplatesCopyWith(_KitTemplates value, $Res Function(_KitTemplates) _then) = __$KitTemplatesCopyWithImpl;
@override @useResult
$Res call({
 KitLanguage en, KitLanguage da, List<List<String>> gradients, List<String> accents
});


@override $KitLanguageCopyWith<$Res> get en;@override $KitLanguageCopyWith<$Res> get da;

}
/// @nodoc
class __$KitTemplatesCopyWithImpl<$Res>
    implements _$KitTemplatesCopyWith<$Res> {
  __$KitTemplatesCopyWithImpl(this._self, this._then);

  final _KitTemplates _self;
  final $Res Function(_KitTemplates) _then;

/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? en = null,Object? da = null,Object? gradients = null,Object? accents = null,}) {
  return _then(_KitTemplates(
en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as KitLanguage,da: null == da ? _self.da : da // ignore: cast_nullable_to_non_nullable
as KitLanguage,gradients: null == gradients ? _self._gradients : gradients // ignore: cast_nullable_to_non_nullable
as List<List<String>>,accents: null == accents ? _self._accents : accents // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KitLanguageCopyWith<$Res> get en {
  
  return $KitLanguageCopyWith<$Res>(_self.en, (value) {
    return _then(_self.copyWith(en: value));
  });
}/// Create a copy of KitTemplates
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KitLanguageCopyWith<$Res> get da {
  
  return $KitLanguageCopyWith<$Res>(_self.da, (value) {
    return _then(_self.copyWith(da: value));
  });
}
}

// dart format on
