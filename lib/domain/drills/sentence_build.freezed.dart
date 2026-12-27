// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentence_build.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SentenceBuild {

 List<String> get tiles;/// The tiles picked so far, in sentence order.
 List<int> get placed;
/// Create a copy of SentenceBuild
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentenceBuildCopyWith<SentenceBuild> get copyWith => _$SentenceBuildCopyWithImpl<SentenceBuild>(this as SentenceBuild, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SentenceBuild;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SentenceBuild&&const DeepCollectionEquality().equals(other.tiles, _this.tiles)&&const DeepCollectionEquality().equals(other.placed, _this.placed));
}


@override
int get hashCode {
  final _this = this as SentenceBuild;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tiles),const DeepCollectionEquality().hash(_this.placed));
}

@override
String toString() {
  final _this = this as SentenceBuild;
  return 'SentenceBuild(tiles: ${_this.tiles}, placed: ${_this.placed})';
}


}

/// @nodoc
abstract mixin class $SentenceBuildCopyWith<$Res>  {
  factory $SentenceBuildCopyWith(SentenceBuild value, $Res Function(SentenceBuild) _then) = _$SentenceBuildCopyWithImpl;
@useResult
$Res call({
 List<String> tiles, List<int> placed
});




}
/// @nodoc
class _$SentenceBuildCopyWithImpl<$Res>
    implements $SentenceBuildCopyWith<$Res> {
  _$SentenceBuildCopyWithImpl(this._self, this._then);

  final SentenceBuild _self;
  final $Res Function(SentenceBuild) _then;

/// Create a copy of SentenceBuild
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tiles = null,Object? placed = null,}) {
  return _then(SentenceBuild(
tiles: null == tiles ? _self.tiles : tiles // ignore: cast_nullable_to_non_nullable
as List<String>,placed: null == placed ? _self.placed : placed // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [SentenceBuild].
extension SentenceBuildPatterns on SentenceBuild {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SentenceBuild value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SentenceBuild() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SentenceBuild value)  $default,){
final _that = this;
switch (_that) {
case _SentenceBuild():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SentenceBuild value)?  $default,){
final _that = this;
switch (_that) {
case _SentenceBuild() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> tiles,  List<int> placed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SentenceBuild() when $default != null:
return $default(_that.tiles,_that.placed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> tiles,  List<int> placed)  $default,) {final _that = this;
switch (_that) {
case _SentenceBuild():
return $default(_that.tiles,_that.placed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> tiles,  List<int> placed)?  $default,) {final _that = this;
switch (_that) {
case _SentenceBuild() when $default != null:
return $default(_that.tiles,_that.placed);case _:
  return null;

}
}

}

/// @nodoc


class _SentenceBuild extends SentenceBuild {
  const _SentenceBuild({required  List<String> tiles,  List<int> placed = const <int>[]}): _tiles = tiles,_placed = placed,super._();
  

 final  List<String> _tiles;
@override List<String> get tiles {
  if (_tiles is EqualUnmodifiableListView) return _tiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiles);
}

/// The tiles picked so far, in sentence order.
 final  List<int> _placed;
/// The tiles picked so far, in sentence order.
@override@JsonKey() List<int> get placed {
  if (_placed is EqualUnmodifiableListView) return _placed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_placed);
}


/// Create a copy of SentenceBuild
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SentenceBuildCopyWith<_SentenceBuild> get copyWith => __$SentenceBuildCopyWithImpl<_SentenceBuild>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SentenceBuild&&const DeepCollectionEquality().equals(other.tiles, _tiles)&&const DeepCollectionEquality().equals(other.placed, _placed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tiles),const DeepCollectionEquality().hash(_placed));
}

@override
String toString() {
    return 'SentenceBuild(tiles: $tiles, placed: $placed)';
}


}

/// @nodoc
abstract mixin class _$SentenceBuildCopyWith<$Res> implements $SentenceBuildCopyWith<$Res> {
  factory _$SentenceBuildCopyWith(_SentenceBuild value, $Res Function(_SentenceBuild) _then) = __$SentenceBuildCopyWithImpl;
@override @useResult
$Res call({
 List<String> tiles, List<int> placed
});




}
/// @nodoc
class __$SentenceBuildCopyWithImpl<$Res>
    implements _$SentenceBuildCopyWith<$Res> {
  __$SentenceBuildCopyWithImpl(this._self, this._then);

  final _SentenceBuild _self;
  final $Res Function(_SentenceBuild) _then;

/// Create a copy of SentenceBuild
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tiles = null,Object? placed = null,}) {
  return _then(_SentenceBuild(
tiles: null == tiles ? _self._tiles : tiles // ignore: cast_nullable_to_non_nullable
as List<String>,placed: null == placed ? _self._placed : placed // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
