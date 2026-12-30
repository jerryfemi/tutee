// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProgress {

/// What the learner chose when they first opened the app. Null before that,
/// and for progress saved before the app asked.
 LearnerPlan? get plan; LearnerSettings get settings; Set<String> get completedLessonIds; Set<String> get completedUnitIds;/// Lessons started but not finished, by lesson id.
 Map<String, LessonRun> get lessonRuns; String get currentUnitId; int get minutesStudied;/// As of [lastStudyDate]. To show them, use [minutesOn].
 int get minutesThatDay;/// As of [lastStudyDate]. To show it, use [streakOn]: it may be over.
 int get streakDays; int get bestStreak; DateTime? get lastStudyDate;/// The last time a lesson was finished. A review only moves
/// [lastStudyDate].
 DateTime? get lastLessonDate;/// The latest days with a finished lesson or review, as "2026-01-31".
 Set<String> get studyDays;/// Exercises missed in a lesson or in practice, oldest first. One leaves
/// once it is right first time.
 Set<String> get mistakeIds;/// The latest exercises done in practice, oldest first, so that practice
/// brings something else next time.
 Set<String> get practisedIds;/// The last time the learner finished Pompon's pick of the day.
 DateTime? get lastPickDate;/// Where Pompon stood when the learner last saw the road, counted in
/// levels, so he can walk on from there.
@JsonKey(readValue: _readRoadPlace) double? get lastRoadPlace;/// Word flash without its countdown, for people who need or want the time.
 bool get untimedWordFlash;
/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProgressCopyWith<UserProgress> get copyWith => _$UserProgressCopyWithImpl<UserProgress>(this as UserProgress, _$identity);

  /// Serializes this UserProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProgress&&(identical(other.plan, _this.plan) || other.plan == _this.plan)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&const DeepCollectionEquality().equals(other.completedLessonIds, _this.completedLessonIds)&&const DeepCollectionEquality().equals(other.completedUnitIds, _this.completedUnitIds)&&const DeepCollectionEquality().equals(other.lessonRuns, _this.lessonRuns)&&(identical(other.currentUnitId, _this.currentUnitId) || other.currentUnitId == _this.currentUnitId)&&(identical(other.minutesStudied, _this.minutesStudied) || other.minutesStudied == _this.minutesStudied)&&(identical(other.minutesThatDay, _this.minutesThatDay) || other.minutesThatDay == _this.minutesThatDay)&&(identical(other.streakDays, _this.streakDays) || other.streakDays == _this.streakDays)&&(identical(other.bestStreak, _this.bestStreak) || other.bestStreak == _this.bestStreak)&&(identical(other.lastStudyDate, _this.lastStudyDate) || other.lastStudyDate == _this.lastStudyDate)&&(identical(other.lastLessonDate, _this.lastLessonDate) || other.lastLessonDate == _this.lastLessonDate)&&const DeepCollectionEquality().equals(other.studyDays, _this.studyDays)&&const DeepCollectionEquality().equals(other.mistakeIds, _this.mistakeIds)&&const DeepCollectionEquality().equals(other.practisedIds, _this.practisedIds)&&(identical(other.lastPickDate, _this.lastPickDate) || other.lastPickDate == _this.lastPickDate)&&(identical(other.lastRoadPlace, _this.lastRoadPlace) || other.lastRoadPlace == _this.lastRoadPlace)&&(identical(other.untimedWordFlash, _this.untimedWordFlash) || other.untimedWordFlash == _this.untimedWordFlash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserProgress;
  return Object.hash(runtimeType,_this.plan,_this.settings,const DeepCollectionEquality().hash(_this.completedLessonIds),const DeepCollectionEquality().hash(_this.completedUnitIds),const DeepCollectionEquality().hash(_this.lessonRuns),_this.currentUnitId,_this.minutesStudied,_this.minutesThatDay,_this.streakDays,_this.bestStreak,_this.lastStudyDate,_this.lastLessonDate,const DeepCollectionEquality().hash(_this.studyDays),const DeepCollectionEquality().hash(_this.mistakeIds),const DeepCollectionEquality().hash(_this.practisedIds),_this.lastPickDate,_this.lastRoadPlace,_this.untimedWordFlash);
}

@override
String toString() {
  final _this = this as UserProgress;
  return 'UserProgress(plan: ${_this.plan}, settings: ${_this.settings}, completedLessonIds: ${_this.completedLessonIds}, completedUnitIds: ${_this.completedUnitIds}, lessonRuns: ${_this.lessonRuns}, currentUnitId: ${_this.currentUnitId}, minutesStudied: ${_this.minutesStudied}, minutesThatDay: ${_this.minutesThatDay}, streakDays: ${_this.streakDays}, bestStreak: ${_this.bestStreak}, lastStudyDate: ${_this.lastStudyDate}, lastLessonDate: ${_this.lastLessonDate}, studyDays: ${_this.studyDays}, mistakeIds: ${_this.mistakeIds}, practisedIds: ${_this.practisedIds}, lastPickDate: ${_this.lastPickDate}, lastRoadPlace: ${_this.lastRoadPlace}, untimedWordFlash: ${_this.untimedWordFlash})';
}


}

/// @nodoc
abstract mixin class $UserProgressCopyWith<$Res>  {
  factory $UserProgressCopyWith(UserProgress value, $Res Function(UserProgress) _then) = _$UserProgressCopyWithImpl;
@useResult
$Res call({
 LearnerPlan? plan, LearnerSettings settings, Set<String> completedLessonIds, Set<String> completedUnitIds, Map<String, LessonRun> lessonRuns, String currentUnitId, int minutesStudied, int minutesThatDay, int streakDays, int bestStreak, DateTime? lastStudyDate, DateTime? lastLessonDate, Set<String> studyDays, Set<String> mistakeIds, Set<String> practisedIds, DateTime? lastPickDate,@JsonKey(readValue: _readRoadPlace) double? lastRoadPlace, bool untimedWordFlash
});


$LearnerPlanCopyWith<$Res>? get plan;$LearnerSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$UserProgressCopyWithImpl<$Res>
    implements $UserProgressCopyWith<$Res> {
  _$UserProgressCopyWithImpl(this._self, this._then);

  final UserProgress _self;
  final $Res Function(UserProgress) _then;

/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plan = freezed,Object? settings = null,Object? completedLessonIds = null,Object? completedUnitIds = null,Object? lessonRuns = null,Object? currentUnitId = null,Object? minutesStudied = null,Object? minutesThatDay = null,Object? streakDays = null,Object? bestStreak = null,Object? lastStudyDate = freezed,Object? lastLessonDate = freezed,Object? studyDays = null,Object? mistakeIds = null,Object? practisedIds = null,Object? lastPickDate = freezed,Object? lastRoadPlace = freezed,Object? untimedWordFlash = null,}) {
  return _then(UserProgress(
plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as LearnerPlan?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as LearnerSettings,completedLessonIds: null == completedLessonIds ? _self.completedLessonIds : completedLessonIds // ignore: cast_nullable_to_non_nullable
as Set<String>,completedUnitIds: null == completedUnitIds ? _self.completedUnitIds : completedUnitIds // ignore: cast_nullable_to_non_nullable
as Set<String>,lessonRuns: null == lessonRuns ? _self.lessonRuns : lessonRuns // ignore: cast_nullable_to_non_nullable
as Map<String, LessonRun>,currentUnitId: null == currentUnitId ? _self.currentUnitId : currentUnitId // ignore: cast_nullable_to_non_nullable
as String,minutesStudied: null == minutesStudied ? _self.minutesStudied : minutesStudied // ignore: cast_nullable_to_non_nullable
as int,minutesThatDay: null == minutesThatDay ? _self.minutesThatDay : minutesThatDay // ignore: cast_nullable_to_non_nullable
as int,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,lastStudyDate: freezed == lastStudyDate ? _self.lastStudyDate : lastStudyDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLessonDate: freezed == lastLessonDate ? _self.lastLessonDate : lastLessonDate // ignore: cast_nullable_to_non_nullable
as DateTime?,studyDays: null == studyDays ? _self.studyDays : studyDays // ignore: cast_nullable_to_non_nullable
as Set<String>,mistakeIds: null == mistakeIds ? _self.mistakeIds : mistakeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,practisedIds: null == practisedIds ? _self.practisedIds : practisedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,lastPickDate: freezed == lastPickDate ? _self.lastPickDate : lastPickDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lastRoadPlace: freezed == lastRoadPlace ? _self.lastRoadPlace : lastRoadPlace // ignore: cast_nullable_to_non_nullable
as double?,untimedWordFlash: null == untimedWordFlash ? _self.untimedWordFlash : untimedWordFlash // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LearnerPlanCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $LearnerPlanCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LearnerSettingsCopyWith<$Res> get settings {
  
  return $LearnerSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserProgress].
extension UserProgressPatterns on UserProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProgress value)  $default,){
final _that = this;
switch (_that) {
case _UserProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProgress value)?  $default,){
final _that = this;
switch (_that) {
case _UserProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LearnerPlan? plan,  LearnerSettings settings,  Set<String> completedLessonIds,  Set<String> completedUnitIds,  Map<String, LessonRun> lessonRuns,  String currentUnitId,  int minutesStudied,  int minutesThatDay,  int streakDays,  int bestStreak,  DateTime? lastStudyDate,  DateTime? lastLessonDate,  Set<String> studyDays,  Set<String> mistakeIds,  Set<String> practisedIds,  DateTime? lastPickDate, @JsonKey(readValue: _readRoadPlace)  double? lastRoadPlace,  bool untimedWordFlash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProgress() when $default != null:
return $default(_that.plan,_that.settings,_that.completedLessonIds,_that.completedUnitIds,_that.lessonRuns,_that.currentUnitId,_that.minutesStudied,_that.minutesThatDay,_that.streakDays,_that.bestStreak,_that.lastStudyDate,_that.lastLessonDate,_that.studyDays,_that.mistakeIds,_that.practisedIds,_that.lastPickDate,_that.lastRoadPlace,_that.untimedWordFlash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LearnerPlan? plan,  LearnerSettings settings,  Set<String> completedLessonIds,  Set<String> completedUnitIds,  Map<String, LessonRun> lessonRuns,  String currentUnitId,  int minutesStudied,  int minutesThatDay,  int streakDays,  int bestStreak,  DateTime? lastStudyDate,  DateTime? lastLessonDate,  Set<String> studyDays,  Set<String> mistakeIds,  Set<String> practisedIds,  DateTime? lastPickDate, @JsonKey(readValue: _readRoadPlace)  double? lastRoadPlace,  bool untimedWordFlash)  $default,) {final _that = this;
switch (_that) {
case _UserProgress():
return $default(_that.plan,_that.settings,_that.completedLessonIds,_that.completedUnitIds,_that.lessonRuns,_that.currentUnitId,_that.minutesStudied,_that.minutesThatDay,_that.streakDays,_that.bestStreak,_that.lastStudyDate,_that.lastLessonDate,_that.studyDays,_that.mistakeIds,_that.practisedIds,_that.lastPickDate,_that.lastRoadPlace,_that.untimedWordFlash);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LearnerPlan? plan,  LearnerSettings settings,  Set<String> completedLessonIds,  Set<String> completedUnitIds,  Map<String, LessonRun> lessonRuns,  String currentUnitId,  int minutesStudied,  int minutesThatDay,  int streakDays,  int bestStreak,  DateTime? lastStudyDate,  DateTime? lastLessonDate,  Set<String> studyDays,  Set<String> mistakeIds,  Set<String> practisedIds,  DateTime? lastPickDate, @JsonKey(readValue: _readRoadPlace)  double? lastRoadPlace,  bool untimedWordFlash)?  $default,) {final _that = this;
switch (_that) {
case _UserProgress() when $default != null:
return $default(_that.plan,_that.settings,_that.completedLessonIds,_that.completedUnitIds,_that.lessonRuns,_that.currentUnitId,_that.minutesStudied,_that.minutesThatDay,_that.streakDays,_that.bestStreak,_that.lastStudyDate,_that.lastLessonDate,_that.studyDays,_that.mistakeIds,_that.practisedIds,_that.lastPickDate,_that.lastRoadPlace,_that.untimedWordFlash);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProgress extends UserProgress {
  const _UserProgress({this.plan, this.settings = const LearnerSettings(),  Set<String> completedLessonIds = const <String>{},  Set<String> completedUnitIds = const <String>{},  Map<String, LessonRun> lessonRuns = const <String, LessonRun>{}, this.currentUnitId = 'a1-u01', this.minutesStudied = 0, this.minutesThatDay = 0, this.streakDays = 0, this.bestStreak = 0, this.lastStudyDate, this.lastLessonDate,  Set<String> studyDays = const <String>{},  Set<String> mistakeIds = const <String>{},  Set<String> practisedIds = const <String>{}, this.lastPickDate, @JsonKey(readValue: _readRoadPlace) this.lastRoadPlace, this.untimedWordFlash = false}): _completedLessonIds = completedLessonIds,_completedUnitIds = completedUnitIds,_lessonRuns = lessonRuns,_studyDays = studyDays,_mistakeIds = mistakeIds,_practisedIds = practisedIds,super._();
  factory _UserProgress.fromJson(Map<String, dynamic> json) => _$UserProgressFromJson(json);

/// What the learner chose when they first opened the app. Null before that,
/// and for progress saved before the app asked.
@override final  LearnerPlan? plan;
@override@JsonKey() final  LearnerSettings settings;
 final  Set<String> _completedLessonIds;
@override@JsonKey() Set<String> get completedLessonIds {
  if (_completedLessonIds is EqualUnmodifiableSetView) return _completedLessonIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_completedLessonIds);
}

 final  Set<String> _completedUnitIds;
@override@JsonKey() Set<String> get completedUnitIds {
  if (_completedUnitIds is EqualUnmodifiableSetView) return _completedUnitIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_completedUnitIds);
}

/// Lessons started but not finished, by lesson id.
 final  Map<String, LessonRun> _lessonRuns;
/// Lessons started but not finished, by lesson id.
@override@JsonKey() Map<String, LessonRun> get lessonRuns {
  if (_lessonRuns is EqualUnmodifiableMapView) return _lessonRuns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_lessonRuns);
}

@override@JsonKey() final  String currentUnitId;
@override@JsonKey() final  int minutesStudied;
/// As of [lastStudyDate]. To show them, use [minutesOn].
@override@JsonKey() final  int minutesThatDay;
/// As of [lastStudyDate]. To show it, use [streakOn]: it may be over.
@override@JsonKey() final  int streakDays;
@override@JsonKey() final  int bestStreak;
@override final  DateTime? lastStudyDate;
/// The last time a lesson was finished. A review only moves
/// [lastStudyDate].
@override final  DateTime? lastLessonDate;
/// The latest days with a finished lesson or review, as "2026-01-31".
 final  Set<String> _studyDays;
/// The latest days with a finished lesson or review, as "2026-01-31".
@override@JsonKey() Set<String> get studyDays {
  if (_studyDays is EqualUnmodifiableSetView) return _studyDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_studyDays);
}

/// Exercises missed in a lesson or in practice, oldest first. One leaves
/// once it is right first time.
 final  Set<String> _mistakeIds;
/// Exercises missed in a lesson or in practice, oldest first. One leaves
/// once it is right first time.
@override@JsonKey() Set<String> get mistakeIds {
  if (_mistakeIds is EqualUnmodifiableSetView) return _mistakeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_mistakeIds);
}

/// The latest exercises done in practice, oldest first, so that practice
/// brings something else next time.
 final  Set<String> _practisedIds;
/// The latest exercises done in practice, oldest first, so that practice
/// brings something else next time.
@override@JsonKey() Set<String> get practisedIds {
  if (_practisedIds is EqualUnmodifiableSetView) return _practisedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_practisedIds);
}

/// The last time the learner finished Pompon's pick of the day.
@override final  DateTime? lastPickDate;
/// Where Pompon stood when the learner last saw the road, counted in
/// levels, so he can walk on from there.
@override@JsonKey(readValue: _readRoadPlace) final  double? lastRoadPlace;
/// Word flash without its countdown, for people who need or want the time.
@override@JsonKey() final  bool untimedWordFlash;

/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProgressCopyWith<_UserProgress> get copyWith => __$UserProgressCopyWithImpl<_UserProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProgressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProgress&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.completedLessonIds, _completedLessonIds)&&const DeepCollectionEquality().equals(other.completedUnitIds, _completedUnitIds)&&const DeepCollectionEquality().equals(other.lessonRuns, _lessonRuns)&&(identical(other.currentUnitId, currentUnitId) || other.currentUnitId == currentUnitId)&&(identical(other.minutesStudied, minutesStudied) || other.minutesStudied == minutesStudied)&&(identical(other.minutesThatDay, minutesThatDay) || other.minutesThatDay == minutesThatDay)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.bestStreak, bestStreak) || other.bestStreak == bestStreak)&&(identical(other.lastStudyDate, lastStudyDate) || other.lastStudyDate == lastStudyDate)&&(identical(other.lastLessonDate, lastLessonDate) || other.lastLessonDate == lastLessonDate)&&const DeepCollectionEquality().equals(other.studyDays, _studyDays)&&const DeepCollectionEquality().equals(other.mistakeIds, _mistakeIds)&&const DeepCollectionEquality().equals(other.practisedIds, _practisedIds)&&(identical(other.lastPickDate, lastPickDate) || other.lastPickDate == lastPickDate)&&(identical(other.lastRoadPlace, lastRoadPlace) || other.lastRoadPlace == lastRoadPlace)&&(identical(other.untimedWordFlash, untimedWordFlash) || other.untimedWordFlash == untimedWordFlash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,plan,settings,const DeepCollectionEquality().hash(_completedLessonIds),const DeepCollectionEquality().hash(_completedUnitIds),const DeepCollectionEquality().hash(_lessonRuns),currentUnitId,minutesStudied,minutesThatDay,streakDays,bestStreak,lastStudyDate,lastLessonDate,const DeepCollectionEquality().hash(_studyDays),const DeepCollectionEquality().hash(_mistakeIds),const DeepCollectionEquality().hash(_practisedIds),lastPickDate,lastRoadPlace,untimedWordFlash);
}

@override
String toString() {
    return 'UserProgress(plan: $plan, settings: $settings, completedLessonIds: $completedLessonIds, completedUnitIds: $completedUnitIds, lessonRuns: $lessonRuns, currentUnitId: $currentUnitId, minutesStudied: $minutesStudied, minutesThatDay: $minutesThatDay, streakDays: $streakDays, bestStreak: $bestStreak, lastStudyDate: $lastStudyDate, lastLessonDate: $lastLessonDate, studyDays: $studyDays, mistakeIds: $mistakeIds, practisedIds: $practisedIds, lastPickDate: $lastPickDate, lastRoadPlace: $lastRoadPlace, untimedWordFlash: $untimedWordFlash)';
}


}

/// @nodoc
abstract mixin class _$UserProgressCopyWith<$Res> implements $UserProgressCopyWith<$Res> {
  factory _$UserProgressCopyWith(_UserProgress value, $Res Function(_UserProgress) _then) = __$UserProgressCopyWithImpl;
@override @useResult
$Res call({
 LearnerPlan? plan, LearnerSettings settings, Set<String> completedLessonIds, Set<String> completedUnitIds, Map<String, LessonRun> lessonRuns, String currentUnitId, int minutesStudied, int minutesThatDay, int streakDays, int bestStreak, DateTime? lastStudyDate, DateTime? lastLessonDate, Set<String> studyDays, Set<String> mistakeIds, Set<String> practisedIds, DateTime? lastPickDate,@JsonKey(readValue: _readRoadPlace) double? lastRoadPlace, bool untimedWordFlash
});


@override $LearnerPlanCopyWith<$Res>? get plan;@override $LearnerSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$UserProgressCopyWithImpl<$Res>
    implements _$UserProgressCopyWith<$Res> {
  __$UserProgressCopyWithImpl(this._self, this._then);

  final _UserProgress _self;
  final $Res Function(_UserProgress) _then;

/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plan = freezed,Object? settings = null,Object? completedLessonIds = null,Object? completedUnitIds = null,Object? lessonRuns = null,Object? currentUnitId = null,Object? minutesStudied = null,Object? minutesThatDay = null,Object? streakDays = null,Object? bestStreak = null,Object? lastStudyDate = freezed,Object? lastLessonDate = freezed,Object? studyDays = null,Object? mistakeIds = null,Object? practisedIds = null,Object? lastPickDate = freezed,Object? lastRoadPlace = freezed,Object? untimedWordFlash = null,}) {
  return _then(_UserProgress(
plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as LearnerPlan?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as LearnerSettings,completedLessonIds: null == completedLessonIds ? _self._completedLessonIds : completedLessonIds // ignore: cast_nullable_to_non_nullable
as Set<String>,completedUnitIds: null == completedUnitIds ? _self._completedUnitIds : completedUnitIds // ignore: cast_nullable_to_non_nullable
as Set<String>,lessonRuns: null == lessonRuns ? _self._lessonRuns : lessonRuns // ignore: cast_nullable_to_non_nullable
as Map<String, LessonRun>,currentUnitId: null == currentUnitId ? _self.currentUnitId : currentUnitId // ignore: cast_nullable_to_non_nullable
as String,minutesStudied: null == minutesStudied ? _self.minutesStudied : minutesStudied // ignore: cast_nullable_to_non_nullable
as int,minutesThatDay: null == minutesThatDay ? _self.minutesThatDay : minutesThatDay // ignore: cast_nullable_to_non_nullable
as int,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,bestStreak: null == bestStreak ? _self.bestStreak : bestStreak // ignore: cast_nullable_to_non_nullable
as int,lastStudyDate: freezed == lastStudyDate ? _self.lastStudyDate : lastStudyDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLessonDate: freezed == lastLessonDate ? _self.lastLessonDate : lastLessonDate // ignore: cast_nullable_to_non_nullable
as DateTime?,studyDays: null == studyDays ? _self._studyDays : studyDays // ignore: cast_nullable_to_non_nullable
as Set<String>,mistakeIds: null == mistakeIds ? _self._mistakeIds : mistakeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,practisedIds: null == practisedIds ? _self._practisedIds : practisedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,lastPickDate: freezed == lastPickDate ? _self.lastPickDate : lastPickDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lastRoadPlace: freezed == lastRoadPlace ? _self.lastRoadPlace : lastRoadPlace // ignore: cast_nullable_to_non_nullable
as double?,untimedWordFlash: null == untimedWordFlash ? _self.untimedWordFlash : untimedWordFlash // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LearnerPlanCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $LearnerPlanCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}/// Create a copy of UserProgress
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LearnerSettingsCopyWith<$Res> get settings {
  
  return $LearnerSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
