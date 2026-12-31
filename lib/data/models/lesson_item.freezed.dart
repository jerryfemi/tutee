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
 String? get pronunciation;/// Its parts, to hear one at a time. Empty when it has only one, or too
/// many to show.
 List<Syllable> get syllables;/// Asset path of the pre-generated MP3, e.g. "assets/audio/a1/u01/bonjour.mp3".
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.english, _this.english) || other.english == _this.english)&&(identical(other.pronunciation, _this.pronunciation) || other.pronunciation == _this.pronunciation)&&const DeepCollectionEquality().equals(other.syllables, _this.syllables)&&(identical(other.audio, _this.audio) || other.audio == _this.audio)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.exampleFrench, _this.exampleFrench) || other.exampleFrench == _this.exampleFrench)&&(identical(other.exampleAudio, _this.exampleAudio) || other.exampleAudio == _this.exampleAudio)&&(identical(other.exampleEnglish, _this.exampleEnglish) || other.exampleEnglish == _this.exampleEnglish)&&(identical(other.verb, _this.verb) || other.verb == _this.verb)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LessonItem;
  return Object.hash(runtimeType,_this.id,_this.type,_this.french,_this.english,_this.pronunciation,const DeepCollectionEquality().hash(_this.syllables),_this.audio,_this.note,_this.exampleFrench,_this.exampleAudio,_this.exampleEnglish,_this.verb,_this.speaker);
}

@override
String toString() {
  final _this = this as LessonItem;
  return 'LessonItem(id: ${_this.id}, type: ${_this.type}, french: ${_this.french}, english: ${_this.english}, pronunciation: ${_this.pronunciation}, syllables: ${_this.syllables}, audio: ${_this.audio}, note: ${_this.note}, exampleFrench: ${_this.exampleFrench}, exampleAudio: ${_this.exampleAudio}, exampleEnglish: ${_this.exampleEnglish}, verb: ${_this.verb}, speaker: ${_this.speaker})';
}


}

/// @nodoc
abstract mixin class $LessonItemCopyWith<$Res>  {
  factory $LessonItemCopyWith(LessonItem value, $Res Function(LessonItem) _then) = _$LessonItemCopyWithImpl;
@useResult
$Res call({
 String id, LessonItemType type, String french, String english, String? pronunciation, List<Syllable> syllables, String? audio, String? note, String? exampleFrench, String? exampleAudio, String? exampleEnglish, String? verb, String? speaker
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? french = null,Object? english = null,Object? pronunciation = freezed,Object? syllables = null,Object? audio = freezed,Object? note = freezed,Object? exampleFrench = freezed,Object? exampleAudio = freezed,Object? exampleEnglish = freezed,Object? verb = freezed,Object? speaker = freezed,}) {
  return _then(LessonItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LessonItemType,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,pronunciation: freezed == pronunciation ? _self.pronunciation : pronunciation // ignore: cast_nullable_to_non_nullable
as String?,syllables: null == syllables ? _self.syllables : syllables // ignore: cast_nullable_to_non_nullable
as List<Syllable>,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  LessonItemType type,  String french,  String english,  String? pronunciation,  List<Syllable> syllables,  String? audio,  String? note,  String? exampleFrench,  String? exampleAudio,  String? exampleEnglish,  String? verb,  String? speaker)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonItem() when $default != null:
return $default(_that.id,_that.type,_that.french,_that.english,_that.pronunciation,_that.syllables,_that.audio,_that.note,_that.exampleFrench,_that.exampleAudio,_that.exampleEnglish,_that.verb,_that.speaker);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  LessonItemType type,  String french,  String english,  String? pronunciation,  List<Syllable> syllables,  String? audio,  String? note,  String? exampleFrench,  String? exampleAudio,  String? exampleEnglish,  String? verb,  String? speaker)  $default,) {final _that = this;
switch (_that) {
case _LessonItem():
return $default(_that.id,_that.type,_that.french,_that.english,_that.pronunciation,_that.syllables,_that.audio,_that.note,_that.exampleFrench,_that.exampleAudio,_that.exampleEnglish,_that.verb,_that.speaker);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  LessonItemType type,  String french,  String english,  String? pronunciation,  List<Syllable> syllables,  String? audio,  String? note,  String? exampleFrench,  String? exampleAudio,  String? exampleEnglish,  String? verb,  String? speaker)?  $default,) {final _that = this;
switch (_that) {
case _LessonItem() when $default != null:
return $default(_that.id,_that.type,_that.french,_that.english,_that.pronunciation,_that.syllables,_that.audio,_that.note,_that.exampleFrench,_that.exampleAudio,_that.exampleEnglish,_that.verb,_that.speaker);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonItem implements LessonItem {
  const _LessonItem({required this.id, required this.type, required this.french, required this.english, this.pronunciation,  List<Syllable> syllables = const <Syllable>[], this.audio, this.note, this.exampleFrench, this.exampleAudio, this.exampleEnglish, this.verb, this.speaker}): _syllables = syllables;
  factory _LessonItem.fromJson(Map<String, dynamic> json) => _$LessonItemFromJson(json);

@override final  String id;
@override final  LessonItemType type;
@override final  String french;
@override final  String english;
/// How it sounds to an English reader, with the stressed part in capitals,
/// e.g. "bon-ZHOOR". A rough guide: the audio is the real model.
@override final  String? pronunciation;
/// Its parts, to hear one at a time. Empty when it has only one, or too
/// many to show.
 final  List<Syllable> _syllables;
/// Its parts, to hear one at a time. Empty when it has only one, or too
/// many to show.
@override@JsonKey() List<Syllable> get syllables {
  if (_syllables is EqualUnmodifiableListView) return _syllables;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syllables);
}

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonItem&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.french, french) || other.french == french)&&(identical(other.english, english) || other.english == english)&&(identical(other.pronunciation, pronunciation) || other.pronunciation == pronunciation)&&const DeepCollectionEquality().equals(other.syllables, _syllables)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.note, note) || other.note == note)&&(identical(other.exampleFrench, exampleFrench) || other.exampleFrench == exampleFrench)&&(identical(other.exampleAudio, exampleAudio) || other.exampleAudio == exampleAudio)&&(identical(other.exampleEnglish, exampleEnglish) || other.exampleEnglish == exampleEnglish)&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.speaker, speaker) || other.speaker == speaker));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,french,english,pronunciation,const DeepCollectionEquality().hash(_syllables),audio,note,exampleFrench,exampleAudio,exampleEnglish,verb,speaker);
}

@override
String toString() {
    return 'LessonItem(id: $id, type: $type, french: $french, english: $english, pronunciation: $pronunciation, syllables: $syllables, audio: $audio, note: $note, exampleFrench: $exampleFrench, exampleAudio: $exampleAudio, exampleEnglish: $exampleEnglish, verb: $verb, speaker: $speaker)';
}


}

/// @nodoc
abstract mixin class _$LessonItemCopyWith<$Res> implements $LessonItemCopyWith<$Res> {
  factory _$LessonItemCopyWith(_LessonItem value, $Res Function(_LessonItem) _then) = __$LessonItemCopyWithImpl;
@override @useResult
$Res call({
 String id, LessonItemType type, String french, String english, String? pronunciation, List<Syllable> syllables, String? audio, String? note, String? exampleFrench, String? exampleAudio, String? exampleEnglish, String? verb, String? speaker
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? french = null,Object? english = null,Object? pronunciation = freezed,Object? syllables = null,Object? audio = freezed,Object? note = freezed,Object? exampleFrench = freezed,Object? exampleAudio = freezed,Object? exampleEnglish = freezed,Object? verb = freezed,Object? speaker = freezed,}) {
  return _then(_LessonItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as LessonItemType,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,pronunciation: freezed == pronunciation ? _self.pronunciation : pronunciation // ignore: cast_nullable_to_non_nullable
as String?,syllables: null == syllables ? _self._syllables : syllables // ignore: cast_nullable_to_non_nullable
as List<Syllable>,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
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


/// @nodoc
mixin _$Syllable {

/// As in the word, with the letters nobody says in brackets: "vou(s)".
 String get letters;/// Its piece of [LessonItem.pronunciation].
 String get guide;/// Spelled so that a French voice says it right by itself: "si" for the
/// "ci" of "merci". What is recorded in [audio].
 String get french; String? get audio;
/// Create a copy of Syllable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyllableCopyWith<Syllable> get copyWith => _$SyllableCopyWithImpl<Syllable>(this as Syllable, _$identity);

  /// Serializes this Syllable to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Syllable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Syllable&&(identical(other.letters, _this.letters) || other.letters == _this.letters)&&(identical(other.guide, _this.guide) || other.guide == _this.guide)&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.audio, _this.audio) || other.audio == _this.audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Syllable;
  return Object.hash(runtimeType,_this.letters,_this.guide,_this.french,_this.audio);
}

@override
String toString() {
  final _this = this as Syllable;
  return 'Syllable(letters: ${_this.letters}, guide: ${_this.guide}, french: ${_this.french}, audio: ${_this.audio})';
}


}

/// @nodoc
abstract mixin class $SyllableCopyWith<$Res>  {
  factory $SyllableCopyWith(Syllable value, $Res Function(Syllable) _then) = _$SyllableCopyWithImpl;
@useResult
$Res call({
 String letters, String guide, String french, String? audio
});




}
/// @nodoc
class _$SyllableCopyWithImpl<$Res>
    implements $SyllableCopyWith<$Res> {
  _$SyllableCopyWithImpl(this._self, this._then);

  final Syllable _self;
  final $Res Function(Syllable) _then;

/// Create a copy of Syllable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? letters = null,Object? guide = null,Object? french = null,Object? audio = freezed,}) {
  return _then(Syllable(
letters: null == letters ? _self.letters : letters // ignore: cast_nullable_to_non_nullable
as String,guide: null == guide ? _self.guide : guide // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Syllable].
extension SyllablePatterns on Syllable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Syllable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Syllable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Syllable value)  $default,){
final _that = this;
switch (_that) {
case _Syllable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Syllable value)?  $default,){
final _that = this;
switch (_that) {
case _Syllable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String letters,  String guide,  String french,  String? audio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Syllable() when $default != null:
return $default(_that.letters,_that.guide,_that.french,_that.audio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String letters,  String guide,  String french,  String? audio)  $default,) {final _that = this;
switch (_that) {
case _Syllable():
return $default(_that.letters,_that.guide,_that.french,_that.audio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String letters,  String guide,  String french,  String? audio)?  $default,) {final _that = this;
switch (_that) {
case _Syllable() when $default != null:
return $default(_that.letters,_that.guide,_that.french,_that.audio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Syllable extends Syllable {
  const _Syllable({required this.letters, required this.guide, required this.french, this.audio}): super._();
  factory _Syllable.fromJson(Map<String, dynamic> json) => _$SyllableFromJson(json);

/// As in the word, with the letters nobody says in brackets: "vou(s)".
@override final  String letters;
/// Its piece of [LessonItem.pronunciation].
@override final  String guide;
/// Spelled so that a French voice says it right by itself: "si" for the
/// "ci" of "merci". What is recorded in [audio].
@override final  String french;
@override final  String? audio;

/// Create a copy of Syllable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyllableCopyWith<_Syllable> get copyWith => __$SyllableCopyWithImpl<_Syllable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyllableToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Syllable&&(identical(other.letters, letters) || other.letters == letters)&&(identical(other.guide, guide) || other.guide == guide)&&(identical(other.french, french) || other.french == french)&&(identical(other.audio, audio) || other.audio == audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,letters,guide,french,audio);
}

@override
String toString() {
    return 'Syllable(letters: $letters, guide: $guide, french: $french, audio: $audio)';
}


}

/// @nodoc
abstract mixin class _$SyllableCopyWith<$Res> implements $SyllableCopyWith<$Res> {
  factory _$SyllableCopyWith(_Syllable value, $Res Function(_Syllable) _then) = __$SyllableCopyWithImpl;
@override @useResult
$Res call({
 String letters, String guide, String french, String? audio
});




}
/// @nodoc
class __$SyllableCopyWithImpl<$Res>
    implements _$SyllableCopyWith<$Res> {
  __$SyllableCopyWithImpl(this._self, this._then);

  final _Syllable _self;
  final $Res Function(_Syllable) _then;

/// Create a copy of Syllable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? letters = null,Object? guide = null,Object? french = null,Object? audio = freezed,}) {
  return _then(_Syllable(
letters: null == letters ? _self.letters : letters // ignore: cast_nullable_to_non_nullable
as String,guide: null == guide ? _self.guide : guide // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
