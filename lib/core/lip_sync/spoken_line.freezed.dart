// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spoken_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpokenLine {

 String get french;/// How long it takes: known for a recording, a guess for a device voice.
 Duration get length;/// Where the word being said begins in [french]. Some voices tell us.
 int get letter;
/// Create a copy of SpokenLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpokenLineCopyWith<SpokenLine> get copyWith => _$SpokenLineCopyWithImpl<SpokenLine>(this as SpokenLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpokenLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpokenLine&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.length, _this.length) || other.length == _this.length)&&(identical(other.letter, _this.letter) || other.letter == _this.letter));
}


@override
int get hashCode {
  final _this = this as SpokenLine;
  return Object.hash(runtimeType,_this.french,_this.length,_this.letter);
}

@override
String toString() {
  final _this = this as SpokenLine;
  return 'SpokenLine(french: ${_this.french}, length: ${_this.length}, letter: ${_this.letter})';
}


}

/// @nodoc
abstract mixin class $SpokenLineCopyWith<$Res>  {
  factory $SpokenLineCopyWith(SpokenLine value, $Res Function(SpokenLine) _then) = _$SpokenLineCopyWithImpl;
@useResult
$Res call({
 String french, Duration length, int letter
});




}
/// @nodoc
class _$SpokenLineCopyWithImpl<$Res>
    implements $SpokenLineCopyWith<$Res> {
  _$SpokenLineCopyWithImpl(this._self, this._then);

  final SpokenLine _self;
  final $Res Function(SpokenLine) _then;

/// Create a copy of SpokenLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? french = null,Object? length = null,Object? letter = null,}) {
  return _then(SpokenLine(
french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration,letter: null == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SpokenLine].
extension SpokenLinePatterns on SpokenLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpokenLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpokenLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpokenLine value)  $default,){
final _that = this;
switch (_that) {
case _SpokenLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpokenLine value)?  $default,){
final _that = this;
switch (_that) {
case _SpokenLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String french,  Duration length,  int letter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpokenLine() when $default != null:
return $default(_that.french,_that.length,_that.letter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String french,  Duration length,  int letter)  $default,) {final _that = this;
switch (_that) {
case _SpokenLine():
return $default(_that.french,_that.length,_that.letter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String french,  Duration length,  int letter)?  $default,) {final _that = this;
switch (_that) {
case _SpokenLine() when $default != null:
return $default(_that.french,_that.length,_that.letter);case _:
  return null;

}
}

}

/// @nodoc


class _SpokenLine implements SpokenLine {
  const _SpokenLine({required this.french, required this.length, this.letter = 0});
  

@override final  String french;
/// How long it takes: known for a recording, a guess for a device voice.
@override final  Duration length;
/// Where the word being said begins in [french]. Some voices tell us.
@override@JsonKey() final  int letter;

/// Create a copy of SpokenLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpokenLineCopyWith<_SpokenLine> get copyWith => __$SpokenLineCopyWithImpl<_SpokenLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpokenLine&&(identical(other.french, french) || other.french == french)&&(identical(other.length, length) || other.length == length)&&(identical(other.letter, letter) || other.letter == letter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,french,length,letter);
}

@override
String toString() {
    return 'SpokenLine(french: $french, length: $length, letter: $letter)';
}


}

/// @nodoc
abstract mixin class _$SpokenLineCopyWith<$Res> implements $SpokenLineCopyWith<$Res> {
  factory _$SpokenLineCopyWith(_SpokenLine value, $Res Function(_SpokenLine) _then) = __$SpokenLineCopyWithImpl;
@override @useResult
$Res call({
 String french, Duration length, int letter
});




}
/// @nodoc
class __$SpokenLineCopyWithImpl<$Res>
    implements _$SpokenLineCopyWith<$Res> {
  __$SpokenLineCopyWithImpl(this._self, this._then);

  final _SpokenLine _self;
  final $Res Function(_SpokenLine) _then;

/// Create a copy of SpokenLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? french = null,Object? length = null,Object? letter = null,}) {
  return _then(_SpokenLine(
french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration,letter: null == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
