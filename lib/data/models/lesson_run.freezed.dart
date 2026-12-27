// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_run.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonRun {

/// Answered right.
 Set<String> get doneIds;/// Missed and still to come back, oldest first.
 List<String> get missedIds;/// Missed at least once, even if right later.
 Set<String> get everMissedIds;/// Left out, for example a speaking drill without a mic. Also in
/// [doneIds], but not part of the score.
 Set<String> get skippedIds;/// Time spent on the lesson so far.
 Duration get time;
/// Create a copy of LessonRun
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonRunCopyWith<LessonRun> get copyWith => _$LessonRunCopyWithImpl<LessonRun>(this as LessonRun, _$identity);

  /// Serializes this LessonRun to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LessonRun;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonRun&&const DeepCollectionEquality().equals(other.doneIds, _this.doneIds)&&const DeepCollectionEquality().equals(other.missedIds, _this.missedIds)&&const DeepCollectionEquality().equals(other.everMissedIds, _this.everMissedIds)&&const DeepCollectionEquality().equals(other.skippedIds, _this.skippedIds)&&(identical(other.time, _this.time) || other.time == _this.time));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LessonRun;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.doneIds),const DeepCollectionEquality().hash(_this.missedIds),const DeepCollectionEquality().hash(_this.everMissedIds),const DeepCollectionEquality().hash(_this.skippedIds),_this.time);
}

@override
String toString() {
  final _this = this as LessonRun;
  return 'LessonRun(doneIds: ${_this.doneIds}, missedIds: ${_this.missedIds}, everMissedIds: ${_this.everMissedIds}, skippedIds: ${_this.skippedIds}, time: ${_this.time})';
}


}

/// @nodoc
abstract mixin class $LessonRunCopyWith<$Res>  {
  factory $LessonRunCopyWith(LessonRun value, $Res Function(LessonRun) _then) = _$LessonRunCopyWithImpl;
@useResult
$Res call({
 Set<String> doneIds, List<String> missedIds, Set<String> everMissedIds, Set<String> skippedIds, Duration time
});




}
/// @nodoc
class _$LessonRunCopyWithImpl<$Res>
    implements $LessonRunCopyWith<$Res> {
  _$LessonRunCopyWithImpl(this._self, this._then);

  final LessonRun _self;
  final $Res Function(LessonRun) _then;

/// Create a copy of LessonRun
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? doneIds = null,Object? missedIds = null,Object? everMissedIds = null,Object? skippedIds = null,Object? time = null,}) {
  return _then(LessonRun(
doneIds: null == doneIds ? _self.doneIds : doneIds // ignore: cast_nullable_to_non_nullable
as Set<String>,missedIds: null == missedIds ? _self.missedIds : missedIds // ignore: cast_nullable_to_non_nullable
as List<String>,everMissedIds: null == everMissedIds ? _self.everMissedIds : everMissedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,skippedIds: null == skippedIds ? _self.skippedIds : skippedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonRun].
extension LessonRunPatterns on LessonRun {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonRun value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonRun() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonRun value)  $default,){
final _that = this;
switch (_that) {
case _LessonRun():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonRun value)?  $default,){
final _that = this;
switch (_that) {
case _LessonRun() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<String> doneIds,  List<String> missedIds,  Set<String> everMissedIds,  Set<String> skippedIds,  Duration time)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonRun() when $default != null:
return $default(_that.doneIds,_that.missedIds,_that.everMissedIds,_that.skippedIds,_that.time);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<String> doneIds,  List<String> missedIds,  Set<String> everMissedIds,  Set<String> skippedIds,  Duration time)  $default,) {final _that = this;
switch (_that) {
case _LessonRun():
return $default(_that.doneIds,_that.missedIds,_that.everMissedIds,_that.skippedIds,_that.time);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<String> doneIds,  List<String> missedIds,  Set<String> everMissedIds,  Set<String> skippedIds,  Duration time)?  $default,) {final _that = this;
switch (_that) {
case _LessonRun() when $default != null:
return $default(_that.doneIds,_that.missedIds,_that.everMissedIds,_that.skippedIds,_that.time);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonRun extends LessonRun {
  const _LessonRun({ Set<String> doneIds = const <String>{},  List<String> missedIds = const <String>[],  Set<String> everMissedIds = const <String>{},  Set<String> skippedIds = const <String>{}, this.time = Duration.zero}): _doneIds = doneIds,_missedIds = missedIds,_everMissedIds = everMissedIds,_skippedIds = skippedIds,super._();
  factory _LessonRun.fromJson(Map<String, dynamic> json) => _$LessonRunFromJson(json);

/// Answered right.
 final  Set<String> _doneIds;
/// Answered right.
@override@JsonKey() Set<String> get doneIds {
  if (_doneIds is EqualUnmodifiableSetView) return _doneIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_doneIds);
}

/// Missed and still to come back, oldest first.
 final  List<String> _missedIds;
/// Missed and still to come back, oldest first.
@override@JsonKey() List<String> get missedIds {
  if (_missedIds is EqualUnmodifiableListView) return _missedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missedIds);
}

/// Missed at least once, even if right later.
 final  Set<String> _everMissedIds;
/// Missed at least once, even if right later.
@override@JsonKey() Set<String> get everMissedIds {
  if (_everMissedIds is EqualUnmodifiableSetView) return _everMissedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_everMissedIds);
}

/// Left out, for example a speaking drill without a mic. Also in
/// [doneIds], but not part of the score.
 final  Set<String> _skippedIds;
/// Left out, for example a speaking drill without a mic. Also in
/// [doneIds], but not part of the score.
@override@JsonKey() Set<String> get skippedIds {
  if (_skippedIds is EqualUnmodifiableSetView) return _skippedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_skippedIds);
}

/// Time spent on the lesson so far.
@override@JsonKey() final  Duration time;

/// Create a copy of LessonRun
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonRunCopyWith<_LessonRun> get copyWith => __$LessonRunCopyWithImpl<_LessonRun>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonRunToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonRun&&const DeepCollectionEquality().equals(other.doneIds, _doneIds)&&const DeepCollectionEquality().equals(other.missedIds, _missedIds)&&const DeepCollectionEquality().equals(other.everMissedIds, _everMissedIds)&&const DeepCollectionEquality().equals(other.skippedIds, _skippedIds)&&(identical(other.time, time) || other.time == time));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_doneIds),const DeepCollectionEquality().hash(_missedIds),const DeepCollectionEquality().hash(_everMissedIds),const DeepCollectionEquality().hash(_skippedIds),time);
}

@override
String toString() {
    return 'LessonRun(doneIds: $doneIds, missedIds: $missedIds, everMissedIds: $everMissedIds, skippedIds: $skippedIds, time: $time)';
}


}

/// @nodoc
abstract mixin class _$LessonRunCopyWith<$Res> implements $LessonRunCopyWith<$Res> {
  factory _$LessonRunCopyWith(_LessonRun value, $Res Function(_LessonRun) _then) = __$LessonRunCopyWithImpl;
@override @useResult
$Res call({
 Set<String> doneIds, List<String> missedIds, Set<String> everMissedIds, Set<String> skippedIds, Duration time
});




}
/// @nodoc
class __$LessonRunCopyWithImpl<$Res>
    implements _$LessonRunCopyWith<$Res> {
  __$LessonRunCopyWithImpl(this._self, this._then);

  final _LessonRun _self;
  final $Res Function(_LessonRun) _then;

/// Create a copy of LessonRun
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? doneIds = null,Object? missedIds = null,Object? everMissedIds = null,Object? skippedIds = null,Object? time = null,}) {
  return _then(_LessonRun(
doneIds: null == doneIds ? _self._doneIds : doneIds // ignore: cast_nullable_to_non_nullable
as Set<String>,missedIds: null == missedIds ? _self._missedIds : missedIds // ignore: cast_nullable_to_non_nullable
as List<String>,everMissedIds: null == everMissedIds ? _self._everMissedIds : everMissedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,skippedIds: null == skippedIds ? _self._skippedIds : skippedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
