// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocab_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VocabCard {

 String get id; Deck get deck; String get french; String get english; String? get audio;/// For slang: the formal equivalent and when it's OK to use.
 String? get note; SrsState get srs;
/// Create a copy of VocabCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabCardCopyWith<VocabCard> get copyWith => _$VocabCardCopyWithImpl<VocabCard>(this as VocabCard, _$identity);

  /// Serializes this VocabCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VocabCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabCard&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.deck, _this.deck) || other.deck == _this.deck)&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.english, _this.english) || other.english == _this.english)&&(identical(other.audio, _this.audio) || other.audio == _this.audio)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.srs, _this.srs) || other.srs == _this.srs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VocabCard;
  return Object.hash(runtimeType,_this.id,_this.deck,_this.french,_this.english,_this.audio,_this.note,_this.srs);
}

@override
String toString() {
  final _this = this as VocabCard;
  return 'VocabCard(id: ${_this.id}, deck: ${_this.deck}, french: ${_this.french}, english: ${_this.english}, audio: ${_this.audio}, note: ${_this.note}, srs: ${_this.srs})';
}


}

/// @nodoc
abstract mixin class $VocabCardCopyWith<$Res>  {
  factory $VocabCardCopyWith(VocabCard value, $Res Function(VocabCard) _then) = _$VocabCardCopyWithImpl;
@useResult
$Res call({
 String id, Deck deck, String french, String english, String? audio, String? note, SrsState srs
});


$SrsStateCopyWith<$Res> get srs;

}
/// @nodoc
class _$VocabCardCopyWithImpl<$Res>
    implements $VocabCardCopyWith<$Res> {
  _$VocabCardCopyWithImpl(this._self, this._then);

  final VocabCard _self;
  final $Res Function(VocabCard) _then;

/// Create a copy of VocabCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? deck = null,Object? french = null,Object? english = null,Object? audio = freezed,Object? note = freezed,Object? srs = null,}) {
  return _then(VocabCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,deck: null == deck ? _self.deck : deck // ignore: cast_nullable_to_non_nullable
as Deck,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,srs: null == srs ? _self.srs : srs // ignore: cast_nullable_to_non_nullable
as SrsState,
  ));
}
/// Create a copy of VocabCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrsStateCopyWith<$Res> get srs {
  
  return $SrsStateCopyWith<$Res>(_self.srs, (value) {
    return _then(_self.copyWith(srs: value));
  });
}
}


/// Adds pattern-matching-related methods to [VocabCard].
extension VocabCardPatterns on VocabCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VocabCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VocabCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VocabCard value)  $default,){
final _that = this;
switch (_that) {
case _VocabCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VocabCard value)?  $default,){
final _that = this;
switch (_that) {
case _VocabCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Deck deck,  String french,  String english,  String? audio,  String? note,  SrsState srs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VocabCard() when $default != null:
return $default(_that.id,_that.deck,_that.french,_that.english,_that.audio,_that.note,_that.srs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Deck deck,  String french,  String english,  String? audio,  String? note,  SrsState srs)  $default,) {final _that = this;
switch (_that) {
case _VocabCard():
return $default(_that.id,_that.deck,_that.french,_that.english,_that.audio,_that.note,_that.srs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Deck deck,  String french,  String english,  String? audio,  String? note,  SrsState srs)?  $default,) {final _that = this;
switch (_that) {
case _VocabCard() when $default != null:
return $default(_that.id,_that.deck,_that.french,_that.english,_that.audio,_that.note,_that.srs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VocabCard extends VocabCard {
  const _VocabCard({required this.id, required this.deck, required this.french, required this.english, this.audio, this.note, this.srs = const SrsState()}): super._();
  factory _VocabCard.fromJson(Map<String, dynamic> json) => _$VocabCardFromJson(json);

@override final  String id;
@override final  Deck deck;
@override final  String french;
@override final  String english;
@override final  String? audio;
/// For slang: the formal equivalent and when it's OK to use.
@override final  String? note;
@override@JsonKey() final  SrsState srs;

/// Create a copy of VocabCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VocabCardCopyWith<_VocabCard> get copyWith => __$VocabCardCopyWithImpl<_VocabCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VocabCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VocabCard&&(identical(other.id, id) || other.id == id)&&(identical(other.deck, deck) || other.deck == deck)&&(identical(other.french, french) || other.french == french)&&(identical(other.english, english) || other.english == english)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.note, note) || other.note == note)&&(identical(other.srs, srs) || other.srs == srs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,deck,french,english,audio,note,srs);
}

@override
String toString() {
    return 'VocabCard(id: $id, deck: $deck, french: $french, english: $english, audio: $audio, note: $note, srs: $srs)';
}


}

/// @nodoc
abstract mixin class _$VocabCardCopyWith<$Res> implements $VocabCardCopyWith<$Res> {
  factory _$VocabCardCopyWith(_VocabCard value, $Res Function(_VocabCard) _then) = __$VocabCardCopyWithImpl;
@override @useResult
$Res call({
 String id, Deck deck, String french, String english, String? audio, String? note, SrsState srs
});


@override $SrsStateCopyWith<$Res> get srs;

}
/// @nodoc
class __$VocabCardCopyWithImpl<$Res>
    implements _$VocabCardCopyWith<$Res> {
  __$VocabCardCopyWithImpl(this._self, this._then);

  final _VocabCard _self;
  final $Res Function(_VocabCard) _then;

/// Create a copy of VocabCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? deck = null,Object? french = null,Object? english = null,Object? audio = freezed,Object? note = freezed,Object? srs = null,}) {
  return _then(_VocabCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,deck: null == deck ? _self.deck : deck // ignore: cast_nullable_to_non_nullable
as Deck,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,srs: null == srs ? _self.srs : srs // ignore: cast_nullable_to_non_nullable
as SrsState,
  ));
}

/// Create a copy of VocabCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrsStateCopyWith<$Res> get srs {
  
  return $SrsStateCopyWith<$Res>(_self.srs, (value) {
    return _then(_self.copyWith(srs: value));
  });
}
}


/// @nodoc
mixin _$SrsState {

/// How easy the card is; starts at 2.5, never below 1.3.
 double get ease;/// Days until the next review.
 int get intervalDays;/// Correct reviews in a row.
 int get repetitions;/// When the card is next due. Null means new (due now).
 DateTime? get due;
/// Create a copy of SrsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SrsStateCopyWith<SrsState> get copyWith => _$SrsStateCopyWithImpl<SrsState>(this as SrsState, _$identity);

  /// Serializes this SrsState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SrsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SrsState&&(identical(other.ease, _this.ease) || other.ease == _this.ease)&&(identical(other.intervalDays, _this.intervalDays) || other.intervalDays == _this.intervalDays)&&(identical(other.repetitions, _this.repetitions) || other.repetitions == _this.repetitions)&&(identical(other.due, _this.due) || other.due == _this.due));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SrsState;
  return Object.hash(runtimeType,_this.ease,_this.intervalDays,_this.repetitions,_this.due);
}

@override
String toString() {
  final _this = this as SrsState;
  return 'SrsState(ease: ${_this.ease}, intervalDays: ${_this.intervalDays}, repetitions: ${_this.repetitions}, due: ${_this.due})';
}


}

/// @nodoc
abstract mixin class $SrsStateCopyWith<$Res>  {
  factory $SrsStateCopyWith(SrsState value, $Res Function(SrsState) _then) = _$SrsStateCopyWithImpl;
@useResult
$Res call({
 double ease, int intervalDays, int repetitions, DateTime? due
});




}
/// @nodoc
class _$SrsStateCopyWithImpl<$Res>
    implements $SrsStateCopyWith<$Res> {
  _$SrsStateCopyWithImpl(this._self, this._then);

  final SrsState _self;
  final $Res Function(SrsState) _then;

/// Create a copy of SrsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ease = null,Object? intervalDays = null,Object? repetitions = null,Object? due = freezed,}) {
  return _then(SrsState(
ease: null == ease ? _self.ease : ease // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SrsState].
extension SrsStatePatterns on SrsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SrsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SrsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SrsState value)  $default,){
final _that = this;
switch (_that) {
case _SrsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SrsState value)?  $default,){
final _that = this;
switch (_that) {
case _SrsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double ease,  int intervalDays,  int repetitions,  DateTime? due)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SrsState() when $default != null:
return $default(_that.ease,_that.intervalDays,_that.repetitions,_that.due);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double ease,  int intervalDays,  int repetitions,  DateTime? due)  $default,) {final _that = this;
switch (_that) {
case _SrsState():
return $default(_that.ease,_that.intervalDays,_that.repetitions,_that.due);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double ease,  int intervalDays,  int repetitions,  DateTime? due)?  $default,) {final _that = this;
switch (_that) {
case _SrsState() when $default != null:
return $default(_that.ease,_that.intervalDays,_that.repetitions,_that.due);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SrsState implements SrsState {
  const _SrsState({this.ease = 2.5, this.intervalDays = 0, this.repetitions = 0, this.due});
  factory _SrsState.fromJson(Map<String, dynamic> json) => _$SrsStateFromJson(json);

/// How easy the card is; starts at 2.5, never below 1.3.
@override@JsonKey() final  double ease;
/// Days until the next review.
@override@JsonKey() final  int intervalDays;
/// Correct reviews in a row.
@override@JsonKey() final  int repetitions;
/// When the card is next due. Null means new (due now).
@override final  DateTime? due;

/// Create a copy of SrsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SrsStateCopyWith<_SrsState> get copyWith => __$SrsStateCopyWithImpl<_SrsState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SrsStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SrsState&&(identical(other.ease, ease) || other.ease == ease)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.due, due) || other.due == due));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ease,intervalDays,repetitions,due);
}

@override
String toString() {
    return 'SrsState(ease: $ease, intervalDays: $intervalDays, repetitions: $repetitions, due: $due)';
}


}

/// @nodoc
abstract mixin class _$SrsStateCopyWith<$Res> implements $SrsStateCopyWith<$Res> {
  factory _$SrsStateCopyWith(_SrsState value, $Res Function(_SrsState) _then) = __$SrsStateCopyWithImpl;
@override @useResult
$Res call({
 double ease, int intervalDays, int repetitions, DateTime? due
});




}
/// @nodoc
class __$SrsStateCopyWithImpl<$Res>
    implements _$SrsStateCopyWith<$Res> {
  __$SrsStateCopyWithImpl(this._self, this._then);

  final _SrsState _self;
  final $Res Function(_SrsState) _then;

/// Create a copy of SrsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ease = null,Object? intervalDays = null,Object? repetitions = null,Object? due = freezed,}) {
  return _then(_SrsState(
ease: null == ease ? _self.ease : ease // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
