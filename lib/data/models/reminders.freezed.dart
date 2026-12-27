// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminders.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Reminders {

/// On [days], unless the learner studied already.
 bool get daily;/// When words are ready to review.
 bool get words;/// On the last day to keep a streak.
 bool get streak;/// Minutes after midnight. All of them come at this time.
 int get minuteOfDay;/// For [daily], from 1 for Monday to 7 for Sunday, as in DateTime.weekday.
 Set<int> get days;
/// Create a copy of Reminders
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemindersCopyWith<Reminders> get copyWith => _$RemindersCopyWithImpl<Reminders>(this as Reminders, _$identity);

  /// Serializes this Reminders to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Reminders;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Reminders&&(identical(other.daily, _this.daily) || other.daily == _this.daily)&&(identical(other.words, _this.words) || other.words == _this.words)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.minuteOfDay, _this.minuteOfDay) || other.minuteOfDay == _this.minuteOfDay)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Reminders;
  return Object.hash(runtimeType,_this.daily,_this.words,_this.streak,_this.minuteOfDay,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as Reminders;
  return 'Reminders(daily: ${_this.daily}, words: ${_this.words}, streak: ${_this.streak}, minuteOfDay: ${_this.minuteOfDay}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $RemindersCopyWith<$Res>  {
  factory $RemindersCopyWith(Reminders value, $Res Function(Reminders) _then) = _$RemindersCopyWithImpl;
@useResult
$Res call({
 bool daily, bool words, bool streak, int minuteOfDay, Set<int> days
});




}
/// @nodoc
class _$RemindersCopyWithImpl<$Res>
    implements $RemindersCopyWith<$Res> {
  _$RemindersCopyWithImpl(this._self, this._then);

  final Reminders _self;
  final $Res Function(Reminders) _then;

/// Create a copy of Reminders
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? daily = null,Object? words = null,Object? streak = null,Object? minuteOfDay = null,Object? days = null,}) {
  return _then(Reminders(
daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as bool,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as bool,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as bool,minuteOfDay: null == minuteOfDay ? _self.minuteOfDay : minuteOfDay // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [Reminders].
extension RemindersPatterns on Reminders {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Reminders value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Reminders() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Reminders value)  $default,){
final _that = this;
switch (_that) {
case _Reminders():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Reminders value)?  $default,){
final _that = this;
switch (_that) {
case _Reminders() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool daily,  bool words,  bool streak,  int minuteOfDay,  Set<int> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Reminders() when $default != null:
return $default(_that.daily,_that.words,_that.streak,_that.minuteOfDay,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool daily,  bool words,  bool streak,  int minuteOfDay,  Set<int> days)  $default,) {final _that = this;
switch (_that) {
case _Reminders():
return $default(_that.daily,_that.words,_that.streak,_that.minuteOfDay,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool daily,  bool words,  bool streak,  int minuteOfDay,  Set<int> days)?  $default,) {final _that = this;
switch (_that) {
case _Reminders() when $default != null:
return $default(_that.daily,_that.words,_that.streak,_that.minuteOfDay,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Reminders extends Reminders {
  const _Reminders({this.daily = false, this.words = false, this.streak = false, this.minuteOfDay = 19 * 60 + 30,  Set<int> days = const {1, 2, 3, 4, 5, 6, 7}}): _days = days,super._();
  factory _Reminders.fromJson(Map<String, dynamic> json) => _$RemindersFromJson(json);

/// On [days], unless the learner studied already.
@override@JsonKey() final  bool daily;
/// When words are ready to review.
@override@JsonKey() final  bool words;
/// On the last day to keep a streak.
@override@JsonKey() final  bool streak;
/// Minutes after midnight. All of them come at this time.
@override@JsonKey() final  int minuteOfDay;
/// For [daily], from 1 for Monday to 7 for Sunday, as in DateTime.weekday.
 final  Set<int> _days;
/// For [daily], from 1 for Monday to 7 for Sunday, as in DateTime.weekday.
@override@JsonKey() Set<int> get days {
  if (_days is EqualUnmodifiableSetView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_days);
}


/// Create a copy of Reminders
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemindersCopyWith<_Reminders> get copyWith => __$RemindersCopyWithImpl<_Reminders>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RemindersToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reminders&&(identical(other.daily, daily) || other.daily == daily)&&(identical(other.words, words) || other.words == words)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.minuteOfDay, minuteOfDay) || other.minuteOfDay == minuteOfDay)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,daily,words,streak,minuteOfDay,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'Reminders(daily: $daily, words: $words, streak: $streak, minuteOfDay: $minuteOfDay, days: $days)';
}


}

/// @nodoc
abstract mixin class _$RemindersCopyWith<$Res> implements $RemindersCopyWith<$Res> {
  factory _$RemindersCopyWith(_Reminders value, $Res Function(_Reminders) _then) = __$RemindersCopyWithImpl;
@override @useResult
$Res call({
 bool daily, bool words, bool streak, int minuteOfDay, Set<int> days
});




}
/// @nodoc
class __$RemindersCopyWithImpl<$Res>
    implements _$RemindersCopyWith<$Res> {
  __$RemindersCopyWithImpl(this._self, this._then);

  final _Reminders _self;
  final $Res Function(_Reminders) _then;

/// Create a copy of Reminders
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? daily = null,Object? words = null,Object? streak = null,Object? minuteOfDay = null,Object? days = null,}) {
  return _then(_Reminders(
daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as bool,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as bool,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as bool,minuteOfDay: null == minuteOfDay ? _self.minuteOfDay : minuteOfDay // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}


}

// dart format on
