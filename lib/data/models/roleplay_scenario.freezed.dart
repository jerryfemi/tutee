// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'roleplay_scenario.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RoleplayScenario {

 String get id; String get title;/// Where the scene happens, e.g. "A party in Paris".
 String get setting;/// Who the AI plays, e.g. "a friendly guest meeting you for the first time".
 String get aiRole;/// What the learner should manage to do, in English.
 String get learnerGoal;/// What the AI says first, in French.
 String? get openingLine;/// Phrases the learner is expected to use; the tutor nudges toward them.
 List<String> get targetPhrases;/// After this many exchanges the tutor ends the scene and gives feedback.
 int get maxTurns;
/// Create a copy of RoleplayScenario
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleplayScenarioCopyWith<RoleplayScenario> get copyWith => _$RoleplayScenarioCopyWithImpl<RoleplayScenario>(this as RoleplayScenario, _$identity);

  /// Serializes this RoleplayScenario to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoleplayScenario;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoleplayScenario&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.setting, _this.setting) || other.setting == _this.setting)&&(identical(other.aiRole, _this.aiRole) || other.aiRole == _this.aiRole)&&(identical(other.learnerGoal, _this.learnerGoal) || other.learnerGoal == _this.learnerGoal)&&(identical(other.openingLine, _this.openingLine) || other.openingLine == _this.openingLine)&&const DeepCollectionEquality().equals(other.targetPhrases, _this.targetPhrases)&&(identical(other.maxTurns, _this.maxTurns) || other.maxTurns == _this.maxTurns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoleplayScenario;
  return Object.hash(runtimeType,_this.id,_this.title,_this.setting,_this.aiRole,_this.learnerGoal,_this.openingLine,const DeepCollectionEquality().hash(_this.targetPhrases),_this.maxTurns);
}

@override
String toString() {
  final _this = this as RoleplayScenario;
  return 'RoleplayScenario(id: ${_this.id}, title: ${_this.title}, setting: ${_this.setting}, aiRole: ${_this.aiRole}, learnerGoal: ${_this.learnerGoal}, openingLine: ${_this.openingLine}, targetPhrases: ${_this.targetPhrases}, maxTurns: ${_this.maxTurns})';
}


}

/// @nodoc
abstract mixin class $RoleplayScenarioCopyWith<$Res>  {
  factory $RoleplayScenarioCopyWith(RoleplayScenario value, $Res Function(RoleplayScenario) _then) = _$RoleplayScenarioCopyWithImpl;
@useResult
$Res call({
 String id, String title, String setting, String aiRole, String learnerGoal, String? openingLine, List<String> targetPhrases, int maxTurns
});




}
/// @nodoc
class _$RoleplayScenarioCopyWithImpl<$Res>
    implements $RoleplayScenarioCopyWith<$Res> {
  _$RoleplayScenarioCopyWithImpl(this._self, this._then);

  final RoleplayScenario _self;
  final $Res Function(RoleplayScenario) _then;

/// Create a copy of RoleplayScenario
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? setting = null,Object? aiRole = null,Object? learnerGoal = null,Object? openingLine = freezed,Object? targetPhrases = null,Object? maxTurns = null,}) {
  return _then(RoleplayScenario(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,setting: null == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as String,aiRole: null == aiRole ? _self.aiRole : aiRole // ignore: cast_nullable_to_non_nullable
as String,learnerGoal: null == learnerGoal ? _self.learnerGoal : learnerGoal // ignore: cast_nullable_to_non_nullable
as String,openingLine: freezed == openingLine ? _self.openingLine : openingLine // ignore: cast_nullable_to_non_nullable
as String?,targetPhrases: null == targetPhrases ? _self.targetPhrases : targetPhrases // ignore: cast_nullable_to_non_nullable
as List<String>,maxTurns: null == maxTurns ? _self.maxTurns : maxTurns // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RoleplayScenario].
extension RoleplayScenarioPatterns on RoleplayScenario {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoleplayScenario value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoleplayScenario() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoleplayScenario value)  $default,){
final _that = this;
switch (_that) {
case _RoleplayScenario():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoleplayScenario value)?  $default,){
final _that = this;
switch (_that) {
case _RoleplayScenario() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String setting,  String aiRole,  String learnerGoal,  String? openingLine,  List<String> targetPhrases,  int maxTurns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoleplayScenario() when $default != null:
return $default(_that.id,_that.title,_that.setting,_that.aiRole,_that.learnerGoal,_that.openingLine,_that.targetPhrases,_that.maxTurns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String setting,  String aiRole,  String learnerGoal,  String? openingLine,  List<String> targetPhrases,  int maxTurns)  $default,) {final _that = this;
switch (_that) {
case _RoleplayScenario():
return $default(_that.id,_that.title,_that.setting,_that.aiRole,_that.learnerGoal,_that.openingLine,_that.targetPhrases,_that.maxTurns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String setting,  String aiRole,  String learnerGoal,  String? openingLine,  List<String> targetPhrases,  int maxTurns)?  $default,) {final _that = this;
switch (_that) {
case _RoleplayScenario() when $default != null:
return $default(_that.id,_that.title,_that.setting,_that.aiRole,_that.learnerGoal,_that.openingLine,_that.targetPhrases,_that.maxTurns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoleplayScenario implements RoleplayScenario {
  const _RoleplayScenario({required this.id, required this.title, required this.setting, required this.aiRole, required this.learnerGoal, this.openingLine,  List<String> targetPhrases = const <String>[], this.maxTurns = 6}): _targetPhrases = targetPhrases;
  factory _RoleplayScenario.fromJson(Map<String, dynamic> json) => _$RoleplayScenarioFromJson(json);

@override final  String id;
@override final  String title;
/// Where the scene happens, e.g. "A party in Paris".
@override final  String setting;
/// Who the AI plays, e.g. "a friendly guest meeting you for the first time".
@override final  String aiRole;
/// What the learner should manage to do, in English.
@override final  String learnerGoal;
/// What the AI says first, in French.
@override final  String? openingLine;
/// Phrases the learner is expected to use; the tutor nudges toward them.
 final  List<String> _targetPhrases;
/// Phrases the learner is expected to use; the tutor nudges toward them.
@override@JsonKey() List<String> get targetPhrases {
  if (_targetPhrases is EqualUnmodifiableListView) return _targetPhrases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetPhrases);
}

/// After this many exchanges the tutor ends the scene and gives feedback.
@override@JsonKey() final  int maxTurns;

/// Create a copy of RoleplayScenario
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoleplayScenarioCopyWith<_RoleplayScenario> get copyWith => __$RoleplayScenarioCopyWithImpl<_RoleplayScenario>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoleplayScenarioToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoleplayScenario&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.setting, setting) || other.setting == setting)&&(identical(other.aiRole, aiRole) || other.aiRole == aiRole)&&(identical(other.learnerGoal, learnerGoal) || other.learnerGoal == learnerGoal)&&(identical(other.openingLine, openingLine) || other.openingLine == openingLine)&&const DeepCollectionEquality().equals(other.targetPhrases, _targetPhrases)&&(identical(other.maxTurns, maxTurns) || other.maxTurns == maxTurns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,setting,aiRole,learnerGoal,openingLine,const DeepCollectionEquality().hash(_targetPhrases),maxTurns);
}

@override
String toString() {
    return 'RoleplayScenario(id: $id, title: $title, setting: $setting, aiRole: $aiRole, learnerGoal: $learnerGoal, openingLine: $openingLine, targetPhrases: $targetPhrases, maxTurns: $maxTurns)';
}


}

/// @nodoc
abstract mixin class _$RoleplayScenarioCopyWith<$Res> implements $RoleplayScenarioCopyWith<$Res> {
  factory _$RoleplayScenarioCopyWith(_RoleplayScenario value, $Res Function(_RoleplayScenario) _then) = __$RoleplayScenarioCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String setting, String aiRole, String learnerGoal, String? openingLine, List<String> targetPhrases, int maxTurns
});




}
/// @nodoc
class __$RoleplayScenarioCopyWithImpl<$Res>
    implements _$RoleplayScenarioCopyWith<$Res> {
  __$RoleplayScenarioCopyWithImpl(this._self, this._then);

  final _RoleplayScenario _self;
  final $Res Function(_RoleplayScenario) _then;

/// Create a copy of RoleplayScenario
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? setting = null,Object? aiRole = null,Object? learnerGoal = null,Object? openingLine = freezed,Object? targetPhrases = null,Object? maxTurns = null,}) {
  return _then(_RoleplayScenario(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,setting: null == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as String,aiRole: null == aiRole ? _self.aiRole : aiRole // ignore: cast_nullable_to_non_nullable
as String,learnerGoal: null == learnerGoal ? _self.learnerGoal : learnerGoal // ignore: cast_nullable_to_non_nullable
as String,openingLine: freezed == openingLine ? _self.openingLine : openingLine // ignore: cast_nullable_to_non_nullable
as String?,targetPhrases: null == targetPhrases ? _self._targetPhrases : targetPhrases // ignore: cast_nullable_to_non_nullable
as List<String>,maxTurns: null == maxTurns ? _self.maxTurns : maxTurns // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
