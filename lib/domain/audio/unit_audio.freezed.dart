// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unit_audio.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UnitAudio {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitAudio);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UnitAudio()';
}


}

/// @nodoc
class $UnitAudioCopyWith<$Res>  {
$UnitAudioCopyWith(UnitAudio _, $Res Function(UnitAudio) __);
}


/// Adds pattern-matching-related methods to [UnitAudio].
extension UnitAudioPatterns on UnitAudio {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AudioReady value)?  ready,TResult Function( AudioPreparing value)?  preparing,TResult Function( AudioOffline value)?  offline,TResult Function( AudioWaitingForWifi value)?  waitingForWifi,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AudioReady() when ready != null:
return ready(_that);case AudioPreparing() when preparing != null:
return preparing(_that);case AudioOffline() when offline != null:
return offline(_that);case AudioWaitingForWifi() when waitingForWifi != null:
return waitingForWifi(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AudioReady value)  ready,required TResult Function( AudioPreparing value)  preparing,required TResult Function( AudioOffline value)  offline,required TResult Function( AudioWaitingForWifi value)  waitingForWifi,}){
final _that = this;
switch (_that) {
case AudioReady():
return ready(_that);case AudioPreparing():
return preparing(_that);case AudioOffline():
return offline(_that);case AudioWaitingForWifi():
return waitingForWifi(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AudioReady value)?  ready,TResult? Function( AudioPreparing value)?  preparing,TResult? Function( AudioOffline value)?  offline,TResult? Function( AudioWaitingForWifi value)?  waitingForWifi,}){
final _that = this;
switch (_that) {
case AudioReady() when ready != null:
return ready(_that);case AudioPreparing() when preparing != null:
return preparing(_that);case AudioOffline() when offline != null:
return offline(_that);case AudioWaitingForWifi() when waitingForWifi != null:
return waitingForWifi(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  ready,TResult Function( double progress)?  preparing,TResult Function()?  offline,TResult Function( int bytes)?  waitingForWifi,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AudioReady() when ready != null:
return ready();case AudioPreparing() when preparing != null:
return preparing(_that.progress);case AudioOffline() when offline != null:
return offline();case AudioWaitingForWifi() when waitingForWifi != null:
return waitingForWifi(_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  ready,required TResult Function( double progress)  preparing,required TResult Function()  offline,required TResult Function( int bytes)  waitingForWifi,}) {final _that = this;
switch (_that) {
case AudioReady():
return ready();case AudioPreparing():
return preparing(_that.progress);case AudioOffline():
return offline();case AudioWaitingForWifi():
return waitingForWifi(_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  ready,TResult? Function( double progress)?  preparing,TResult? Function()?  offline,TResult? Function( int bytes)?  waitingForWifi,}) {final _that = this;
switch (_that) {
case AudioReady() when ready != null:
return ready();case AudioPreparing() when preparing != null:
return preparing(_that.progress);case AudioOffline() when offline != null:
return offline();case AudioWaitingForWifi() when waitingForWifi != null:
return waitingForWifi(_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class AudioReady implements UnitAudio {
  const AudioReady();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UnitAudio.ready()';
}


}




/// @nodoc


class AudioPreparing implements UnitAudio {
  const AudioPreparing(this.progress);
  

 final  double progress;

/// Create a copy of UnitAudio
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioPreparingCopyWith<AudioPreparing> get copyWith => _$AudioPreparingCopyWithImpl<AudioPreparing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioPreparing&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode {
    return Object.hash(runtimeType,progress);
}

@override
String toString() {
    return 'UnitAudio.preparing(progress: $progress)';
}


}

/// @nodoc
abstract mixin class $AudioPreparingCopyWith<$Res> implements $UnitAudioCopyWith<$Res> {
  factory $AudioPreparingCopyWith(AudioPreparing value, $Res Function(AudioPreparing) _then) = _$AudioPreparingCopyWithImpl;
@useResult
$Res call({
 double progress
});




}
/// @nodoc
class _$AudioPreparingCopyWithImpl<$Res>
    implements $AudioPreparingCopyWith<$Res> {
  _$AudioPreparingCopyWithImpl(this._self, this._then);

  final AudioPreparing _self;
  final $Res Function(AudioPreparing) _then;

/// Create a copy of UnitAudio
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? progress = null,}) {
  return _then(AudioPreparing(
null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class AudioOffline implements UnitAudio {
  const AudioOffline();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioOffline);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UnitAudio.offline()';
}


}




/// @nodoc


class AudioWaitingForWifi implements UnitAudio {
  const AudioWaitingForWifi(this.bytes);
  

 final  int bytes;

/// Create a copy of UnitAudio
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioWaitingForWifiCopyWith<AudioWaitingForWifi> get copyWith => _$AudioWaitingForWifiCopyWithImpl<AudioWaitingForWifi>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioWaitingForWifi&&(identical(other.bytes, bytes) || other.bytes == bytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bytes);
}

@override
String toString() {
    return 'UnitAudio.waitingForWifi(bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $AudioWaitingForWifiCopyWith<$Res> implements $UnitAudioCopyWith<$Res> {
  factory $AudioWaitingForWifiCopyWith(AudioWaitingForWifi value, $Res Function(AudioWaitingForWifi) _then) = _$AudioWaitingForWifiCopyWithImpl;
@useResult
$Res call({
 int bytes
});




}
/// @nodoc
class _$AudioWaitingForWifiCopyWithImpl<$Res>
    implements $AudioWaitingForWifiCopyWith<$Res> {
  _$AudioWaitingForWifiCopyWithImpl(this._self, this._then);

  final AudioWaitingForWifi _self;
  final $Res Function(AudioWaitingForWifi) _then;

/// Create a copy of UnitAudio
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bytes = null,}) {
  return _then(AudioWaitingForWifi(
null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
