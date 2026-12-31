// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonItem {

 String get id; LessonItemType get type; String get french; String get english;/// How it sounds to an English reader, with the stressed part in capitals,
/// e.g. "bon-ZHOOR". A rough guide: the audio is the real model.
 String? get pronunciation;/// Asset path of the pre-generated MP3, e.g. "assets/audio/a1/u01/bonjour.mp3".
/// When null (or the file is missing) the app falls back to a TTS voice.
 String? get audio;/// Short explanation in English (usage, register, pronunciation tip).
 String? get note; String? get exampleFrench;/// Asset path of Pompon saying [exampleFrench], like [audio].
 String? get exampleAudio; String? get exampleEnglish;/// The verb it is a form of or built around, as in the dictionary, e.g.
/// "être" for "Je suis". Its drills are then part of practising verbs.
 String? get verb;/// For dialogue lines: who says it, e.g. "Serveur".
 String? get speaker;
/// Create a copy of LessonItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonItemCopyWith<LessonItem> get copyWith => _$LessonItemCopyWithImpl<LessonItem>(this as LessonItem, _$identity);

  /// Serializes this LessonItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LessonItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.english, _this.english) || other.english == _this.english)&&(identical(other.pronunciation, _this.pronunciation) || other.pronunciation == _this.pronunciation)&&(identical(other.audio, _this.audio) || other.audio == _this.audio)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.exampleFrench, _this.exampleFrench) || other.exampleFrench == _this.exampleFrench)&&(identical(other.exampleAudio, _this.exampleAudio) || other.exampleAudio == _this.exampleAudio)&&(identical(other.exampleEnglish, _this.exampleEnglish) || other.exampleEnglish == _this.exampleEnglish)&&(identical(other.verb, _this.verb) || other.verb == _this.verb)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LessonItem;
  return Object.hash(runtimeType,_this.id,_this.type,_this.french,_this.english,_this.pronunciation,_this.audio,_this.note,_this.exampleFrench,_this.exampleAudio,_this.exampleEnglish,_this.verb,_this.speaker);
}

@override
String toString() {
  final _this = this as LessonItem;
  return 'LessonItem(id: ${_this.id}, type: ${_this.type}, french: ${_this.french}, english: ${_this.english}, pronunciation: ${_this.pronunciation}, audio: ${_this.audio}, note: ${_this.note}, exampleFrench: ${_this.exampleFrench}, exampleAudio: ${_this.exampleAudio}, exampleEnglish: ${_this.exampleEnglish}, verb: ${_this.verb}, speaker: ${_this.speaker})';
}


}

/// @nodoc
abstract mixin class $LessonItemCopyWith<$Res>  {
  factory $LessonItemCopyWith(LessonItem value, $Res Function(LessonItem) _then) = _$LessonItemCopyWithImpl;
@useResult
$Res call({
 String id, LessonItemType type, String french, String english, String? pronunciation, String? audio, String? note, String? exampleFrench, String? exampleAudio, String? exampleEnglish, String? verb, String? speaker
});




}
/// @nodoc
class _$LessonItemCopyWithImpl<$Res>
    implements $LessonItemCopyWith<$Res> {
  _$LessonItemCopyWithImpl(this._self, this._then);

  final LessonItem _self;
  final $Res Function(LessonItem) _then;

/// Create a copy of LessonItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? french = null,Object? english = null,Object? pronunciation = freezed,Object? audio = freezed,Object? note = freezed,Object? exampleFrench = freezed,Object? exampleAudio = freezed,Object? exampleEnglish = freezed,Object? verb = freezed,Object? speaker = freezed,}) {
  return _then(LessonItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LessonItemType,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,pronunciation: freezed == pronunciation ? _self.pronunciation : pronunciation // ignore: cast_nullable_to_non_nullable
as String?,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,exampleFrench: freezed == exampleFrench ? _self.exampleFrench : exampleFrench // ignore: cast_nullable_to_non_nullable
as String?,exampleAudio: freezed == exampleAudio ? _self.exampleAudio : exampleAudio // ignore: cast_nullable_to_non_nullable
as String?,exampleEnglish: freezed == exampleEnglish ? _self.exampleEnglish : exampleEnglish // ignore: cast_nullable_to_non_nullable
as String?,verb: freezed == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String?,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonItem].
extension LessonItemPatterns on LessonItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonItem value)  $default,){
final _that = this;
switch (_that) {
case _LessonItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonItem value)?  $default,){
final _that = this;
switch (_that) {
case _LessonItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LessonItemType type,  String french,  String english,  String? pronunciation,  String? audio,  String? note,  String? exampleFrench,  String? exampleAudio,  String? exampleEnglish,  String? verb,  String? speaker)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonItem() when $default != null:
return $default(_that.id,_that.type,_that.french,_that.english,_that.pronunciation,_that.audio,_that.note,_that.exampleFrench,_that.exampleAudio,_that.exampleEnglish,_that.verb,_that.speaker);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LessonItemType type,  String french,  String english,  String? pronunciation,  String? audio,  String? note,  String? exampleFrench,  String? exampleAudio,  String? exampleEnglish,  String? verb,  String? speaker)  $default,) {final _that = this;
switch (_that) {
case _LessonItem():
return $default(_that.id,_that.type,_that.french,_that.english,_that.pronunciation,_that.audio,_that.note,_that.exampleFrench,_that.exampleAudio,_that.exampleEnglish,_that.verb,_that.speaker);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LessonItemType type,  String french,  String english,  String? pronunciation,  String? audio,  String? note,  String? exampleFrench,  String? exampleAudio,  String? exampleEnglish,  String? verb,  String? speaker)?  $default,) {final _that = this;
switch (_that) {
case _LessonItem() when $default != null:
return $default(_that.id,_that.type,_that.french,_that.english,_that.pronunciation,_that.audio,_that.note,_that.exampleFrench,_that.exampleAudio,_that.exampleEnglish,_that.verb,_that.speaker);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonItem implements LessonItem {
  const _LessonItem({required this.id, required this.type, required this.french, required this.english, this.pronunciation, this.audio, this.note, this.exampleFrench, this.exampleAudio, this.exampleEnglish, this.verb, this.speaker});
  factory _LessonItem.fromJson(Map<String, dynamic> json) => _$LessonItemFromJson(json);

@override final  String id;
@override final  LessonItemType type;
@override final  String french;
@override final  String english;
/// How it sounds to an English reader, with the stressed part in capitals,
/// e.g. "bon-ZHOOR". A rough guide: the audio is the real model.
@override final  String? pronunciation;
/// Asset path of the pre-generated MP3, e.g. "assets/audio/a1/u01/bonjour.mp3".
/// When null (or the file is missing) the app falls back to a TTS voice.
@override final  String? audio;
/// Short explanation in English (usage, register, pronunciation tip).
@override final  String? note;
@override final  String? exampleFrench;
/// Asset path of Pompon saying [exampleFrench], like [audio].
@override final  String? exampleAudio;
@override final  String? exampleEnglish;
/// The verb it is a form of or built around, as in the dictionary, e.g.
/// "être" for "Je suis". Its drills are then part of practising verbs.
@override final  String? verb;
/// For dialogue lines: who says it, e.g. "Serveur".
@override final  String? speaker;

/// Create a copy of LessonItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonItemCopyWith<_LessonItem> get copyWith => __$LessonItemCopyWithImpl<_LessonItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonItem&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.french, french) || other.french == french)&&(identical(other.english, english) || other.english == english)&&(identical(other.pronunciation, pronunciation) || other.pronunciation == pronunciation)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.note, note) || other.note == note)&&(identical(other.exampleFrench, exampleFrench) || other.exampleFrench == exampleFrench)&&(identical(other.exampleAudio, exampleAudio) || other.exampleAudio == exampleAudio)&&(identical(other.exampleEnglish, exampleEnglish) || other.exampleEnglish == exampleEnglish)&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.speaker, speaker) || other.speaker == speaker));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,french,english,pronunciation,audio,note,exampleFrench,exampleAudio,exampleEnglish,verb,speaker);
}

@override
String toString() {
    return 'LessonItem(id: $id, type: $type, french: $french, english: $english, pronunciation: $pronunciation, audio: $audio, note: $note, exampleFrench: $exampleFrench, exampleAudio: $exampleAudio, exampleEnglish: $exampleEnglish, verb: $verb, speaker: $speaker)';
}


}

/// @nodoc
abstract mixin class _$LessonItemCopyWith<$Res> implements $LessonItemCopyWith<$Res> {
  factory _$LessonItemCopyWith(_LessonItem value, $Res Function(_LessonItem) _then) = __$LessonItemCopyWithImpl;
@override @useResult
$Res call({
 String id, LessonItemType type, String french, String english, String? pronunciation, String? audio, String? note, String? exampleFrench, String? exampleAudio, String? exampleEnglish, String? verb, String? speaker
});




}
/// @nodoc
class __$LessonItemCopyWithImpl<$Res>
    implements _$LessonItemCopyWith<$Res> {
  __$LessonItemCopyWithImpl(this._self, this._then);

  final _LessonItem _self;
  final $Res Function(_LessonItem) _then;

/// Create a copy of LessonItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? french = null,Object? english = null,Object? pronunciation = freezed,Object? audio = freezed,Object? note = freezed,Object? exampleFrench = freezed,Object? exampleAudio = freezed,Object? exampleEnglish = freezed,Object? verb = freezed,Object? speaker = freezed,}) {
  return _then(_LessonItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LessonItemType,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,pronunciation: freezed == pronunciation ? _self.pronunciation : pronunciation // ignore: cast_nullable_to_non_nullable
as String?,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,exampleFrench: freezed == exampleFrench ? _self.exampleFrench : exampleFrench // ignore: cast_nullable_to_non_nullable
as String?,exampleAudio: freezed == exampleAudio ? _self.exampleAudio : exampleAudio // ignore: cast_nullable_to_non_nullable
as String?,exampleEnglish: freezed == exampleEnglish ? _self.exampleEnglish : exampleEnglish // ignore: cast_nullable_to_non_nullable
as String?,verb: freezed == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String?,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
