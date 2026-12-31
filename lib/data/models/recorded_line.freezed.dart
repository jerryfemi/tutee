// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recorded_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecordedLine {

 String get french;/// Asset path of the MP3.
 String get audio;
/// Create a copy of RecordedLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordedLineCopyWith<RecordedLine> get copyWith => _$RecordedLineCopyWithImpl<RecordedLine>(this as RecordedLine, _$identity);

  /// Serializes this RecordedLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecordedLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordedLine&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.audio, _this.audio) || other.audio == _this.audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecordedLine;
  return Object.hash(runtimeType,_this.french,_this.audio);
}

@override
String toString() {
  final _this = this as RecordedLine;
  return 'RecordedLine(french: ${_this.french}, audio: ${_this.audio})';
}


}

/// @nodoc
abstract mixin class $RecordedLineCopyWith<$Res>  {
  factory $RecordedLineCopyWith(RecordedLine value, $Res Function(RecordedLine) _then) = _$RecordedLineCopyWithImpl;
@useResult
$Res call({
 String french, String audio
});




}
/// @nodoc
class _$RecordedLineCopyWithImpl<$Res>
    implements $RecordedLineCopyWith<$Res> {
  _$RecordedLineCopyWithImpl(this._self, this._then);

  final RecordedLine _self;
  final $Res Function(RecordedLine) _then;

/// Create a copy of RecordedLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? french = null,Object? audio = null,}) {
  return _then(RecordedLine(
french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordedLine].
extension RecordedLinePatterns on RecordedLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordedLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordedLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordedLine value)  $default,){
final _that = this;
switch (_that) {
case _RecordedLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordedLine value)?  $default,){
final _that = this;
switch (_that) {
case _RecordedLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String french,  String audio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordedLine() when $default != null:
return $default(_that.french,_that.audio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String french,  String audio)  $default,) {final _that = this;
switch (_that) {
case _RecordedLine():
return $default(_that.french,_that.audio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String french,  String audio)?  $default,) {final _that = this;
switch (_that) {
case _RecordedLine() when $default != null:
return $default(_that.french,_that.audio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecordedLine implements RecordedLine {
  const _RecordedLine({required this.french, required this.audio});
  factory _RecordedLine.fromJson(Map<String, dynamic> json) => _$RecordedLineFromJson(json);

@override final  String french;
/// Asset path of the MP3.
@override final  String audio;

/// Create a copy of RecordedLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordedLineCopyWith<_RecordedLine> get copyWith => __$RecordedLineCopyWithImpl<_RecordedLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecordedLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordedLine&&(identical(other.french, french) || other.french == french)&&(identical(other.audio, audio) || other.audio == audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,french,audio);
}

@override
String toString() {
    return 'RecordedLine(french: $french, audio: $audio)';
}


}

/// @nodoc
abstract mixin class _$RecordedLineCopyWith<$Res> implements $RecordedLineCopyWith<$Res> {
  factory _$RecordedLineCopyWith(_RecordedLine value, $Res Function(_RecordedLine) _then) = __$RecordedLineCopyWithImpl;
@override @useResult
$Res call({
 String french, String audio
});




}
/// @nodoc
class __$RecordedLineCopyWithImpl<$Res>
    implements _$RecordedLineCopyWith<$Res> {
  __$RecordedLineCopyWithImpl(this._self, this._then);

  final _RecordedLine _self;
  final $Res Function(_RecordedLine) _then;

/// Create a copy of RecordedLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? french = null,Object? audio = null,}) {
  return _then(_RecordedLine(
french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
