// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'match_round.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MatchRound {

 Map<String, String> get pairs; List<String> get lefts; List<String> get rights;/// The left side of every pair found so far.
 Set<String> get found; int get misses;
/// Create a copy of MatchRound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchRoundCopyWith<MatchRound> get copyWith => _$MatchRoundCopyWithImpl<MatchRound>(this as MatchRound, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MatchRound;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchRound&&const DeepCollectionEquality().equals(other.pairs, _this.pairs)&&const DeepCollectionEquality().equals(other.lefts, _this.lefts)&&const DeepCollectionEquality().equals(other.rights, _this.rights)&&const DeepCollectionEquality().equals(other.found, _this.found)&&(identical(other.misses, _this.misses) || other.misses == _this.misses));
}


@override
int get hashCode {
  final _this = this as MatchRound;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pairs),const DeepCollectionEquality().hash(_this.lefts),const DeepCollectionEquality().hash(_this.rights),const DeepCollectionEquality().hash(_this.found),_this.misses);
}

@override
String toString() {
  final _this = this as MatchRound;
  return 'MatchRound(pairs: ${_this.pairs}, lefts: ${_this.lefts}, rights: ${_this.rights}, found: ${_this.found}, misses: ${_this.misses})';
}


}

/// @nodoc
abstract mixin class $MatchRoundCopyWith<$Res>  {
  factory $MatchRoundCopyWith(MatchRound value, $Res Function(MatchRound) _then) = _$MatchRoundCopyWithImpl;
@useResult
$Res call({
 Map<String, String> pairs, List<String> lefts, List<String> rights, Set<String> found, int misses
});




}
/// @nodoc
class _$MatchRoundCopyWithImpl<$Res>
    implements $MatchRoundCopyWith<$Res> {
  _$MatchRoundCopyWithImpl(this._self, this._then);

  final MatchRound _self;
  final $Res Function(MatchRound) _then;

/// Create a copy of MatchRound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pairs = null,Object? lefts = null,Object? rights = null,Object? found = null,Object? misses = null,}) {
  return _then(MatchRound(
pairs: null == pairs ? _self.pairs : pairs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,lefts: null == lefts ? _self.lefts : lefts // ignore: cast_nullable_to_non_nullable
as List<String>,rights: null == rights ? _self.rights : rights // ignore: cast_nullable_to_non_nullable
as List<String>,found: null == found ? _self.found : found // ignore: cast_nullable_to_non_nullable
as Set<String>,misses: null == misses ? _self.misses : misses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MatchRound].
extension MatchRoundPatterns on MatchRound {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MatchRound value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MatchRound() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MatchRound value)  $default,){
final _that = this;
switch (_that) {
case _MatchRound():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MatchRound value)?  $default,){
final _that = this;
switch (_that) {
case _MatchRound() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, String> pairs,  List<String> lefts,  List<String> rights,  Set<String> found,  int misses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MatchRound() when $default != null:
return $default(_that.pairs,_that.lefts,_that.rights,_that.found,_that.misses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, String> pairs,  List<String> lefts,  List<String> rights,  Set<String> found,  int misses)  $default,) {final _that = this;
switch (_that) {
case _MatchRound():
return $default(_that.pairs,_that.lefts,_that.rights,_that.found,_that.misses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, String> pairs,  List<String> lefts,  List<String> rights,  Set<String> found,  int misses)?  $default,) {final _that = this;
switch (_that) {
case _MatchRound() when $default != null:
return $default(_that.pairs,_that.lefts,_that.rights,_that.found,_that.misses);case _:
  return null;

}
}

}

/// @nodoc


class _MatchRound extends MatchRound {
  const _MatchRound({required  Map<String, String> pairs, required  List<String> lefts, required  List<String> rights,  Set<String> found = const <String>{}, this.misses = 0}): _pairs = pairs,_lefts = lefts,_rights = rights,_found = found,super._();
  

 final  Map<String, String> _pairs;
@override Map<String, String> get pairs {
  if (_pairs is EqualUnmodifiableMapView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pairs);
}

 final  List<String> _lefts;
@override List<String> get lefts {
  if (_lefts is EqualUnmodifiableListView) return _lefts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lefts);
}

 final  List<String> _rights;
@override List<String> get rights {
  if (_rights is EqualUnmodifiableListView) return _rights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rights);
}

/// The left side of every pair found so far.
 final  Set<String> _found;
/// The left side of every pair found so far.
@override@JsonKey() Set<String> get found {
  if (_found is EqualUnmodifiableSetView) return _found;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_found);
}

@override@JsonKey() final  int misses;

/// Create a copy of MatchRound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchRoundCopyWith<_MatchRound> get copyWith => __$MatchRoundCopyWithImpl<_MatchRound>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MatchRound&&const DeepCollectionEquality().equals(other.pairs, _pairs)&&const DeepCollectionEquality().equals(other.lefts, _lefts)&&const DeepCollectionEquality().equals(other.rights, _rights)&&const DeepCollectionEquality().equals(other.found, _found)&&(identical(other.misses, misses) || other.misses == misses));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pairs),const DeepCollectionEquality().hash(_lefts),const DeepCollectionEquality().hash(_rights),const DeepCollectionEquality().hash(_found),misses);
}

@override
String toString() {
    return 'MatchRound(pairs: $pairs, lefts: $lefts, rights: $rights, found: $found, misses: $misses)';
}


}

/// @nodoc
abstract mixin class _$MatchRoundCopyWith<$Res> implements $MatchRoundCopyWith<$Res> {
  factory _$MatchRoundCopyWith(_MatchRound value, $Res Function(_MatchRound) _then) = __$MatchRoundCopyWithImpl;
@override @useResult
$Res call({
 Map<String, String> pairs, List<String> lefts, List<String> rights, Set<String> found, int misses
});




}
/// @nodoc
class __$MatchRoundCopyWithImpl<$Res>
    implements _$MatchRoundCopyWith<$Res> {
  __$MatchRoundCopyWithImpl(this._self, this._then);

  final _MatchRound _self;
  final $Res Function(_MatchRound) _then;

/// Create a copy of MatchRound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pairs = null,Object? lefts = null,Object? rights = null,Object? found = null,Object? misses = null,}) {
  return _then(_MatchRound(
pairs: null == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,lefts: null == lefts ? _self._lefts : lefts // ignore: cast_nullable_to_non_nullable
as List<String>,rights: null == rights ? _self._rights : rights // ignore: cast_nullable_to_non_nullable
as List<String>,found: null == found ? _self._found : found // ignore: cast_nullable_to_non_nullable
as Set<String>,misses: null == misses ? _self.misses : misses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
