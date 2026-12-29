// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sound.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Sound {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Sound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Sound()';
}


}

/// @nodoc
class $SoundCopyWith<$Res>  {
$SoundCopyWith(Sound _, $Res Function(Sound) __);
}


/// Adds pattern-matching-related methods to [Sound].
extension SoundPatterns on Sound {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FrenchSound value)?  french,TResult Function( RecordedSound value)?  recording,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FrenchSound() when french != null:
return french(_that);case RecordedSound() when recording != null:
return recording(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FrenchSound value)  french,required TResult Function( RecordedSound value)  recording,}){
final _that = this;
switch (_that) {
case FrenchSound():
return french(_that);case RecordedSound():
return recording(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FrenchSound value)?  french,TResult? Function( RecordedSound value)?  recording,}){
final _that = this;
switch (_that) {
case FrenchSound() when french != null:
return french(_that);case RecordedSound() when recording != null:
return recording(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String french,  String? asset,  bool slow)?  french,TResult Function( String path)?  recording,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FrenchSound() when french != null:
return french(_that.french,_that.asset,_that.slow);case RecordedSound() when recording != null:
return recording(_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String french,  String? asset,  bool slow)  french,required TResult Function( String path)  recording,}) {final _that = this;
switch (_that) {
case FrenchSound():
return french(_that.french,_that.asset,_that.slow);case RecordedSound():
return recording(_that.path);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String french,  String? asset,  bool slow)?  french,TResult? Function( String path)?  recording,}) {final _that = this;
switch (_that) {
case FrenchSound() when french != null:
return french(_that.french,_that.asset,_that.slow);case RecordedSound() when recording != null:
return recording(_that.path);case _:
  return null;

}
}

}

/// @nodoc


class FrenchSound implements Sound {
  const FrenchSound(this.french, {this.asset, this.slow = false});
  

 final  String french;
 final  String? asset;
@JsonKey() final  bool slow;

/// Create a copy of Sound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrenchSoundCopyWith<FrenchSound> get copyWith => _$FrenchSoundCopyWithImpl<FrenchSound>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FrenchSound&&(identical(other.french, french) || other.french == french)&&(identical(other.asset, asset) || other.asset == asset)&&(identical(other.slow, slow) || other.slow == slow));
}


@override
int get hashCode {
    return Object.hash(runtimeType,french,asset,slow);
}

@override
String toString() {
    return 'Sound.french(french: $french, asset: $asset, slow: $slow)';
}


}

/// @nodoc
abstract mixin class $FrenchSoundCopyWith<$Res> implements $SoundCopyWith<$Res> {
  factory $FrenchSoundCopyWith(FrenchSound value, $Res Function(FrenchSound) _then) = _$FrenchSoundCopyWithImpl;
@useResult
$Res call({
 String french, String? asset, bool slow
});




}
/// @nodoc
class _$FrenchSoundCopyWithImpl<$Res>
    implements $FrenchSoundCopyWith<$Res> {
  _$FrenchSoundCopyWithImpl(this._self, this._then);

  final FrenchSound _self;
  final $Res Function(FrenchSound) _then;

/// Create a copy of Sound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? french = null,Object? asset = freezed,Object? slow = null,}) {
  return _then(FrenchSound(
null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,asset: freezed == asset ? _self.asset : asset // ignore: cast_nullable_to_non_nullable
as String?,slow: null == slow ? _self.slow : slow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class RecordedSound implements Sound {
  const RecordedSound(this.path);
  

 final  String path;

/// Create a copy of Sound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordedSoundCopyWith<RecordedSound> get copyWith => _$RecordedSoundCopyWithImpl<RecordedSound>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordedSound&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path);
}

@override
String toString() {
    return 'Sound.recording(path: $path)';
}


}

/// @nodoc
abstract mixin class $RecordedSoundCopyWith<$Res> implements $SoundCopyWith<$Res> {
  factory $RecordedSoundCopyWith(RecordedSound value, $Res Function(RecordedSound) _then) = _$RecordedSoundCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$RecordedSoundCopyWithImpl<$Res>
    implements $RecordedSoundCopyWith<$Res> {
  _$RecordedSoundCopyWithImpl(this._self, this._then);

  final RecordedSound _self;
  final $Res Function(RecordedSound) _then;

/// Create a copy of Sound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(RecordedSound(
null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
