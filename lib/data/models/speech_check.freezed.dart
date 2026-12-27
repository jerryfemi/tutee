// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speech_check.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpeechCheck {

 List<CheckedWord> get words;
/// Create a copy of SpeechCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeechCheckCopyWith<SpeechCheck> get copyWith => _$SpeechCheckCopyWithImpl<SpeechCheck>(this as SpeechCheck, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpeechCheck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeechCheck&&const DeepCollectionEquality().equals(other.words, _this.words));
}


@override
int get hashCode {
  final _this = this as SpeechCheck;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.words));
}

@override
String toString() {
  final _this = this as SpeechCheck;
  return 'SpeechCheck(words: ${_this.words})';
}


}

/// @nodoc
abstract mixin class $SpeechCheckCopyWith<$Res>  {
  factory $SpeechCheckCopyWith(SpeechCheck value, $Res Function(SpeechCheck) _then) = _$SpeechCheckCopyWithImpl;
@useResult
$Res call({
 List<CheckedWord> words
});




}
/// @nodoc
class _$SpeechCheckCopyWithImpl<$Res>
    implements $SpeechCheckCopyWith<$Res> {
  _$SpeechCheckCopyWithImpl(this._self, this._then);

  final SpeechCheck _self;
  final $Res Function(SpeechCheck) _then;

/// Create a copy of SpeechCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? words = null,}) {
  return _then(SpeechCheck(
null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as List<CheckedWord>,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeechCheck].
extension SpeechCheckPatterns on SpeechCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeechCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeechCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeechCheck value)  $default,){
final _that = this;
switch (_that) {
case _SpeechCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeechCheck value)?  $default,){
final _that = this;
switch (_that) {
case _SpeechCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CheckedWord> words)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeechCheck() when $default != null:
return $default(_that.words);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CheckedWord> words)  $default,) {final _that = this;
switch (_that) {
case _SpeechCheck():
return $default(_that.words);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CheckedWord> words)?  $default,) {final _that = this;
switch (_that) {
case _SpeechCheck() when $default != null:
return $default(_that.words);case _:
  return null;

}
}

}

/// @nodoc


class _SpeechCheck extends SpeechCheck {
  const _SpeechCheck( List<CheckedWord> words): _words = words,super._();
  

 final  List<CheckedWord> _words;
@override List<CheckedWord> get words {
  if (_words is EqualUnmodifiableListView) return _words;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_words);
}


/// Create a copy of SpeechCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeechCheckCopyWith<_SpeechCheck> get copyWith => __$SpeechCheckCopyWithImpl<_SpeechCheck>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeechCheck&&const DeepCollectionEquality().equals(other.words, _words));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_words));
}

@override
String toString() {
    return 'SpeechCheck(words: $words)';
}


}

/// @nodoc
abstract mixin class _$SpeechCheckCopyWith<$Res> implements $SpeechCheckCopyWith<$Res> {
  factory _$SpeechCheckCopyWith(_SpeechCheck value, $Res Function(_SpeechCheck) _then) = __$SpeechCheckCopyWithImpl;
@override @useResult
$Res call({
 List<CheckedWord> words
});




}
/// @nodoc
class __$SpeechCheckCopyWithImpl<$Res>
    implements _$SpeechCheckCopyWith<$Res> {
  __$SpeechCheckCopyWithImpl(this._self, this._then);

  final _SpeechCheck _self;
  final $Res Function(_SpeechCheck) _then;

/// Create a copy of SpeechCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? words = null,}) {
  return _then(_SpeechCheck(
null == words ? _self._words : words // ignore: cast_nullable_to_non_nullable
as List<CheckedWord>,
  ));
}


}

/// @nodoc
mixin _$CheckedWord {

 String get text; bool get isClear;
/// Create a copy of CheckedWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckedWordCopyWith<CheckedWord> get copyWith => _$CheckedWordCopyWithImpl<CheckedWord>(this as CheckedWord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckedWord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckedWord&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.isClear, _this.isClear) || other.isClear == _this.isClear));
}


@override
int get hashCode {
  final _this = this as CheckedWord;
  return Object.hash(runtimeType,_this.text,_this.isClear);
}

@override
String toString() {
  final _this = this as CheckedWord;
  return 'CheckedWord(text: ${_this.text}, isClear: ${_this.isClear})';
}


}

/// @nodoc
abstract mixin class $CheckedWordCopyWith<$Res>  {
  factory $CheckedWordCopyWith(CheckedWord value, $Res Function(CheckedWord) _then) = _$CheckedWordCopyWithImpl;
@useResult
$Res call({
 String text, bool isClear
});




}
/// @nodoc
class _$CheckedWordCopyWithImpl<$Res>
    implements $CheckedWordCopyWith<$Res> {
  _$CheckedWordCopyWithImpl(this._self, this._then);

  final CheckedWord _self;
  final $Res Function(CheckedWord) _then;

/// Create a copy of CheckedWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? isClear = null,}) {
  return _then(CheckedWord(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isClear: null == isClear ? _self.isClear : isClear // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckedWord].
extension CheckedWordPatterns on CheckedWord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckedWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckedWord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckedWord value)  $default,){
final _that = this;
switch (_that) {
case _CheckedWord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckedWord value)?  $default,){
final _that = this;
switch (_that) {
case _CheckedWord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  bool isClear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckedWord() when $default != null:
return $default(_that.text,_that.isClear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  bool isClear)  $default,) {final _that = this;
switch (_that) {
case _CheckedWord():
return $default(_that.text,_that.isClear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  bool isClear)?  $default,) {final _that = this;
switch (_that) {
case _CheckedWord() when $default != null:
return $default(_that.text,_that.isClear);case _:
  return null;

}
}

}

/// @nodoc


class _CheckedWord implements CheckedWord {
  const _CheckedWord(this.text, {required this.isClear});
  

@override final  String text;
@override final  bool isClear;

/// Create a copy of CheckedWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckedWordCopyWith<_CheckedWord> get copyWith => __$CheckedWordCopyWithImpl<_CheckedWord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckedWord&&(identical(other.text, text) || other.text == text)&&(identical(other.isClear, isClear) || other.isClear == isClear));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,isClear);
}

@override
String toString() {
    return 'CheckedWord(text: $text, isClear: $isClear)';
}


}

/// @nodoc
abstract mixin class _$CheckedWordCopyWith<$Res> implements $CheckedWordCopyWith<$Res> {
  factory _$CheckedWordCopyWith(_CheckedWord value, $Res Function(_CheckedWord) _then) = __$CheckedWordCopyWithImpl;
@override @useResult
$Res call({
 String text, bool isClear
});




}
/// @nodoc
class __$CheckedWordCopyWithImpl<$Res>
    implements _$CheckedWordCopyWith<$Res> {
  __$CheckedWordCopyWithImpl(this._self, this._then);

  final _CheckedWord _self;
  final $Res Function(_CheckedWord) _then;

/// Create a copy of CheckedWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? isClear = null,}) {
  return _then(_CheckedWord(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isClear: null == isClear ? _self.isClear : isClear // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
