// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learner_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LearnerPlan {

/// What Pompon calls them. Null when they would rather not say.
 String? get name; StartingPoint get start;/// The level they want to reach.
 CefrLevel get goal; int get minutesPerDay;
/// Create a copy of LearnerPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearnerPlanCopyWith<LearnerPlan> get copyWith => _$LearnerPlanCopyWithImpl<LearnerPlan>(this as LearnerPlan, _$identity);

  /// Serializes this LearnerPlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LearnerPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearnerPlan&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.minutesPerDay, _this.minutesPerDay) || other.minutesPerDay == _this.minutesPerDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LearnerPlan;
  return Object.hash(runtimeType,_this.name,_this.start,_this.goal,_this.minutesPerDay);
}

@override
String toString() {
  final _this = this as LearnerPlan;
  return 'LearnerPlan(name: ${_this.name}, start: ${_this.start}, goal: ${_this.goal}, minutesPerDay: ${_this.minutesPerDay})';
}


}

/// @nodoc
abstract mixin class $LearnerPlanCopyWith<$Res>  {
  factory $LearnerPlanCopyWith(LearnerPlan value, $Res Function(LearnerPlan) _then) = _$LearnerPlanCopyWithImpl;
@useResult
$Res call({
 String? name, StartingPoint start, CefrLevel goal, int minutesPerDay
});




}
/// @nodoc
class _$LearnerPlanCopyWithImpl<$Res>
    implements $LearnerPlanCopyWith<$Res> {
  _$LearnerPlanCopyWithImpl(this._self, this._then);

  final LearnerPlan _self;
  final $Res Function(LearnerPlan) _then;

/// Create a copy of LearnerPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? start = null,Object? goal = null,Object? minutesPerDay = null,}) {
  return _then(LearnerPlan(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as StartingPoint,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as CefrLevel,minutesPerDay: null == minutesPerDay ? _self.minutesPerDay : minutesPerDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LearnerPlan].
extension LearnerPlanPatterns on LearnerPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearnerPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearnerPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearnerPlan value)  $default,){
final _that = this;
switch (_that) {
case _LearnerPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearnerPlan value)?  $default,){
final _that = this;
switch (_that) {
case _LearnerPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  StartingPoint start,  CefrLevel goal,  int minutesPerDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearnerPlan() when $default != null:
return $default(_that.name,_that.start,_that.goal,_that.minutesPerDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  StartingPoint start,  CefrLevel goal,  int minutesPerDay)  $default,) {final _that = this;
switch (_that) {
case _LearnerPlan():
return $default(_that.name,_that.start,_that.goal,_that.minutesPerDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  StartingPoint start,  CefrLevel goal,  int minutesPerDay)?  $default,) {final _that = this;
switch (_that) {
case _LearnerPlan() when $default != null:
return $default(_that.name,_that.start,_that.goal,_that.minutesPerDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LearnerPlan implements LearnerPlan {
  const _LearnerPlan({this.name, this.start = StartingPoint.zero, this.goal = CefrLevel.b2, this.minutesPerDay = 20});
  factory _LearnerPlan.fromJson(Map<String, dynamic> json) => _$LearnerPlanFromJson(json);

/// What Pompon calls them. Null when they would rather not say.
@override final  String? name;
@override@JsonKey() final  StartingPoint start;
/// The level they want to reach.
@override@JsonKey() final  CefrLevel goal;
@override@JsonKey() final  int minutesPerDay;

/// Create a copy of LearnerPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearnerPlanCopyWith<_LearnerPlan> get copyWith => __$LearnerPlanCopyWithImpl<_LearnerPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LearnerPlanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearnerPlan&&(identical(other.name, name) || other.name == name)&&(identical(other.start, start) || other.start == start)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.minutesPerDay, minutesPerDay) || other.minutesPerDay == minutesPerDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,start,goal,minutesPerDay);
}

@override
String toString() {
    return 'LearnerPlan(name: $name, start: $start, goal: $goal, minutesPerDay: $minutesPerDay)';
}


}

/// @nodoc
abstract mixin class _$LearnerPlanCopyWith<$Res> implements $LearnerPlanCopyWith<$Res> {
  factory _$LearnerPlanCopyWith(_LearnerPlan value, $Res Function(_LearnerPlan) _then) = __$LearnerPlanCopyWithImpl;
@override @useResult
$Res call({
 String? name, StartingPoint start, CefrLevel goal, int minutesPerDay
});




}
/// @nodoc
class __$LearnerPlanCopyWithImpl<$Res>
    implements _$LearnerPlanCopyWith<$Res> {
  __$LearnerPlanCopyWithImpl(this._self, this._then);

  final _LearnerPlan _self;
  final $Res Function(_LearnerPlan) _then;

/// Create a copy of LearnerPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? start = null,Object? goal = null,Object? minutesPerDay = null,}) {
  return _then(_LearnerPlan(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as StartingPoint,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as CefrLevel,minutesPerDay: null == minutesPerDay ? _self.minutesPerDay : minutesPerDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
