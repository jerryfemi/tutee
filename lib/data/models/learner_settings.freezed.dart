// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learner_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LearnerSettings {

 SpeakingSpeed get speed;/// The English under Pompon's French lines.
 bool get showEnglish; Reminders get reminders;/// New lessons download only on Wi-Fi.
 bool get wifiOnly;
/// Create a copy of LearnerSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearnerSettingsCopyWith<LearnerSettings> get copyWith => _$LearnerSettingsCopyWithImpl<LearnerSettings>(this as LearnerSettings, _$identity);

  /// Serializes this LearnerSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LearnerSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearnerSettings&&(identical(other.speed, _this.speed) || other.speed == _this.speed)&&(identical(other.showEnglish, _this.showEnglish) || other.showEnglish == _this.showEnglish)&&(identical(other.reminders, _this.reminders) || other.reminders == _this.reminders)&&(identical(other.wifiOnly, _this.wifiOnly) || other.wifiOnly == _this.wifiOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LearnerSettings;
  return Object.hash(runtimeType,_this.speed,_this.showEnglish,_this.reminders,_this.wifiOnly);
}

@override
String toString() {
  final _this = this as LearnerSettings;
  return 'LearnerSettings(speed: ${_this.speed}, showEnglish: ${_this.showEnglish}, reminders: ${_this.reminders}, wifiOnly: ${_this.wifiOnly})';
}


}

/// @nodoc
abstract mixin class $LearnerSettingsCopyWith<$Res>  {
  factory $LearnerSettingsCopyWith(LearnerSettings value, $Res Function(LearnerSettings) _then) = _$LearnerSettingsCopyWithImpl;
@useResult
$Res call({
 SpeakingSpeed speed, bool showEnglish, Reminders reminders, bool wifiOnly
});


$RemindersCopyWith<$Res> get reminders;

}
/// @nodoc
class _$LearnerSettingsCopyWithImpl<$Res>
    implements $LearnerSettingsCopyWith<$Res> {
  _$LearnerSettingsCopyWithImpl(this._self, this._then);

  final LearnerSettings _self;
  final $Res Function(LearnerSettings) _then;

/// Create a copy of LearnerSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speed = null,Object? showEnglish = null,Object? reminders = null,Object? wifiOnly = null,}) {
  return _then(LearnerSettings(
speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as SpeakingSpeed,showEnglish: null == showEnglish ? _self.showEnglish : showEnglish // ignore: cast_nullable_to_non_nullable
as bool,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as Reminders,wifiOnly: null == wifiOnly ? _self.wifiOnly : wifiOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of LearnerSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemindersCopyWith<$Res> get reminders {
  
  return $RemindersCopyWith<$Res>(_self.reminders, (value) {
    return _then(_self.copyWith(reminders: value));
  });
}
}


/// Adds pattern-matching-related methods to [LearnerSettings].
extension LearnerSettingsPatterns on LearnerSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearnerSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearnerSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearnerSettings value)  $default,){
final _that = this;
switch (_that) {
case _LearnerSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearnerSettings value)?  $default,){
final _that = this;
switch (_that) {
case _LearnerSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SpeakingSpeed speed,  bool showEnglish,  Reminders reminders,  bool wifiOnly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearnerSettings() when $default != null:
return $default(_that.speed,_that.showEnglish,_that.reminders,_that.wifiOnly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SpeakingSpeed speed,  bool showEnglish,  Reminders reminders,  bool wifiOnly)  $default,) {final _that = this;
switch (_that) {
case _LearnerSettings():
return $default(_that.speed,_that.showEnglish,_that.reminders,_that.wifiOnly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SpeakingSpeed speed,  bool showEnglish,  Reminders reminders,  bool wifiOnly)?  $default,) {final _that = this;
switch (_that) {
case _LearnerSettings() when $default != null:
return $default(_that.speed,_that.showEnglish,_that.reminders,_that.wifiOnly);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LearnerSettings implements LearnerSettings {
  const _LearnerSettings({this.speed = SpeakingSpeed.normal, this.showEnglish = true, this.reminders = const Reminders(), this.wifiOnly = false});
  factory _LearnerSettings.fromJson(Map<String, dynamic> json) => _$LearnerSettingsFromJson(json);

@override@JsonKey() final  SpeakingSpeed speed;
/// The English under Pompon's French lines.
@override@JsonKey() final  bool showEnglish;
@override@JsonKey() final  Reminders reminders;
/// New lessons download only on Wi-Fi.
@override@JsonKey() final  bool wifiOnly;

/// Create a copy of LearnerSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearnerSettingsCopyWith<_LearnerSettings> get copyWith => __$LearnerSettingsCopyWithImpl<_LearnerSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LearnerSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearnerSettings&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.showEnglish, showEnglish) || other.showEnglish == showEnglish)&&(identical(other.reminders, reminders) || other.reminders == reminders)&&(identical(other.wifiOnly, wifiOnly) || other.wifiOnly == wifiOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,speed,showEnglish,reminders,wifiOnly);
}

@override
String toString() {
    return 'LearnerSettings(speed: $speed, showEnglish: $showEnglish, reminders: $reminders, wifiOnly: $wifiOnly)';
}


}

/// @nodoc
abstract mixin class _$LearnerSettingsCopyWith<$Res> implements $LearnerSettingsCopyWith<$Res> {
  factory _$LearnerSettingsCopyWith(_LearnerSettings value, $Res Function(_LearnerSettings) _then) = __$LearnerSettingsCopyWithImpl;
@override @useResult
$Res call({
 SpeakingSpeed speed, bool showEnglish, Reminders reminders, bool wifiOnly
});


@override $RemindersCopyWith<$Res> get reminders;

}
/// @nodoc
class __$LearnerSettingsCopyWithImpl<$Res>
    implements _$LearnerSettingsCopyWith<$Res> {
  __$LearnerSettingsCopyWithImpl(this._self, this._then);

  final _LearnerSettings _self;
  final $Res Function(_LearnerSettings) _then;

/// Create a copy of LearnerSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speed = null,Object? showEnglish = null,Object? reminders = null,Object? wifiOnly = null,}) {
  return _then(_LearnerSettings(
speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as SpeakingSpeed,showEnglish: null == showEnglish ? _self.showEnglish : showEnglish // ignore: cast_nullable_to_non_nullable
as bool,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as Reminders,wifiOnly: null == wifiOnly ? _self.wifiOnly : wifiOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LearnerSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RemindersCopyWith<$Res> get reminders {
  
  return $RemindersCopyWith<$Res>(_self.reminders, (value) {
    return _then(_self.copyWith(reminders: value));
  });
}
}

// dart format on
