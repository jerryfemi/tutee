// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speed_round.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpeedRound {

/// French -> English.
 Map<String, String> get pairs; List<SpeedWord> get words;/// How many words have been answered.
 int get position;/// Right answers in a row, up to now.
 int get streak; int get bestStreak; int get points;/// Words answered wrong or too late, in French.
 List<String> get missed;
/// Create a copy of SpeedRound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeedRoundCopyWith<SpeedRound> get copyWith => _$SpeedRoundCopyWithImpl<SpeedRound>(this as SpeedRound, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpeedRound;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeedRound&&const DeepCollectionEquality().equals(other.pairs, _this.pairs)&&const DeepCollectionEquality().equals(other.words, _this.words)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.bestStreak, _this.bestStreak) || other.bestStreak == _this.bestStreak)&&(identical(other.points, _this.points) || other.points == _this.points)&&const DeepCollectionEquality().equals(other.missed, _this.missed));
}


@override
int get hashCode {
  final _this = this as SpeedRound;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pairs),const DeepCollectionEquality().hash(_this.words),_this.position,_this.streak,_this.bestStreak,_this.points,const DeepCollectionEquality().hash(_this.missed));
}

@override
String toString() {
  final _this = this as SpeedRound;
  return 'SpeedRound(pairs: ${_this.pairs}, words: ${_this.words}, position: ${_this.position}, streak: ${_this.streak}, bestStreak: ${_this.bestStreak}, points: ${_this.points}, missed: ${_this.missed})';
}


}

/// @nodoc
abstract mixin class $SpeedRoundCopyWith<$Res>  {
  factory $SpeedRoundCopyWith(SpeedRound value, $Res Function(SpeedRound) _then) = _$SpeedRoundCopyWithImpl;
@useResult
$Res call({
 Map<String, String> pairs, List<SpeedWord> words, int position, int streak, int bestStreak, int points, List<String> missed
});




}
/// @nodoc
class _$SpeedRoundCopyWithImpl<$Res>
    implements $SpeedRoundCopyWith<$Res> {
  _$SpeedRoundCopyWithImpl(this._self, this._then);

  final SpeedRound _self;
  final $Res Function(SpeedRound) _then;

/// Create a copy of SpeedRound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pairs = null,Object? words = null,Object? position = null,Object? streak = null,Object? bestStreak = null,Object? points = null,Object? missed = null,}) {
  return _then(SpeedRound(
pairs: null == pairs ? _self.pairs : pairs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as List<SpeedWord>,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeedRound].
extension SpeedRoundPatterns on SpeedRound {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeedRound value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeedRound() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeedRound value)  $default,){
final _that = this;
switch (_that) {
case _SpeedRound():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeedRound value)?  $default,){
final _that = this;
switch (_that) {
case _SpeedRound() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, String> pairs,  List<SpeedWord> words,  int position,  int streak,  int bestStreak,  int points,  List<String> missed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeedRound() when $default != null:
return $default(_that.pairs,_that.words,_that.position,_that.streak,_that.bestStreak,_that.points,_that.missed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, String> pairs,  List<SpeedWord> words,  int position,  int streak,  int bestStreak,  int points,  List<String> missed)  $default,) {final _that = this;
switch (_that) {
case _SpeedRound():
return $default(_that.pairs,_that.words,_that.position,_that.streak,_that.bestStreak,_that.points,_that.missed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, String> pairs,  List<SpeedWord> words,  int position,  int streak,  int bestStreak,  int points,  List<String> missed)?  $default,) {final _that = this;
switch (_that) {
case _SpeedRound() when $default != null:
return $default(_that.pairs,_that.words,_that.position,_that.streak,_that.bestStreak,_that.points,_that.missed);case _:
  return null;

}
}

}

/// @nodoc


class _SpeedRound extends SpeedRound {
  const _SpeedRound({required  Map<String, String> pairs, required  List<SpeedWord> words, this.position = 0, this.streak = 0, this.bestStreak = 0, this.points = 0,  List<String> missed = const <String>[]}): _pairs = pairs,_words = words,_missed = missed,super._();
  

/// French -> English.
 final  Map<String, String> _pairs;
/// French -> English.
@override Map<String, String> get pairs {
  if (_pairs is EqualUnmodifiableMapView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pairs);
}

 final  List<SpeedWord> _words;
@override List<SpeedWord> get words {
  if (_words is EqualUnmodifiableListView) return _words;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_words);
}

/// How many words have been answered.
@override@JsonKey() final  int position;
/// Right answers in a row, up to now.
@override@JsonKey() final  int streak;
@override@JsonKey() final  int bestStreak;
@override@JsonKey() final  int points;
/// Words answered wrong or too late, in French.
 final  List<String> _missed;
/// Words answered wrong or too late, in French.
@override@JsonKey() List<String> get missed {
  if (_missed is EqualUnmodifiableListView) return _missed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missed);
}


/// Create a copy of SpeedRound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeedRoundCopyWith<_SpeedRound> get copyWith => __$SpeedRoundCopyWithImpl<_SpeedRound>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeedRound&&const DeepCollectionEquality().equals(other.pairs, _pairs)&&const DeepCollectionEquality().equals(other.words, _words)&&(identical(other.position, position) || other.position == position)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.bestStreak, bestStreak) || other.bestStreak == bestStreak)&&(identical(other.points, points) || other.points == points)&&const DeepCollectionEquality().equals(other.missed, _missed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pairs),const DeepCollectionEquality().hash(_words),position,streak,bestStreak,points,const DeepCollectionEquality().hash(_missed));
}

@override
String toString() {
    return 'SpeedRound(pairs: $pairs, words: $words, position: $position, streak: $streak, bestStreak: $bestStreak, points: $points, missed: $missed)';
}


}

/// @nodoc
abstract mixin class _$SpeedRoundCopyWith<$Res> implements $SpeedRoundCopyWith<$Res> {
  factory _$SpeedRoundCopyWith(_SpeedRound value, $Res Function(_SpeedRound) _then) = __$SpeedRoundCopyWithImpl;
@override @useResult
$Res call({
 Map<String, String> pairs, List<SpeedWord> words, int position, int streak, int bestStreak, int points, List<String> missed
});




}
/// @nodoc
class __$SpeedRoundCopyWithImpl<$Res>
    implements _$SpeedRoundCopyWith<$Res> {
  __$SpeedRoundCopyWithImpl(this._self, this._then);

  final _SpeedRound _self;
  final $Res Function(_SpeedRound) _then;

/// Create a copy of SpeedRound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pairs = null,Object? words = null,Object? position = null,Object? streak = null,Object? bestStreak = null,Object? points = null,Object? missed = null,}) {
  return _then(_SpeedRound(
pairs: null == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,words: null == words ? _self._words : words // ignore: cast_nullable_to_non_nullable
as List<SpeedWord>,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self._missed : missed // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$SpeedWord {

 String get french; List<String> get options;
/// Create a copy of SpeedWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeedWordCopyWith<SpeedWord> get copyWith => _$SpeedWordCopyWithImpl<SpeedWord>(this as SpeedWord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpeedWord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeedWord&&(identical(other.french, _this.french) || other.french == _this.french)&&const DeepCollectionEquality().equals(other.options, _this.options));
}


@override
int get hashCode {
  final _this = this as SpeedWord;
  return Object.hash(runtimeType,_this.french,const DeepCollectionEquality().hash(_this.options));
}

@override
String toString() {
  final _this = this as SpeedWord;
  return 'SpeedWord(french: ${_this.french}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $SpeedWordCopyWith<$Res>  {
  factory $SpeedWordCopyWith(SpeedWord value, $Res Function(SpeedWord) _then) = _$SpeedWordCopyWithImpl;
@useResult
$Res call({
 String french, List<String> options
});




}
/// @nodoc
class _$SpeedWordCopyWithImpl<$Res>
    implements $SpeedWordCopyWith<$Res> {
  _$SpeedWordCopyWithImpl(this._self, this._then);

  final SpeedWord _self;
  final $Res Function(SpeedWord) _then;

/// Create a copy of SpeedWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? french = null,Object? options = null,}) {
  return _then(SpeedWord(
french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeedWord].
extension SpeedWordPatterns on SpeedWord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeedWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeedWord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeedWord value)  $default,){
final _that = this;
switch (_that) {
case _SpeedWord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeedWord value)?  $default,){
final _that = this;
switch (_that) {
case _SpeedWord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String french,  List<String> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeedWord() when $default != null:
return $default(_that.french,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String french,  List<String> options)  $default,) {final _that = this;
switch (_that) {
case _SpeedWord():
return $default(_that.french,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String french,  List<String> options)?  $default,) {final _that = this;
switch (_that) {
case _SpeedWord() when $default != null:
return $default(_that.french,_that.options);case _:
  return null;

}
}

}

/// @nodoc


class _SpeedWord implements SpeedWord {
  const _SpeedWord({required this.french, required  List<String> options}): _options = options;
  

@override final  String french;
 final  List<String> _options;
@override List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of SpeedWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeedWordCopyWith<_SpeedWord> get copyWith => __$SpeedWordCopyWithImpl<_SpeedWord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeedWord&&(identical(other.french, french) || other.french == french)&&const DeepCollectionEquality().equals(other.options, _options));
}


@override
int get hashCode {
    return Object.hash(runtimeType,french,const DeepCollectionEquality().hash(_options));
}

@override
String toString() {
    return 'SpeedWord(french: $french, options: $options)';
}


}

/// @nodoc
abstract mixin class _$SpeedWordCopyWith<$Res> implements $SpeedWordCopyWith<$Res> {
  factory _$SpeedWordCopyWith(_SpeedWord value, $Res Function(_SpeedWord) _then) = __$SpeedWordCopyWithImpl;
@override @useResult
$Res call({
 String french, List<String> options
});




}
/// @nodoc
class __$SpeedWordCopyWithImpl<$Res>
    implements _$SpeedWordCopyWith<$Res> {
  __$SpeedWordCopyWithImpl(this._self, this._then);

  final _SpeedWord _self;
  final $Res Function(_SpeedWord) _then;

/// Create a copy of SpeedWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? french = null,Object? options = null,}) {
  return _then(_SpeedWord(
french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
