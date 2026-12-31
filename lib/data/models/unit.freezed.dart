// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Unit {

 String get id; CefrLevel get level; int get number; String get title;/// One line for the top of the unit's page.
 String? get summary;/// "By the end of this unit you can..." statements.
 List<String> get goals; List<Lesson> get lessons; RoleplayScenario? get roleplay;/// Pompon saying the lines that no item or exercise has a recording of,
/// mostly right answers. Made by tool/voice/name_answers.dart.
 List<RecordedLine> get answers;
/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitCopyWith<Unit> get copyWith => _$UnitCopyWithImpl<Unit>(this as Unit, _$identity);

  /// Serializes this Unit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Unit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Unit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&const DeepCollectionEquality().equals(other.goals, _this.goals)&&const DeepCollectionEquality().equals(other.lessons, _this.lessons)&&(identical(other.roleplay, _this.roleplay) || other.roleplay == _this.roleplay)&&const DeepCollectionEquality().equals(other.answers, _this.answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Unit;
  return Object.hash(runtimeType,_this.id,_this.level,_this.number,_this.title,_this.summary,const DeepCollectionEquality().hash(_this.goals),const DeepCollectionEquality().hash(_this.lessons),_this.roleplay,const DeepCollectionEquality().hash(_this.answers));
}

@override
String toString() {
  final _this = this as Unit;
  return 'Unit(id: ${_this.id}, level: ${_this.level}, number: ${_this.number}, title: ${_this.title}, summary: ${_this.summary}, goals: ${_this.goals}, lessons: ${_this.lessons}, roleplay: ${_this.roleplay}, answers: ${_this.answers})';
}


}

/// @nodoc
abstract mixin class $UnitCopyWith<$Res>  {
  factory $UnitCopyWith(Unit value, $Res Function(Unit) _then) = _$UnitCopyWithImpl;
@useResult
$Res call({
 String id, CefrLevel level, int number, String title, String? summary, List<String> goals, List<Lesson> lessons, RoleplayScenario? roleplay, List<RecordedLine> answers
});


$RoleplayScenarioCopyWith<$Res>? get roleplay;

}
/// @nodoc
class _$UnitCopyWithImpl<$Res>
    implements $UnitCopyWith<$Res> {
  _$UnitCopyWithImpl(this._self, this._then);

  final Unit _self;
  final $Res Function(Unit) _then;

/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? level = null,Object? number = null,Object? title = null,Object? summary = freezed,Object? goals = null,Object? lessons = null,Object? roleplay = freezed,Object? answers = null,}) {
  return _then(Unit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CefrLevel,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,lessons: null == lessons ? _self.lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<Lesson>,roleplay: freezed == roleplay ? _self.roleplay : roleplay // ignore: cast_nullable_to_non_nullable
as RoleplayScenario?,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<RecordedLine>,
  ));
}
/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoleplayScenarioCopyWith<$Res>? get roleplay {
    if (_self.roleplay == null) {
    return null;
  }

  return $RoleplayScenarioCopyWith<$Res>(_self.roleplay!, (value) {
    return _then(_self.copyWith(roleplay: value));
  });
}
}


/// Adds pattern-matching-related methods to [Unit].
extension UnitPatterns on Unit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Unit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Unit value)  $default,){
final _that = this;
switch (_that) {
case _Unit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Unit value)?  $default,){
final _that = this;
switch (_that) {
case _Unit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  CefrLevel level,  int number,  String title,  String? summary,  List<String> goals,  List<Lesson> lessons,  RoleplayScenario? roleplay,  List<RecordedLine> answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unit() when $default != null:
return $default(_that.id,_that.level,_that.number,_that.title,_that.summary,_that.goals,_that.lessons,_that.roleplay,_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  CefrLevel level,  int number,  String title,  String? summary,  List<String> goals,  List<Lesson> lessons,  RoleplayScenario? roleplay,  List<RecordedLine> answers)  $default,) {final _that = this;
switch (_that) {
case _Unit():
return $default(_that.id,_that.level,_that.number,_that.title,_that.summary,_that.goals,_that.lessons,_that.roleplay,_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  CefrLevel level,  int number,  String title,  String? summary,  List<String> goals,  List<Lesson> lessons,  RoleplayScenario? roleplay,  List<RecordedLine> answers)?  $default,) {final _that = this;
switch (_that) {
case _Unit() when $default != null:
return $default(_that.id,_that.level,_that.number,_that.title,_that.summary,_that.goals,_that.lessons,_that.roleplay,_that.answers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Unit extends Unit {
  const _Unit({required this.id, required this.level, required this.number, required this.title, this.summary, required  List<String> goals, required  List<Lesson> lessons, this.roleplay,  List<RecordedLine> answers = const []}): _goals = goals,_lessons = lessons,_answers = answers,super._();
  factory _Unit.fromJson(Map<String, dynamic> json) => _$UnitFromJson(json);

@override final  String id;
@override final  CefrLevel level;
@override final  int number;
@override final  String title;
/// One line for the top of the unit's page.
@override final  String? summary;
/// "By the end of this unit you can..." statements.
 final  List<String> _goals;
/// "By the end of this unit you can..." statements.
@override List<String> get goals {
  if (_goals is EqualUnmodifiableListView) return _goals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goals);
}

 final  List<Lesson> _lessons;
@override List<Lesson> get lessons {
  if (_lessons is EqualUnmodifiableListView) return _lessons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lessons);
}

@override final  RoleplayScenario? roleplay;
/// Pompon saying the lines that no item or exercise has a recording of,
/// mostly right answers. Made by tool/voice/name_answers.dart.
 final  List<RecordedLine> _answers;
/// Pompon saying the lines that no item or exercise has a recording of,
/// mostly right answers. Made by tool/voice/name_answers.dart.
@override@JsonKey() List<RecordedLine> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}


/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitCopyWith<_Unit> get copyWith => __$UnitCopyWithImpl<_Unit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unit&&(identical(other.id, id) || other.id == id)&&(identical(other.level, level) || other.level == level)&&(identical(other.number, number) || other.number == number)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.goals, _goals)&&const DeepCollectionEquality().equals(other.lessons, _lessons)&&(identical(other.roleplay, roleplay) || other.roleplay == roleplay)&&const DeepCollectionEquality().equals(other.answers, _answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,level,number,title,summary,const DeepCollectionEquality().hash(_goals),const DeepCollectionEquality().hash(_lessons),roleplay,const DeepCollectionEquality().hash(_answers));
}

@override
String toString() {
    return 'Unit(id: $id, level: $level, number: $number, title: $title, summary: $summary, goals: $goals, lessons: $lessons, roleplay: $roleplay, answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$UnitCopyWith<$Res> implements $UnitCopyWith<$Res> {
  factory _$UnitCopyWith(_Unit value, $Res Function(_Unit) _then) = __$UnitCopyWithImpl;
@override @useResult
$Res call({
 String id, CefrLevel level, int number, String title, String? summary, List<String> goals, List<Lesson> lessons, RoleplayScenario? roleplay, List<RecordedLine> answers
});


@override $RoleplayScenarioCopyWith<$Res>? get roleplay;

}
/// @nodoc
class __$UnitCopyWithImpl<$Res>
    implements _$UnitCopyWith<$Res> {
  __$UnitCopyWithImpl(this._self, this._then);

  final _Unit _self;
  final $Res Function(_Unit) _then;

/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? level = null,Object? number = null,Object? title = null,Object? summary = freezed,Object? goals = null,Object? lessons = null,Object? roleplay = freezed,Object? answers = null,}) {
  return _then(_Unit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CefrLevel,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,goals: null == goals ? _self._goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,lessons: null == lessons ? _self._lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<Lesson>,roleplay: freezed == roleplay ? _self.roleplay : roleplay // ignore: cast_nullable_to_non_nullable
as RoleplayScenario?,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<RecordedLine>,
  ));
}

/// Create a copy of Unit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoleplayScenarioCopyWith<$Res>? get roleplay {
    if (_self.roleplay == null) {
    return null;
  }

  return $RoleplayScenarioCopyWith<$Res>(_self.roleplay!, (value) {
    return _then(_self.copyWith(roleplay: value));
  });
}
}


/// @nodoc
mixin _$Lesson {

 String get id; String get title; LessonKind get kind; List<LessonItem> get items; List<Exercise> get exercises;/// How many exercises each phase has, in order (warm-up, meet, recognise,
/// use, speak, wrap-up; for a sound stop hear, see, say, use). Empty until
/// a lesson is fully written.
 List<int> get phaseSizes;/// What its words are about, in a word or two, e.g. "Greetings". Lessons
/// can share one. The learner can practise it on its own.
 String? get topic;/// What the learner can do afterwards, such as "You can greet anyone in
/// French."
 String? get outcome;
/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonCopyWith<Lesson> get copyWith => _$LessonCopyWithImpl<Lesson>(this as Lesson, _$identity);

  /// Serializes this Lesson to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Lesson;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lesson&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.exercises, _this.exercises)&&const DeepCollectionEquality().equals(other.phaseSizes, _this.phaseSizes)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Lesson;
  return Object.hash(runtimeType,_this.id,_this.title,_this.kind,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.exercises),const DeepCollectionEquality().hash(_this.phaseSizes),_this.topic,_this.outcome);
}

@override
String toString() {
  final _this = this as Lesson;
  return 'Lesson(id: ${_this.id}, title: ${_this.title}, kind: ${_this.kind}, items: ${_this.items}, exercises: ${_this.exercises}, phaseSizes: ${_this.phaseSizes}, topic: ${_this.topic}, outcome: ${_this.outcome})';
}


}

/// @nodoc
abstract mixin class $LessonCopyWith<$Res>  {
  factory $LessonCopyWith(Lesson value, $Res Function(Lesson) _then) = _$LessonCopyWithImpl;
@useResult
$Res call({
 String id, String title, LessonKind kind, List<LessonItem> items, List<Exercise> exercises, List<int> phaseSizes, String? topic, String? outcome
});




}
/// @nodoc
class _$LessonCopyWithImpl<$Res>
    implements $LessonCopyWith<$Res> {
  _$LessonCopyWithImpl(this._self, this._then);

  final Lesson _self;
  final $Res Function(Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? kind = null,Object? items = null,Object? exercises = null,Object? phaseSizes = null,Object? topic = freezed,Object? outcome = freezed,}) {
  return _then(Lesson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as LessonKind,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LessonItem>,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<Exercise>,phaseSizes: null == phaseSizes ? _self.phaseSizes : phaseSizes // ignore: cast_nullable_to_non_nullable
as List<int>,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Lesson].
extension LessonPatterns on Lesson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lesson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lesson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lesson value)  $default,){
final _that = this;
switch (_that) {
case _Lesson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lesson value)?  $default,){
final _that = this;
switch (_that) {
case _Lesson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  LessonKind kind,  List<LessonItem> items,  List<Exercise> exercises,  List<int> phaseSizes,  String? topic,  String? outcome)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.kind,_that.items,_that.exercises,_that.phaseSizes,_that.topic,_that.outcome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  LessonKind kind,  List<LessonItem> items,  List<Exercise> exercises,  List<int> phaseSizes,  String? topic,  String? outcome)  $default,) {final _that = this;
switch (_that) {
case _Lesson():
return $default(_that.id,_that.title,_that.kind,_that.items,_that.exercises,_that.phaseSizes,_that.topic,_that.outcome);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  LessonKind kind,  List<LessonItem> items,  List<Exercise> exercises,  List<int> phaseSizes,  String? topic,  String? outcome)?  $default,) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.kind,_that.items,_that.exercises,_that.phaseSizes,_that.topic,_that.outcome);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Lesson extends Lesson {
  const _Lesson({required this.id, required this.title, this.kind = LessonKind.words, required  List<LessonItem> items, required  List<Exercise> exercises,  List<int> phaseSizes = const <int>[], this.topic, this.outcome}): _items = items,_exercises = exercises,_phaseSizes = phaseSizes,super._();
  factory _Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  LessonKind kind;
 final  List<LessonItem> _items;
@override List<LessonItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<Exercise> _exercises;
@override List<Exercise> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}

/// How many exercises each phase has, in order (warm-up, meet, recognise,
/// use, speak, wrap-up; for a sound stop hear, see, say, use). Empty until
/// a lesson is fully written.
 final  List<int> _phaseSizes;
/// How many exercises each phase has, in order (warm-up, meet, recognise,
/// use, speak, wrap-up; for a sound stop hear, see, say, use). Empty until
/// a lesson is fully written.
@override@JsonKey() List<int> get phaseSizes {
  if (_phaseSizes is EqualUnmodifiableListView) return _phaseSizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_phaseSizes);
}

/// What its words are about, in a word or two, e.g. "Greetings". Lessons
/// can share one. The learner can practise it on its own.
@override final  String? topic;
/// What the learner can do afterwards, such as "You can greet anyone in
/// French."
@override final  String? outcome;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonCopyWith<_Lesson> get copyWith => __$LessonCopyWithImpl<_Lesson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lesson&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.exercises, _exercises)&&const DeepCollectionEquality().equals(other.phaseSizes, _phaseSizes)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.outcome, outcome) || other.outcome == outcome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,kind,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_exercises),const DeepCollectionEquality().hash(_phaseSizes),topic,outcome);
}

@override
String toString() {
    return 'Lesson(id: $id, title: $title, kind: $kind, items: $items, exercises: $exercises, phaseSizes: $phaseSizes, topic: $topic, outcome: $outcome)';
}


}

/// @nodoc
abstract mixin class _$LessonCopyWith<$Res> implements $LessonCopyWith<$Res> {
  factory _$LessonCopyWith(_Lesson value, $Res Function(_Lesson) _then) = __$LessonCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, LessonKind kind, List<LessonItem> items, List<Exercise> exercises, List<int> phaseSizes, String? topic, String? outcome
});




}
/// @nodoc
class __$LessonCopyWithImpl<$Res>
    implements _$LessonCopyWith<$Res> {
  __$LessonCopyWithImpl(this._self, this._then);

  final _Lesson _self;
  final $Res Function(_Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? kind = null,Object? items = null,Object? exercises = null,Object? phaseSizes = null,Object? topic = freezed,Object? outcome = freezed,}) {
  return _then(_Lesson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as LessonKind,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LessonItem>,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<Exercise>,phaseSizes: null == phaseSizes ? _self._phaseSizes : phaseSizes // ignore: cast_nullable_to_non_nullable
as List<int>,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
