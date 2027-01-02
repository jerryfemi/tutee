// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
Exercise _$ExerciseFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'wordCard':
          return WordCardExercise.fromJson(
            json
          );
                case 'shadowing':
          return ShadowingExercise.fromJson(
            json
          );
                case 'soundCard':
          return SoundCardExercise.fromJson(
            json
          );
                case 'listenAndChoose':
          return ListenAndChooseExercise.fromJson(
            json
          );
                case 'speedRound':
          return SpeedRoundExercise.fromJson(
            json
          );
                case 'soundAlike':
          return SoundAlikeExercise.fromJson(
            json
          );
                case 'dictation':
          return DictationExercise.fromJson(
            json
          );
                case 'oddOneOut':
          return OddOneOutExercise.fromJson(
            json
          );
                case 'multipleChoice':
          return MultipleChoiceExercise.fromJson(
            json
          );
                case 'match':
          return MatchExercise.fromJson(
            json
          );
                case 'questionForAnswer':
          return QuestionForAnswerExercise.fromJson(
            json
          );
                case 'fillGap':
          return FillGapExercise.fromJson(
            json
          );
                case 'buildSentence':
          return BuildSentenceExercise.fromJson(
            json
          );
                case 'registerSort':
          return RegisterSortExercise.fromJson(
            json
          );
                case 'fixTheMistake':
          return FixTheMistakeExercise.fromJson(
            json
          );
                case 'transform':
          return TransformExercise.fromJson(
            json
          );
                case 'translate':
          return TranslateExercise.fromJson(
            json
          );
                case 'ruleCard':
          return RuleCardExercise.fromJson(
            json
          );
                case 'repeatAfterMe':
          return RepeatAfterMeExercise.fromJson(
            json
          );
                case 'sayIt':
          return SayItExercise.fromJson(
            json
          );
                case 'intonation':
          return IntonationExercise.fromJson(
            json
          );
                case 'answerPompon':
          return AnswerPomponExercise.fromJson(
            json
          );
                case 'interviewPompon':
          return InterviewPomponExercise.fromJson(
            json
          );
                case 'chatFill':
          return ChatFillExercise.fromJson(
            json
          );
                case 'guessGame':
          return GuessGameExercise.fromJson(
            json
          );
                case 'detective':
          return DetectiveExercise.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'Exercise',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$Exercise {

 String get id; String? get itemId; String? get hint;
/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseCopyWith<Exercise> get copyWith => _$ExerciseCopyWithImpl<Exercise>(this as Exercise, _$identity);

  /// Serializes this Exercise to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Exercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Exercise&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.hint, _this.hint) || other.hint == _this.hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Exercise;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.hint);
}

@override
String toString() {
  final _this = this as Exercise;
  return 'Exercise(id: ${_this.id}, itemId: ${_this.itemId}, hint: ${_this.hint})';
}


}

/// @nodoc
abstract mixin class $ExerciseCopyWith<$Res>  {
  factory $ExerciseCopyWith(Exercise value, $Res Function(Exercise) _then) = _$ExerciseCopyWithImpl;
@useResult
$Res call({
 String id, String? itemId, String? hint
});




}
/// @nodoc
class _$ExerciseCopyWithImpl<$Res>
    implements $ExerciseCopyWith<$Res> {
  _$ExerciseCopyWithImpl(this._self, this._then);

  final Exercise _self;
  final $Res Function(Exercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Exercise].
extension ExercisePatterns on Exercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WordCardExercise value)?  wordCard,TResult Function( ShadowingExercise value)?  shadowing,TResult Function( SoundCardExercise value)?  soundCard,TResult Function( ListenAndChooseExercise value)?  listenAndChoose,TResult Function( SpeedRoundExercise value)?  speedRound,TResult Function( SoundAlikeExercise value)?  soundAlike,TResult Function( DictationExercise value)?  dictation,TResult Function( OddOneOutExercise value)?  oddOneOut,TResult Function( MultipleChoiceExercise value)?  multipleChoice,TResult Function( MatchExercise value)?  match,TResult Function( QuestionForAnswerExercise value)?  questionForAnswer,TResult Function( FillGapExercise value)?  fillGap,TResult Function( BuildSentenceExercise value)?  buildSentence,TResult Function( RegisterSortExercise value)?  registerSort,TResult Function( FixTheMistakeExercise value)?  fixTheMistake,TResult Function( TransformExercise value)?  transform,TResult Function( TranslateExercise value)?  translate,TResult Function( RuleCardExercise value)?  ruleCard,TResult Function( RepeatAfterMeExercise value)?  repeatAfterMe,TResult Function( SayItExercise value)?  sayIt,TResult Function( IntonationExercise value)?  intonation,TResult Function( AnswerPomponExercise value)?  answerPompon,TResult Function( InterviewPomponExercise value)?  interviewPompon,TResult Function( ChatFillExercise value)?  chatFill,TResult Function( GuessGameExercise value)?  guessGame,TResult Function( DetectiveExercise value)?  detective,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WordCardExercise() when wordCard != null:
return wordCard(_that);case ShadowingExercise() when shadowing != null:
return shadowing(_that);case SoundCardExercise() when soundCard != null:
return soundCard(_that);case ListenAndChooseExercise() when listenAndChoose != null:
return listenAndChoose(_that);case SpeedRoundExercise() when speedRound != null:
return speedRound(_that);case SoundAlikeExercise() when soundAlike != null:
return soundAlike(_that);case DictationExercise() when dictation != null:
return dictation(_that);case OddOneOutExercise() when oddOneOut != null:
return oddOneOut(_that);case MultipleChoiceExercise() when multipleChoice != null:
return multipleChoice(_that);case MatchExercise() when match != null:
return match(_that);case QuestionForAnswerExercise() when questionForAnswer != null:
return questionForAnswer(_that);case FillGapExercise() when fillGap != null:
return fillGap(_that);case BuildSentenceExercise() when buildSentence != null:
return buildSentence(_that);case RegisterSortExercise() when registerSort != null:
return registerSort(_that);case FixTheMistakeExercise() when fixTheMistake != null:
return fixTheMistake(_that);case TransformExercise() when transform != null:
return transform(_that);case TranslateExercise() when translate != null:
return translate(_that);case RuleCardExercise() when ruleCard != null:
return ruleCard(_that);case RepeatAfterMeExercise() when repeatAfterMe != null:
return repeatAfterMe(_that);case SayItExercise() when sayIt != null:
return sayIt(_that);case IntonationExercise() when intonation != null:
return intonation(_that);case AnswerPomponExercise() when answerPompon != null:
return answerPompon(_that);case InterviewPomponExercise() when interviewPompon != null:
return interviewPompon(_that);case ChatFillExercise() when chatFill != null:
return chatFill(_that);case GuessGameExercise() when guessGame != null:
return guessGame(_that);case DetectiveExercise() when detective != null:
return detective(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WordCardExercise value)  wordCard,required TResult Function( ShadowingExercise value)  shadowing,required TResult Function( SoundCardExercise value)  soundCard,required TResult Function( ListenAndChooseExercise value)  listenAndChoose,required TResult Function( SpeedRoundExercise value)  speedRound,required TResult Function( SoundAlikeExercise value)  soundAlike,required TResult Function( DictationExercise value)  dictation,required TResult Function( OddOneOutExercise value)  oddOneOut,required TResult Function( MultipleChoiceExercise value)  multipleChoice,required TResult Function( MatchExercise value)  match,required TResult Function( QuestionForAnswerExercise value)  questionForAnswer,required TResult Function( FillGapExercise value)  fillGap,required TResult Function( BuildSentenceExercise value)  buildSentence,required TResult Function( RegisterSortExercise value)  registerSort,required TResult Function( FixTheMistakeExercise value)  fixTheMistake,required TResult Function( TransformExercise value)  transform,required TResult Function( TranslateExercise value)  translate,required TResult Function( RuleCardExercise value)  ruleCard,required TResult Function( RepeatAfterMeExercise value)  repeatAfterMe,required TResult Function( SayItExercise value)  sayIt,required TResult Function( IntonationExercise value)  intonation,required TResult Function( AnswerPomponExercise value)  answerPompon,required TResult Function( InterviewPomponExercise value)  interviewPompon,required TResult Function( ChatFillExercise value)  chatFill,required TResult Function( GuessGameExercise value)  guessGame,required TResult Function( DetectiveExercise value)  detective,}){
final _that = this;
switch (_that) {
case WordCardExercise():
return wordCard(_that);case ShadowingExercise():
return shadowing(_that);case SoundCardExercise():
return soundCard(_that);case ListenAndChooseExercise():
return listenAndChoose(_that);case SpeedRoundExercise():
return speedRound(_that);case SoundAlikeExercise():
return soundAlike(_that);case DictationExercise():
return dictation(_that);case OddOneOutExercise():
return oddOneOut(_that);case MultipleChoiceExercise():
return multipleChoice(_that);case MatchExercise():
return match(_that);case QuestionForAnswerExercise():
return questionForAnswer(_that);case FillGapExercise():
return fillGap(_that);case BuildSentenceExercise():
return buildSentence(_that);case RegisterSortExercise():
return registerSort(_that);case FixTheMistakeExercise():
return fixTheMistake(_that);case TransformExercise():
return transform(_that);case TranslateExercise():
return translate(_that);case RuleCardExercise():
return ruleCard(_that);case RepeatAfterMeExercise():
return repeatAfterMe(_that);case SayItExercise():
return sayIt(_that);case IntonationExercise():
return intonation(_that);case AnswerPomponExercise():
return answerPompon(_that);case InterviewPomponExercise():
return interviewPompon(_that);case ChatFillExercise():
return chatFill(_that);case GuessGameExercise():
return guessGame(_that);case DetectiveExercise():
return detective(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WordCardExercise value)?  wordCard,TResult? Function( ShadowingExercise value)?  shadowing,TResult? Function( SoundCardExercise value)?  soundCard,TResult? Function( ListenAndChooseExercise value)?  listenAndChoose,TResult? Function( SpeedRoundExercise value)?  speedRound,TResult? Function( SoundAlikeExercise value)?  soundAlike,TResult? Function( DictationExercise value)?  dictation,TResult? Function( OddOneOutExercise value)?  oddOneOut,TResult? Function( MultipleChoiceExercise value)?  multipleChoice,TResult? Function( MatchExercise value)?  match,TResult? Function( QuestionForAnswerExercise value)?  questionForAnswer,TResult? Function( FillGapExercise value)?  fillGap,TResult? Function( BuildSentenceExercise value)?  buildSentence,TResult? Function( RegisterSortExercise value)?  registerSort,TResult? Function( FixTheMistakeExercise value)?  fixTheMistake,TResult? Function( TransformExercise value)?  transform,TResult? Function( TranslateExercise value)?  translate,TResult? Function( RuleCardExercise value)?  ruleCard,TResult? Function( RepeatAfterMeExercise value)?  repeatAfterMe,TResult? Function( SayItExercise value)?  sayIt,TResult? Function( IntonationExercise value)?  intonation,TResult? Function( AnswerPomponExercise value)?  answerPompon,TResult? Function( InterviewPomponExercise value)?  interviewPompon,TResult? Function( ChatFillExercise value)?  chatFill,TResult? Function( GuessGameExercise value)?  guessGame,TResult? Function( DetectiveExercise value)?  detective,}){
final _that = this;
switch (_that) {
case WordCardExercise() when wordCard != null:
return wordCard(_that);case ShadowingExercise() when shadowing != null:
return shadowing(_that);case SoundCardExercise() when soundCard != null:
return soundCard(_that);case ListenAndChooseExercise() when listenAndChoose != null:
return listenAndChoose(_that);case SpeedRoundExercise() when speedRound != null:
return speedRound(_that);case SoundAlikeExercise() when soundAlike != null:
return soundAlike(_that);case DictationExercise() when dictation != null:
return dictation(_that);case OddOneOutExercise() when oddOneOut != null:
return oddOneOut(_that);case MultipleChoiceExercise() when multipleChoice != null:
return multipleChoice(_that);case MatchExercise() when match != null:
return match(_that);case QuestionForAnswerExercise() when questionForAnswer != null:
return questionForAnswer(_that);case FillGapExercise() when fillGap != null:
return fillGap(_that);case BuildSentenceExercise() when buildSentence != null:
return buildSentence(_that);case RegisterSortExercise() when registerSort != null:
return registerSort(_that);case FixTheMistakeExercise() when fixTheMistake != null:
return fixTheMistake(_that);case TransformExercise() when transform != null:
return transform(_that);case TranslateExercise() when translate != null:
return translate(_that);case RuleCardExercise() when ruleCard != null:
return ruleCard(_that);case RepeatAfterMeExercise() when repeatAfterMe != null:
return repeatAfterMe(_that);case SayItExercise() when sayIt != null:
return sayIt(_that);case IntonationExercise() when intonation != null:
return intonation(_that);case AnswerPomponExercise() when answerPompon != null:
return answerPompon(_that);case InterviewPomponExercise() when interviewPompon != null:
return interviewPompon(_that);case ChatFillExercise() when chatFill != null:
return chatFill(_that);case GuessGameExercise() when guessGame != null:
return guessGame(_that);case DetectiveExercise() when detective != null:
return detective(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  String? itemId,  String? hint)?  wordCard,TResult Function( String id,  String french,  String? audio,  String? itemId,  String? hint)?  shadowing,TResult Function( String id,  String title,  String french,  List<String> steps,  String? audio,  String? itemId,  String? hint)?  soundCard,TResult Function( String id,  String prompt,  String answer,  List<String> options,  String? french,  String? audio,  String? itemId,  String? hint)?  listenAndChoose,TResult Function( String id,  Map<String, String> pairs,  int secondsPerWord,  String? itemId,  String? hint)?  speedRound,TResult Function( String id,  String answer,  List<SoundOption> options,  String? itemId,  String? hint)?  soundAlike,TResult Function( String id,  String answer,  String? audio,  String? itemId,  String? hint)?  dictation,TResult Function( String id,  List<String> options,  String answer,  String? why,  String? itemId,  String? hint)?  oddOneOut,TResult Function( String id,  String prompt,  String answer,  List<String> options,  String? itemId,  String? hint)?  multipleChoice,TResult Function( String id,  String prompt,  Map<String, String> pairs,  String? itemId,  String? hint)?  match,TResult Function( String id,  String reply,  String answer,  List<String> options,  String? itemId,  String? hint)?  questionForAnswer,TResult Function( String id,  String prompt,  String answer,  List<String> options,  String? itemId,  String? hint)?  fillGap,TResult Function( String id,  String english,  List<String> tiles,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)?  buildSentence,TResult Function( String id,  String english,  List<String> casualToFormal,  String? itemId,  String? hint)?  registerSort,TResult Function( String id,  String wrong,  String answer,  String why,  List<String> options,  List<String> alsoCorrect,  String? itemId,  String? hint)?  fixTheMistake,TResult Function( String id,  String instruction,  String prompt,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)?  transform,TResult Function( String id,  String english,  String answer,  List<String> alsoCorrect,  List<String> tiles,  String? itemId,  String? hint)?  translate,TResult Function( String id,  String title,  String question,  String answer,  List<String> options,  List<RulePoint> points,  String? note,  List<String> drills,  String? itemId,  String? hint)?  ruleCard,TResult Function( String id,  String prompt,  String answer,  String? audio,  String? itemId,  String? hint)?  repeatAfterMe,TResult Function( String id,  String english,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)?  sayIt,TResult Function( String id,  String statement,  String question,  String? audio,  String? itemId,  String? hint)?  intonation,TResult Function( String id,  String question,  String english,  List<String> sampleAnswers,  String? audio,  String? itemId,  String? hint)?  answerPompon,TResult Function( String id,  String goal,  List<String> mustUse,  int questionCount,  String? itemId,  String? hint)?  interviewPompon,TResult Function( String id,  List<ChatLine> lines,  List<String> options,  String? itemId,  String? hint)?  chatFill,TResult Function( String id,  String secret,  String secretEnglish,  List<String> usefulQuestions,  String? itemId,  String? hint)?  guessGame,TResult Function( String id,  String story,  List<Suspect> suspects,  String answer,  String? itemId,  String? hint)?  detective,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WordCardExercise() when wordCard != null:
return wordCard(_that.id,_that.itemId,_that.hint);case ShadowingExercise() when shadowing != null:
return shadowing(_that.id,_that.french,_that.audio,_that.itemId,_that.hint);case SoundCardExercise() when soundCard != null:
return soundCard(_that.id,_that.title,_that.french,_that.steps,_that.audio,_that.itemId,_that.hint);case ListenAndChooseExercise() when listenAndChoose != null:
return listenAndChoose(_that.id,_that.prompt,_that.answer,_that.options,_that.french,_that.audio,_that.itemId,_that.hint);case SpeedRoundExercise() when speedRound != null:
return speedRound(_that.id,_that.pairs,_that.secondsPerWord,_that.itemId,_that.hint);case SoundAlikeExercise() when soundAlike != null:
return soundAlike(_that.id,_that.answer,_that.options,_that.itemId,_that.hint);case DictationExercise() when dictation != null:
return dictation(_that.id,_that.answer,_that.audio,_that.itemId,_that.hint);case OddOneOutExercise() when oddOneOut != null:
return oddOneOut(_that.id,_that.options,_that.answer,_that.why,_that.itemId,_that.hint);case MultipleChoiceExercise() when multipleChoice != null:
return multipleChoice(_that.id,_that.prompt,_that.answer,_that.options,_that.itemId,_that.hint);case MatchExercise() when match != null:
return match(_that.id,_that.prompt,_that.pairs,_that.itemId,_that.hint);case QuestionForAnswerExercise() when questionForAnswer != null:
return questionForAnswer(_that.id,_that.reply,_that.answer,_that.options,_that.itemId,_that.hint);case FillGapExercise() when fillGap != null:
return fillGap(_that.id,_that.prompt,_that.answer,_that.options,_that.itemId,_that.hint);case BuildSentenceExercise() when buildSentence != null:
return buildSentence(_that.id,_that.english,_that.tiles,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case RegisterSortExercise() when registerSort != null:
return registerSort(_that.id,_that.english,_that.casualToFormal,_that.itemId,_that.hint);case FixTheMistakeExercise() when fixTheMistake != null:
return fixTheMistake(_that.id,_that.wrong,_that.answer,_that.why,_that.options,_that.alsoCorrect,_that.itemId,_that.hint);case TransformExercise() when transform != null:
return transform(_that.id,_that.instruction,_that.prompt,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case TranslateExercise() when translate != null:
return translate(_that.id,_that.english,_that.answer,_that.alsoCorrect,_that.tiles,_that.itemId,_that.hint);case RuleCardExercise() when ruleCard != null:
return ruleCard(_that.id,_that.title,_that.question,_that.answer,_that.options,_that.points,_that.note,_that.drills,_that.itemId,_that.hint);case RepeatAfterMeExercise() when repeatAfterMe != null:
return repeatAfterMe(_that.id,_that.prompt,_that.answer,_that.audio,_that.itemId,_that.hint);case SayItExercise() when sayIt != null:
return sayIt(_that.id,_that.english,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case IntonationExercise() when intonation != null:
return intonation(_that.id,_that.statement,_that.question,_that.audio,_that.itemId,_that.hint);case AnswerPomponExercise() when answerPompon != null:
return answerPompon(_that.id,_that.question,_that.english,_that.sampleAnswers,_that.audio,_that.itemId,_that.hint);case InterviewPomponExercise() when interviewPompon != null:
return interviewPompon(_that.id,_that.goal,_that.mustUse,_that.questionCount,_that.itemId,_that.hint);case ChatFillExercise() when chatFill != null:
return chatFill(_that.id,_that.lines,_that.options,_that.itemId,_that.hint);case GuessGameExercise() when guessGame != null:
return guessGame(_that.id,_that.secret,_that.secretEnglish,_that.usefulQuestions,_that.itemId,_that.hint);case DetectiveExercise() when detective != null:
return detective(_that.id,_that.story,_that.suspects,_that.answer,_that.itemId,_that.hint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  String? itemId,  String? hint)  wordCard,required TResult Function( String id,  String french,  String? audio,  String? itemId,  String? hint)  shadowing,required TResult Function( String id,  String title,  String french,  List<String> steps,  String? audio,  String? itemId,  String? hint)  soundCard,required TResult Function( String id,  String prompt,  String answer,  List<String> options,  String? french,  String? audio,  String? itemId,  String? hint)  listenAndChoose,required TResult Function( String id,  Map<String, String> pairs,  int secondsPerWord,  String? itemId,  String? hint)  speedRound,required TResult Function( String id,  String answer,  List<SoundOption> options,  String? itemId,  String? hint)  soundAlike,required TResult Function( String id,  String answer,  String? audio,  String? itemId,  String? hint)  dictation,required TResult Function( String id,  List<String> options,  String answer,  String? why,  String? itemId,  String? hint)  oddOneOut,required TResult Function( String id,  String prompt,  String answer,  List<String> options,  String? itemId,  String? hint)  multipleChoice,required TResult Function( String id,  String prompt,  Map<String, String> pairs,  String? itemId,  String? hint)  match,required TResult Function( String id,  String reply,  String answer,  List<String> options,  String? itemId,  String? hint)  questionForAnswer,required TResult Function( String id,  String prompt,  String answer,  List<String> options,  String? itemId,  String? hint)  fillGap,required TResult Function( String id,  String english,  List<String> tiles,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)  buildSentence,required TResult Function( String id,  String english,  List<String> casualToFormal,  String? itemId,  String? hint)  registerSort,required TResult Function( String id,  String wrong,  String answer,  String why,  List<String> options,  List<String> alsoCorrect,  String? itemId,  String? hint)  fixTheMistake,required TResult Function( String id,  String instruction,  String prompt,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)  transform,required TResult Function( String id,  String english,  String answer,  List<String> alsoCorrect,  List<String> tiles,  String? itemId,  String? hint)  translate,required TResult Function( String id,  String title,  String question,  String answer,  List<String> options,  List<RulePoint> points,  String? note,  List<String> drills,  String? itemId,  String? hint)  ruleCard,required TResult Function( String id,  String prompt,  String answer,  String? audio,  String? itemId,  String? hint)  repeatAfterMe,required TResult Function( String id,  String english,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)  sayIt,required TResult Function( String id,  String statement,  String question,  String? audio,  String? itemId,  String? hint)  intonation,required TResult Function( String id,  String question,  String english,  List<String> sampleAnswers,  String? audio,  String? itemId,  String? hint)  answerPompon,required TResult Function( String id,  String goal,  List<String> mustUse,  int questionCount,  String? itemId,  String? hint)  interviewPompon,required TResult Function( String id,  List<ChatLine> lines,  List<String> options,  String? itemId,  String? hint)  chatFill,required TResult Function( String id,  String secret,  String secretEnglish,  List<String> usefulQuestions,  String? itemId,  String? hint)  guessGame,required TResult Function( String id,  String story,  List<Suspect> suspects,  String answer,  String? itemId,  String? hint)  detective,}) {final _that = this;
switch (_that) {
case WordCardExercise():
return wordCard(_that.id,_that.itemId,_that.hint);case ShadowingExercise():
return shadowing(_that.id,_that.french,_that.audio,_that.itemId,_that.hint);case SoundCardExercise():
return soundCard(_that.id,_that.title,_that.french,_that.steps,_that.audio,_that.itemId,_that.hint);case ListenAndChooseExercise():
return listenAndChoose(_that.id,_that.prompt,_that.answer,_that.options,_that.french,_that.audio,_that.itemId,_that.hint);case SpeedRoundExercise():
return speedRound(_that.id,_that.pairs,_that.secondsPerWord,_that.itemId,_that.hint);case SoundAlikeExercise():
return soundAlike(_that.id,_that.answer,_that.options,_that.itemId,_that.hint);case DictationExercise():
return dictation(_that.id,_that.answer,_that.audio,_that.itemId,_that.hint);case OddOneOutExercise():
return oddOneOut(_that.id,_that.options,_that.answer,_that.why,_that.itemId,_that.hint);case MultipleChoiceExercise():
return multipleChoice(_that.id,_that.prompt,_that.answer,_that.options,_that.itemId,_that.hint);case MatchExercise():
return match(_that.id,_that.prompt,_that.pairs,_that.itemId,_that.hint);case QuestionForAnswerExercise():
return questionForAnswer(_that.id,_that.reply,_that.answer,_that.options,_that.itemId,_that.hint);case FillGapExercise():
return fillGap(_that.id,_that.prompt,_that.answer,_that.options,_that.itemId,_that.hint);case BuildSentenceExercise():
return buildSentence(_that.id,_that.english,_that.tiles,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case RegisterSortExercise():
return registerSort(_that.id,_that.english,_that.casualToFormal,_that.itemId,_that.hint);case FixTheMistakeExercise():
return fixTheMistake(_that.id,_that.wrong,_that.answer,_that.why,_that.options,_that.alsoCorrect,_that.itemId,_that.hint);case TransformExercise():
return transform(_that.id,_that.instruction,_that.prompt,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case TranslateExercise():
return translate(_that.id,_that.english,_that.answer,_that.alsoCorrect,_that.tiles,_that.itemId,_that.hint);case RuleCardExercise():
return ruleCard(_that.id,_that.title,_that.question,_that.answer,_that.options,_that.points,_that.note,_that.drills,_that.itemId,_that.hint);case RepeatAfterMeExercise():
return repeatAfterMe(_that.id,_that.prompt,_that.answer,_that.audio,_that.itemId,_that.hint);case SayItExercise():
return sayIt(_that.id,_that.english,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case IntonationExercise():
return intonation(_that.id,_that.statement,_that.question,_that.audio,_that.itemId,_that.hint);case AnswerPomponExercise():
return answerPompon(_that.id,_that.question,_that.english,_that.sampleAnswers,_that.audio,_that.itemId,_that.hint);case InterviewPomponExercise():
return interviewPompon(_that.id,_that.goal,_that.mustUse,_that.questionCount,_that.itemId,_that.hint);case ChatFillExercise():
return chatFill(_that.id,_that.lines,_that.options,_that.itemId,_that.hint);case GuessGameExercise():
return guessGame(_that.id,_that.secret,_that.secretEnglish,_that.usefulQuestions,_that.itemId,_that.hint);case DetectiveExercise():
return detective(_that.id,_that.story,_that.suspects,_that.answer,_that.itemId,_that.hint);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  String? itemId,  String? hint)?  wordCard,TResult? Function( String id,  String french,  String? audio,  String? itemId,  String? hint)?  shadowing,TResult? Function( String id,  String title,  String french,  List<String> steps,  String? audio,  String? itemId,  String? hint)?  soundCard,TResult? Function( String id,  String prompt,  String answer,  List<String> options,  String? french,  String? audio,  String? itemId,  String? hint)?  listenAndChoose,TResult? Function( String id,  Map<String, String> pairs,  int secondsPerWord,  String? itemId,  String? hint)?  speedRound,TResult? Function( String id,  String answer,  List<SoundOption> options,  String? itemId,  String? hint)?  soundAlike,TResult? Function( String id,  String answer,  String? audio,  String? itemId,  String? hint)?  dictation,TResult? Function( String id,  List<String> options,  String answer,  String? why,  String? itemId,  String? hint)?  oddOneOut,TResult? Function( String id,  String prompt,  String answer,  List<String> options,  String? itemId,  String? hint)?  multipleChoice,TResult? Function( String id,  String prompt,  Map<String, String> pairs,  String? itemId,  String? hint)?  match,TResult? Function( String id,  String reply,  String answer,  List<String> options,  String? itemId,  String? hint)?  questionForAnswer,TResult? Function( String id,  String prompt,  String answer,  List<String> options,  String? itemId,  String? hint)?  fillGap,TResult? Function( String id,  String english,  List<String> tiles,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)?  buildSentence,TResult? Function( String id,  String english,  List<String> casualToFormal,  String? itemId,  String? hint)?  registerSort,TResult? Function( String id,  String wrong,  String answer,  String why,  List<String> options,  List<String> alsoCorrect,  String? itemId,  String? hint)?  fixTheMistake,TResult? Function( String id,  String instruction,  String prompt,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)?  transform,TResult? Function( String id,  String english,  String answer,  List<String> alsoCorrect,  List<String> tiles,  String? itemId,  String? hint)?  translate,TResult? Function( String id,  String title,  String question,  String answer,  List<String> options,  List<RulePoint> points,  String? note,  List<String> drills,  String? itemId,  String? hint)?  ruleCard,TResult? Function( String id,  String prompt,  String answer,  String? audio,  String? itemId,  String? hint)?  repeatAfterMe,TResult? Function( String id,  String english,  String answer,  List<String> alsoCorrect,  String? itemId,  String? hint)?  sayIt,TResult? Function( String id,  String statement,  String question,  String? audio,  String? itemId,  String? hint)?  intonation,TResult? Function( String id,  String question,  String english,  List<String> sampleAnswers,  String? audio,  String? itemId,  String? hint)?  answerPompon,TResult? Function( String id,  String goal,  List<String> mustUse,  int questionCount,  String? itemId,  String? hint)?  interviewPompon,TResult? Function( String id,  List<ChatLine> lines,  List<String> options,  String? itemId,  String? hint)?  chatFill,TResult? Function( String id,  String secret,  String secretEnglish,  List<String> usefulQuestions,  String? itemId,  String? hint)?  guessGame,TResult? Function( String id,  String story,  List<Suspect> suspects,  String answer,  String? itemId,  String? hint)?  detective,}) {final _that = this;
switch (_that) {
case WordCardExercise() when wordCard != null:
return wordCard(_that.id,_that.itemId,_that.hint);case ShadowingExercise() when shadowing != null:
return shadowing(_that.id,_that.french,_that.audio,_that.itemId,_that.hint);case SoundCardExercise() when soundCard != null:
return soundCard(_that.id,_that.title,_that.french,_that.steps,_that.audio,_that.itemId,_that.hint);case ListenAndChooseExercise() when listenAndChoose != null:
return listenAndChoose(_that.id,_that.prompt,_that.answer,_that.options,_that.french,_that.audio,_that.itemId,_that.hint);case SpeedRoundExercise() when speedRound != null:
return speedRound(_that.id,_that.pairs,_that.secondsPerWord,_that.itemId,_that.hint);case SoundAlikeExercise() when soundAlike != null:
return soundAlike(_that.id,_that.answer,_that.options,_that.itemId,_that.hint);case DictationExercise() when dictation != null:
return dictation(_that.id,_that.answer,_that.audio,_that.itemId,_that.hint);case OddOneOutExercise() when oddOneOut != null:
return oddOneOut(_that.id,_that.options,_that.answer,_that.why,_that.itemId,_that.hint);case MultipleChoiceExercise() when multipleChoice != null:
return multipleChoice(_that.id,_that.prompt,_that.answer,_that.options,_that.itemId,_that.hint);case MatchExercise() when match != null:
return match(_that.id,_that.prompt,_that.pairs,_that.itemId,_that.hint);case QuestionForAnswerExercise() when questionForAnswer != null:
return questionForAnswer(_that.id,_that.reply,_that.answer,_that.options,_that.itemId,_that.hint);case FillGapExercise() when fillGap != null:
return fillGap(_that.id,_that.prompt,_that.answer,_that.options,_that.itemId,_that.hint);case BuildSentenceExercise() when buildSentence != null:
return buildSentence(_that.id,_that.english,_that.tiles,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case RegisterSortExercise() when registerSort != null:
return registerSort(_that.id,_that.english,_that.casualToFormal,_that.itemId,_that.hint);case FixTheMistakeExercise() when fixTheMistake != null:
return fixTheMistake(_that.id,_that.wrong,_that.answer,_that.why,_that.options,_that.alsoCorrect,_that.itemId,_that.hint);case TransformExercise() when transform != null:
return transform(_that.id,_that.instruction,_that.prompt,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case TranslateExercise() when translate != null:
return translate(_that.id,_that.english,_that.answer,_that.alsoCorrect,_that.tiles,_that.itemId,_that.hint);case RuleCardExercise() when ruleCard != null:
return ruleCard(_that.id,_that.title,_that.question,_that.answer,_that.options,_that.points,_that.note,_that.drills,_that.itemId,_that.hint);case RepeatAfterMeExercise() when repeatAfterMe != null:
return repeatAfterMe(_that.id,_that.prompt,_that.answer,_that.audio,_that.itemId,_that.hint);case SayItExercise() when sayIt != null:
return sayIt(_that.id,_that.english,_that.answer,_that.alsoCorrect,_that.itemId,_that.hint);case IntonationExercise() when intonation != null:
return intonation(_that.id,_that.statement,_that.question,_that.audio,_that.itemId,_that.hint);case AnswerPomponExercise() when answerPompon != null:
return answerPompon(_that.id,_that.question,_that.english,_that.sampleAnswers,_that.audio,_that.itemId,_that.hint);case InterviewPomponExercise() when interviewPompon != null:
return interviewPompon(_that.id,_that.goal,_that.mustUse,_that.questionCount,_that.itemId,_that.hint);case ChatFillExercise() when chatFill != null:
return chatFill(_that.id,_that.lines,_that.options,_that.itemId,_that.hint);case GuessGameExercise() when guessGame != null:
return guessGame(_that.id,_that.secret,_that.secretEnglish,_that.usefulQuestions,_that.itemId,_that.hint);case DetectiveExercise() when detective != null:
return detective(_that.id,_that.story,_that.suspects,_that.answer,_that.itemId,_that.hint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class WordCardExercise implements Exercise {
  const WordCardExercise({required this.id, this.itemId, this.hint,  String? $type}): $type = $type ?? 'wordCard';
  factory WordCardExercise.fromJson(Map<String, dynamic> json) => _$WordCardExerciseFromJson(json);

@override final  String id;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordCardExerciseCopyWith<WordCardExercise> get copyWith => _$WordCardExerciseCopyWithImpl<WordCardExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WordCardExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WordCardExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,hint);
}

@override
String toString() {
    return 'Exercise.wordCard(id: $id, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $WordCardExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $WordCardExerciseCopyWith(WordCardExercise value, $Res Function(WordCardExercise) _then) = _$WordCardExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String? itemId, String? hint
});




}
/// @nodoc
class _$WordCardExerciseCopyWithImpl<$Res>
    implements $WordCardExerciseCopyWith<$Res> {
  _$WordCardExerciseCopyWithImpl(this._self, this._then);

  final WordCardExercise _self;
  final $Res Function(WordCardExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(WordCardExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ShadowingExercise implements Exercise {
  const ShadowingExercise({required this.id, required this.french, this.audio, this.itemId, this.hint,  String? $type}): $type = $type ?? 'shadowing';
  factory ShadowingExercise.fromJson(Map<String, dynamic> json) => _$ShadowingExerciseFromJson(json);

@override final  String id;
 final  String french;
 final  String? audio;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShadowingExerciseCopyWith<ShadowingExercise> get copyWith => _$ShadowingExerciseCopyWithImpl<ShadowingExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShadowingExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShadowingExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.french, french) || other.french == french)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,french,audio,itemId,hint);
}

@override
String toString() {
    return 'Exercise.shadowing(id: $id, french: $french, audio: $audio, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $ShadowingExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $ShadowingExerciseCopyWith(ShadowingExercise value, $Res Function(ShadowingExercise) _then) = _$ShadowingExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String french, String? audio, String? itemId, String? hint
});




}
/// @nodoc
class _$ShadowingExerciseCopyWithImpl<$Res>
    implements $ShadowingExerciseCopyWith<$Res> {
  _$ShadowingExerciseCopyWithImpl(this._self, this._then);

  final ShadowingExercise _self;
  final $Res Function(ShadowingExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? french = null,Object? audio = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(ShadowingExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SoundCardExercise implements Exercise {
  const SoundCardExercise({required this.id, required this.title, required this.french, required  List<String> steps, this.audio, this.itemId, this.hint,  String? $type}): _steps = steps,$type = $type ?? 'soundCard';
  factory SoundCardExercise.fromJson(Map<String, dynamic> json) => _$SoundCardExerciseFromJson(json);

@override final  String id;
 final  String title;
 final  String french;
/// What the mouth does, in order.
 final  List<String> _steps;
/// What the mouth does, in order.
 List<String> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

 final  String? audio;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoundCardExerciseCopyWith<SoundCardExercise> get copyWith => _$SoundCardExerciseCopyWithImpl<SoundCardExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SoundCardExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SoundCardExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.french, french) || other.french == french)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,french,const DeepCollectionEquality().hash(_steps),audio,itemId,hint);
}

@override
String toString() {
    return 'Exercise.soundCard(id: $id, title: $title, french: $french, steps: $steps, audio: $audio, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $SoundCardExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $SoundCardExerciseCopyWith(SoundCardExercise value, $Res Function(SoundCardExercise) _then) = _$SoundCardExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String french, List<String> steps, String? audio, String? itemId, String? hint
});




}
/// @nodoc
class _$SoundCardExerciseCopyWithImpl<$Res>
    implements $SoundCardExerciseCopyWith<$Res> {
  _$SoundCardExerciseCopyWithImpl(this._self, this._then);

  final SoundCardExercise _self;
  final $Res Function(SoundCardExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? french = null,Object? steps = null,Object? audio = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(SoundCardExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ListenAndChooseExercise implements Exercise {
  const ListenAndChooseExercise({required this.id, required this.prompt, required this.answer, required  List<String> options, this.french, this.audio, this.itemId, this.hint,  String? $type}): _options = options,$type = $type ?? 'listenAndChoose';
  factory ListenAndChooseExercise.fromJson(Map<String, dynamic> json) => _$ListenAndChooseExerciseFromJson(json);

@override final  String id;
 final  String prompt;
 final  String answer;
 final  List<String> _options;
 List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

/// What is said out loud. Defaults to [answer] when the options are French.
 final  String? french;
 final  String? audio;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenAndChooseExerciseCopyWith<ListenAndChooseExercise> get copyWith => _$ListenAndChooseExerciseCopyWithImpl<ListenAndChooseExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenAndChooseExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenAndChooseExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.french, french) || other.french == french)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,prompt,answer,const DeepCollectionEquality().hash(_options),french,audio,itemId,hint);
}

@override
String toString() {
    return 'Exercise.listenAndChoose(id: $id, prompt: $prompt, answer: $answer, options: $options, french: $french, audio: $audio, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $ListenAndChooseExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $ListenAndChooseExerciseCopyWith(ListenAndChooseExercise value, $Res Function(ListenAndChooseExercise) _then) = _$ListenAndChooseExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, String answer, List<String> options, String? french, String? audio, String? itemId, String? hint
});




}
/// @nodoc
class _$ListenAndChooseExerciseCopyWithImpl<$Res>
    implements $ListenAndChooseExerciseCopyWith<$Res> {
  _$ListenAndChooseExerciseCopyWithImpl(this._self, this._then);

  final ListenAndChooseExercise _self;
  final $Res Function(ListenAndChooseExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? answer = null,Object? options = null,Object? french = freezed,Object? audio = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(ListenAndChooseExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,french: freezed == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String?,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SpeedRoundExercise implements Exercise {
  const SpeedRoundExercise({required this.id, required  Map<String, String> pairs, this.secondsPerWord = 3, this.itemId, this.hint,  String? $type}): _pairs = pairs,$type = $type ?? 'speedRound';
  factory SpeedRoundExercise.fromJson(Map<String, dynamic> json) => _$SpeedRoundExerciseFromJson(json);

@override final  String id;
/// French -> English.
 final  Map<String, String> _pairs;
/// French -> English.
 Map<String, String> get pairs {
  if (_pairs is EqualUnmodifiableMapView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pairs);
}

@JsonKey() final  int secondsPerWord;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeedRoundExerciseCopyWith<SpeedRoundExercise> get copyWith => _$SpeedRoundExerciseCopyWithImpl<SpeedRoundExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpeedRoundExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeedRoundExercise&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.pairs, _pairs)&&(identical(other.secondsPerWord, secondsPerWord) || other.secondsPerWord == secondsPerWord)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_pairs),secondsPerWord,itemId,hint);
}

@override
String toString() {
    return 'Exercise.speedRound(id: $id, pairs: $pairs, secondsPerWord: $secondsPerWord, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $SpeedRoundExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $SpeedRoundExerciseCopyWith(SpeedRoundExercise value, $Res Function(SpeedRoundExercise) _then) = _$SpeedRoundExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, Map<String, String> pairs, int secondsPerWord, String? itemId, String? hint
});




}
/// @nodoc
class _$SpeedRoundExerciseCopyWithImpl<$Res>
    implements $SpeedRoundExerciseCopyWith<$Res> {
  _$SpeedRoundExerciseCopyWithImpl(this._self, this._then);

  final SpeedRoundExercise _self;
  final $Res Function(SpeedRoundExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? pairs = null,Object? secondsPerWord = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(SpeedRoundExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,pairs: null == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,secondsPerWord: null == secondsPerWord ? _self.secondsPerWord : secondsPerWord // ignore: cast_nullable_to_non_nullable
as int,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SoundAlikeExercise implements Exercise {
  const SoundAlikeExercise({required this.id, required this.answer, required  List<SoundOption> options, this.itemId, this.hint,  String? $type}): _options = options,$type = $type ?? 'soundAlike';
  factory SoundAlikeExercise.fromJson(Map<String, dynamic> json) => _$SoundAlikeExerciseFromJson(json);

@override final  String id;
/// The [SoundOption.word] that is said.
 final  String answer;
 final  List<SoundOption> _options;
 List<SoundOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoundAlikeExerciseCopyWith<SoundAlikeExercise> get copyWith => _$SoundAlikeExerciseCopyWithImpl<SoundAlikeExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SoundAlikeExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SoundAlikeExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,answer,const DeepCollectionEquality().hash(_options),itemId,hint);
}

@override
String toString() {
    return 'Exercise.soundAlike(id: $id, answer: $answer, options: $options, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $SoundAlikeExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $SoundAlikeExerciseCopyWith(SoundAlikeExercise value, $Res Function(SoundAlikeExercise) _then) = _$SoundAlikeExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String answer, List<SoundOption> options, String? itemId, String? hint
});




}
/// @nodoc
class _$SoundAlikeExerciseCopyWithImpl<$Res>
    implements $SoundAlikeExerciseCopyWith<$Res> {
  _$SoundAlikeExerciseCopyWithImpl(this._self, this._then);

  final SoundAlikeExercise _self;
  final $Res Function(SoundAlikeExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? answer = null,Object? options = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(SoundAlikeExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<SoundOption>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class DictationExercise implements Exercise {
  const DictationExercise({required this.id, required this.answer, this.audio, this.itemId, this.hint,  String? $type}): $type = $type ?? 'dictation';
  factory DictationExercise.fromJson(Map<String, dynamic> json) => _$DictationExerciseFromJson(json);

@override final  String id;
 final  String answer;
 final  String? audio;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DictationExerciseCopyWith<DictationExercise> get copyWith => _$DictationExerciseCopyWithImpl<DictationExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DictationExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DictationExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,answer,audio,itemId,hint);
}

@override
String toString() {
    return 'Exercise.dictation(id: $id, answer: $answer, audio: $audio, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $DictationExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $DictationExerciseCopyWith(DictationExercise value, $Res Function(DictationExercise) _then) = _$DictationExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String answer, String? audio, String? itemId, String? hint
});




}
/// @nodoc
class _$DictationExerciseCopyWithImpl<$Res>
    implements $DictationExerciseCopyWith<$Res> {
  _$DictationExerciseCopyWithImpl(this._self, this._then);

  final DictationExercise _self;
  final $Res Function(DictationExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? answer = null,Object? audio = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(DictationExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class OddOneOutExercise implements Exercise {
  const OddOneOutExercise({required this.id, required  List<String> options, required this.answer, this.why, this.itemId, this.hint,  String? $type}): _options = options,$type = $type ?? 'oddOneOut';
  factory OddOneOutExercise.fromJson(Map<String, dynamic> json) => _$OddOneOutExerciseFromJson(json);

@override final  String id;
 final  List<String> _options;
 List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  String answer;
/// Shown after answering, e.g. "The others are question words."
 final  String? why;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OddOneOutExerciseCopyWith<OddOneOutExercise> get copyWith => _$OddOneOutExerciseCopyWithImpl<OddOneOutExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OddOneOutExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OddOneOutExercise&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.why, why) || other.why == why)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_options),answer,why,itemId,hint);
}

@override
String toString() {
    return 'Exercise.oddOneOut(id: $id, options: $options, answer: $answer, why: $why, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $OddOneOutExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $OddOneOutExerciseCopyWith(OddOneOutExercise value, $Res Function(OddOneOutExercise) _then) = _$OddOneOutExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, List<String> options, String answer, String? why, String? itemId, String? hint
});




}
/// @nodoc
class _$OddOneOutExerciseCopyWithImpl<$Res>
    implements $OddOneOutExerciseCopyWith<$Res> {
  _$OddOneOutExerciseCopyWithImpl(this._self, this._then);

  final OddOneOutExercise _self;
  final $Res Function(OddOneOutExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? options = null,Object? answer = null,Object? why = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(OddOneOutExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,why: freezed == why ? _self.why : why // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MultipleChoiceExercise implements Exercise {
  const MultipleChoiceExercise({required this.id, required this.prompt, required this.answer, required  List<String> options, this.itemId, this.hint,  String? $type}): _options = options,$type = $type ?? 'multipleChoice';
  factory MultipleChoiceExercise.fromJson(Map<String, dynamic> json) => _$MultipleChoiceExerciseFromJson(json);

@override final  String id;
 final  String prompt;
 final  String answer;
 final  List<String> _options;
 List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MultipleChoiceExerciseCopyWith<MultipleChoiceExercise> get copyWith => _$MultipleChoiceExerciseCopyWithImpl<MultipleChoiceExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MultipleChoiceExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MultipleChoiceExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,prompt,answer,const DeepCollectionEquality().hash(_options),itemId,hint);
}

@override
String toString() {
    return 'Exercise.multipleChoice(id: $id, prompt: $prompt, answer: $answer, options: $options, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $MultipleChoiceExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $MultipleChoiceExerciseCopyWith(MultipleChoiceExercise value, $Res Function(MultipleChoiceExercise) _then) = _$MultipleChoiceExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, String answer, List<String> options, String? itemId, String? hint
});




}
/// @nodoc
class _$MultipleChoiceExerciseCopyWithImpl<$Res>
    implements $MultipleChoiceExerciseCopyWith<$Res> {
  _$MultipleChoiceExerciseCopyWithImpl(this._self, this._then);

  final MultipleChoiceExercise _self;
  final $Res Function(MultipleChoiceExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? answer = null,Object? options = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(MultipleChoiceExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MatchExercise implements Exercise {
  const MatchExercise({required this.id, required this.prompt, required  Map<String, String> pairs, this.itemId, this.hint,  String? $type}): _pairs = pairs,$type = $type ?? 'match';
  factory MatchExercise.fromJson(Map<String, dynamic> json) => _$MatchExerciseFromJson(json);

@override final  String id;
 final  String prompt;
 final  Map<String, String> _pairs;
 Map<String, String> get pairs {
  if (_pairs is EqualUnmodifiableMapView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pairs);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchExerciseCopyWith<MatchExercise> get copyWith => _$MatchExerciseCopyWithImpl<MatchExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatchExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&const DeepCollectionEquality().equals(other.pairs, _pairs)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,prompt,const DeepCollectionEquality().hash(_pairs),itemId,hint);
}

@override
String toString() {
    return 'Exercise.match(id: $id, prompt: $prompt, pairs: $pairs, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $MatchExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $MatchExerciseCopyWith(MatchExercise value, $Res Function(MatchExercise) _then) = _$MatchExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, Map<String, String> pairs, String? itemId, String? hint
});




}
/// @nodoc
class _$MatchExerciseCopyWithImpl<$Res>
    implements $MatchExerciseCopyWith<$Res> {
  _$MatchExerciseCopyWithImpl(this._self, this._then);

  final MatchExercise _self;
  final $Res Function(MatchExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? pairs = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(MatchExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,pairs: null == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class QuestionForAnswerExercise implements Exercise {
  const QuestionForAnswerExercise({required this.id, required this.reply, required this.answer,  List<String> options = const <String>[], this.itemId, this.hint,  String? $type}): _options = options,$type = $type ?? 'questionForAnswer';
  factory QuestionForAnswerExercise.fromJson(Map<String, dynamic> json) => _$QuestionForAnswerExerciseFromJson(json);

@override final  String id;
 final  String reply;
 final  String answer;
 final  List<String> _options;
@JsonKey() List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionForAnswerExerciseCopyWith<QuestionForAnswerExercise> get copyWith => _$QuestionForAnswerExerciseCopyWithImpl<QuestionForAnswerExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionForAnswerExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionForAnswerExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.reply, reply) || other.reply == reply)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,reply,answer,const DeepCollectionEquality().hash(_options),itemId,hint);
}

@override
String toString() {
    return 'Exercise.questionForAnswer(id: $id, reply: $reply, answer: $answer, options: $options, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $QuestionForAnswerExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $QuestionForAnswerExerciseCopyWith(QuestionForAnswerExercise value, $Res Function(QuestionForAnswerExercise) _then) = _$QuestionForAnswerExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String reply, String answer, List<String> options, String? itemId, String? hint
});




}
/// @nodoc
class _$QuestionForAnswerExerciseCopyWithImpl<$Res>
    implements $QuestionForAnswerExerciseCopyWith<$Res> {
  _$QuestionForAnswerExerciseCopyWithImpl(this._self, this._then);

  final QuestionForAnswerExercise _self;
  final $Res Function(QuestionForAnswerExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reply = null,Object? answer = null,Object? options = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(QuestionForAnswerExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reply: null == reply ? _self.reply : reply // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class FillGapExercise implements Exercise {
  const FillGapExercise({required this.id, required this.prompt, required this.answer,  List<String> options = const <String>[], this.itemId, this.hint,  String? $type}): _options = options,$type = $type ?? 'fillGap';
  factory FillGapExercise.fromJson(Map<String, dynamic> json) => _$FillGapExerciseFromJson(json);

@override final  String id;
 final  String prompt;
 final  String answer;
 final  List<String> _options;
@JsonKey() List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FillGapExerciseCopyWith<FillGapExercise> get copyWith => _$FillGapExerciseCopyWithImpl<FillGapExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FillGapExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FillGapExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,prompt,answer,const DeepCollectionEquality().hash(_options),itemId,hint);
}

@override
String toString() {
    return 'Exercise.fillGap(id: $id, prompt: $prompt, answer: $answer, options: $options, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $FillGapExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $FillGapExerciseCopyWith(FillGapExercise value, $Res Function(FillGapExercise) _then) = _$FillGapExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, String answer, List<String> options, String? itemId, String? hint
});




}
/// @nodoc
class _$FillGapExerciseCopyWithImpl<$Res>
    implements $FillGapExerciseCopyWith<$Res> {
  _$FillGapExerciseCopyWithImpl(this._self, this._then);

  final FillGapExercise _self;
  final $Res Function(FillGapExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? answer = null,Object? options = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(FillGapExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class BuildSentenceExercise implements Exercise {
  const BuildSentenceExercise({required this.id, required this.english, required  List<String> tiles, required this.answer,  List<String> alsoCorrect = const <String>[], this.itemId, this.hint,  String? $type}): _tiles = tiles,_alsoCorrect = alsoCorrect,$type = $type ?? 'buildSentence';
  factory BuildSentenceExercise.fromJson(Map<String, dynamic> json) => _$BuildSentenceExerciseFromJson(json);

@override final  String id;
 final  String english;
 final  List<String> _tiles;
 List<String> get tiles {
  if (_tiles is EqualUnmodifiableListView) return _tiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiles);
}

 final  String answer;
/// Other correct orders or wordings.
 final  List<String> _alsoCorrect;
/// Other correct orders or wordings.
@JsonKey() List<String> get alsoCorrect {
  if (_alsoCorrect is EqualUnmodifiableListView) return _alsoCorrect;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alsoCorrect);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuildSentenceExerciseCopyWith<BuildSentenceExercise> get copyWith => _$BuildSentenceExerciseCopyWithImpl<BuildSentenceExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BuildSentenceExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BuildSentenceExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.english, english) || other.english == english)&&const DeepCollectionEquality().equals(other.tiles, _tiles)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.alsoCorrect, _alsoCorrect)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,english,const DeepCollectionEquality().hash(_tiles),answer,const DeepCollectionEquality().hash(_alsoCorrect),itemId,hint);
}

@override
String toString() {
    return 'Exercise.buildSentence(id: $id, english: $english, tiles: $tiles, answer: $answer, alsoCorrect: $alsoCorrect, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $BuildSentenceExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $BuildSentenceExerciseCopyWith(BuildSentenceExercise value, $Res Function(BuildSentenceExercise) _then) = _$BuildSentenceExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String english, List<String> tiles, String answer, List<String> alsoCorrect, String? itemId, String? hint
});




}
/// @nodoc
class _$BuildSentenceExerciseCopyWithImpl<$Res>
    implements $BuildSentenceExerciseCopyWith<$Res> {
  _$BuildSentenceExerciseCopyWithImpl(this._self, this._then);

  final BuildSentenceExercise _self;
  final $Res Function(BuildSentenceExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? english = null,Object? tiles = null,Object? answer = null,Object? alsoCorrect = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(BuildSentenceExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,tiles: null == tiles ? _self._tiles : tiles // ignore: cast_nullable_to_non_nullable
as List<String>,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,alsoCorrect: null == alsoCorrect ? _self._alsoCorrect : alsoCorrect // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class RegisterSortExercise implements Exercise {
  const RegisterSortExercise({required this.id, required this.english, required  List<String> casualToFormal, this.itemId, this.hint,  String? $type}): _casualToFormal = casualToFormal,$type = $type ?? 'registerSort';
  factory RegisterSortExercise.fromJson(Map<String, dynamic> json) => _$RegisterSortExerciseFromJson(json);

@override final  String id;
 final  String english;
/// In the correct order, casual first. The screen shuffles them.
 final  List<String> _casualToFormal;
/// In the correct order, casual first. The screen shuffles them.
 List<String> get casualToFormal {
  if (_casualToFormal is EqualUnmodifiableListView) return _casualToFormal;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_casualToFormal);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterSortExerciseCopyWith<RegisterSortExercise> get copyWith => _$RegisterSortExerciseCopyWithImpl<RegisterSortExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterSortExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterSortExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.english, english) || other.english == english)&&const DeepCollectionEquality().equals(other.casualToFormal, _casualToFormal)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,english,const DeepCollectionEquality().hash(_casualToFormal),itemId,hint);
}

@override
String toString() {
    return 'Exercise.registerSort(id: $id, english: $english, casualToFormal: $casualToFormal, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $RegisterSortExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $RegisterSortExerciseCopyWith(RegisterSortExercise value, $Res Function(RegisterSortExercise) _then) = _$RegisterSortExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String english, List<String> casualToFormal, String? itemId, String? hint
});




}
/// @nodoc
class _$RegisterSortExerciseCopyWithImpl<$Res>
    implements $RegisterSortExerciseCopyWith<$Res> {
  _$RegisterSortExerciseCopyWithImpl(this._self, this._then);

  final RegisterSortExercise _self;
  final $Res Function(RegisterSortExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? english = null,Object? casualToFormal = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(RegisterSortExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,casualToFormal: null == casualToFormal ? _self._casualToFormal : casualToFormal // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class FixTheMistakeExercise implements Exercise {
  const FixTheMistakeExercise({required this.id, required this.wrong, required this.answer, required this.why,  List<String> options = const <String>[],  List<String> alsoCorrect = const <String>[], this.itemId, this.hint,  String? $type}): _options = options,_alsoCorrect = alsoCorrect,$type = $type ?? 'fixTheMistake';
  factory FixTheMistakeExercise.fromJson(Map<String, dynamic> json) => _$FixTheMistakeExerciseFromJson(json);

@override final  String id;
 final  String wrong;
 final  String answer;
 final  String why;
/// The right word, and others to choose from.
 final  List<String> _options;
/// The right word, and others to choose from.
@JsonKey() List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<String> _alsoCorrect;
@JsonKey() List<String> get alsoCorrect {
  if (_alsoCorrect is EqualUnmodifiableListView) return _alsoCorrect;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alsoCorrect);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FixTheMistakeExerciseCopyWith<FixTheMistakeExercise> get copyWith => _$FixTheMistakeExerciseCopyWithImpl<FixTheMistakeExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FixTheMistakeExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FixTheMistakeExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.wrong, wrong) || other.wrong == wrong)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.why, why) || other.why == why)&&const DeepCollectionEquality().equals(other.options, _options)&&const DeepCollectionEquality().equals(other.alsoCorrect, _alsoCorrect)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,wrong,answer,why,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_alsoCorrect),itemId,hint);
}

@override
String toString() {
    return 'Exercise.fixTheMistake(id: $id, wrong: $wrong, answer: $answer, why: $why, options: $options, alsoCorrect: $alsoCorrect, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $FixTheMistakeExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $FixTheMistakeExerciseCopyWith(FixTheMistakeExercise value, $Res Function(FixTheMistakeExercise) _then) = _$FixTheMistakeExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String wrong, String answer, String why, List<String> options, List<String> alsoCorrect, String? itemId, String? hint
});




}
/// @nodoc
class _$FixTheMistakeExerciseCopyWithImpl<$Res>
    implements $FixTheMistakeExerciseCopyWith<$Res> {
  _$FixTheMistakeExerciseCopyWithImpl(this._self, this._then);

  final FixTheMistakeExercise _self;
  final $Res Function(FixTheMistakeExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? wrong = null,Object? answer = null,Object? why = null,Object? options = null,Object? alsoCorrect = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(FixTheMistakeExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,wrong: null == wrong ? _self.wrong : wrong // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,why: null == why ? _self.why : why // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,alsoCorrect: null == alsoCorrect ? _self._alsoCorrect : alsoCorrect // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class TransformExercise implements Exercise {
  const TransformExercise({required this.id, required this.instruction, required this.prompt, required this.answer,  List<String> alsoCorrect = const <String>[], this.itemId, this.hint,  String? $type}): _alsoCorrect = alsoCorrect,$type = $type ?? 'transform';
  factory TransformExercise.fromJson(Map<String, dynamic> json) => _$TransformExerciseFromJson(json);

@override final  String id;
 final  String instruction;
 final  String prompt;
 final  String answer;
 final  List<String> _alsoCorrect;
@JsonKey() List<String> get alsoCorrect {
  if (_alsoCorrect is EqualUnmodifiableListView) return _alsoCorrect;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alsoCorrect);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransformExerciseCopyWith<TransformExercise> get copyWith => _$TransformExerciseCopyWithImpl<TransformExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransformExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransformExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.instruction, instruction) || other.instruction == instruction)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.alsoCorrect, _alsoCorrect)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,instruction,prompt,answer,const DeepCollectionEquality().hash(_alsoCorrect),itemId,hint);
}

@override
String toString() {
    return 'Exercise.transform(id: $id, instruction: $instruction, prompt: $prompt, answer: $answer, alsoCorrect: $alsoCorrect, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $TransformExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $TransformExerciseCopyWith(TransformExercise value, $Res Function(TransformExercise) _then) = _$TransformExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String instruction, String prompt, String answer, List<String> alsoCorrect, String? itemId, String? hint
});




}
/// @nodoc
class _$TransformExerciseCopyWithImpl<$Res>
    implements $TransformExerciseCopyWith<$Res> {
  _$TransformExerciseCopyWithImpl(this._self, this._then);

  final TransformExercise _self;
  final $Res Function(TransformExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? instruction = null,Object? prompt = null,Object? answer = null,Object? alsoCorrect = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(TransformExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,alsoCorrect: null == alsoCorrect ? _self._alsoCorrect : alsoCorrect // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class TranslateExercise implements Exercise {
  const TranslateExercise({required this.id, required this.english, required this.answer,  List<String> alsoCorrect = const <String>[],  List<String> tiles = const <String>[], this.itemId, this.hint,  String? $type}): _alsoCorrect = alsoCorrect,_tiles = tiles,$type = $type ?? 'translate';
  factory TranslateExercise.fromJson(Map<String, dynamic> json) => _$TranslateExerciseFromJson(json);

@override final  String id;
 final  String english;
 final  String answer;
 final  List<String> _alsoCorrect;
@JsonKey() List<String> get alsoCorrect {
  if (_alsoCorrect is EqualUnmodifiableListView) return _alsoCorrect;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alsoCorrect);
}

 final  List<String> _tiles;
@JsonKey() List<String> get tiles {
  if (_tiles is EqualUnmodifiableListView) return _tiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiles);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TranslateExerciseCopyWith<TranslateExercise> get copyWith => _$TranslateExerciseCopyWithImpl<TranslateExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TranslateExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TranslateExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.english, english) || other.english == english)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.alsoCorrect, _alsoCorrect)&&const DeepCollectionEquality().equals(other.tiles, _tiles)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,english,answer,const DeepCollectionEquality().hash(_alsoCorrect),const DeepCollectionEquality().hash(_tiles),itemId,hint);
}

@override
String toString() {
    return 'Exercise.translate(id: $id, english: $english, answer: $answer, alsoCorrect: $alsoCorrect, tiles: $tiles, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $TranslateExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $TranslateExerciseCopyWith(TranslateExercise value, $Res Function(TranslateExercise) _then) = _$TranslateExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String english, String answer, List<String> alsoCorrect, List<String> tiles, String? itemId, String? hint
});




}
/// @nodoc
class _$TranslateExerciseCopyWithImpl<$Res>
    implements $TranslateExerciseCopyWith<$Res> {
  _$TranslateExerciseCopyWithImpl(this._self, this._then);

  final TranslateExercise _self;
  final $Res Function(TranslateExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? english = null,Object? answer = null,Object? alsoCorrect = null,Object? tiles = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(TranslateExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,alsoCorrect: null == alsoCorrect ? _self._alsoCorrect : alsoCorrect // ignore: cast_nullable_to_non_nullable
as List<String>,tiles: null == tiles ? _self._tiles : tiles // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class RuleCardExercise implements Exercise {
  const RuleCardExercise({required this.id, required this.title, required this.question, required this.answer, required  List<String> options, required  List<RulePoint> points, this.note,  List<String> drills = const <String>[], this.itemId, this.hint,  String? $type}): _options = options,_points = points,_drills = drills,$type = $type ?? 'ruleCard';
  factory RuleCardExercise.fromJson(Map<String, dynamic> json) => _$RuleCardExerciseFromJson(json);

@override final  String id;
/// What the rule is about, such as "Tu or toi?".
 final  String title;
/// Asked before the rule is shown.
 final  String question;
 final  String answer;
 final  List<String> _options;
 List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<RulePoint> _points;
 List<RulePoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}

/// Something the learner already knows, to guess from.
 final  String? note;
/// Exercises of the same lesson that can show the rule again.
 final  List<String> _drills;
/// Exercises of the same lesson that can show the rule again.
@JsonKey() List<String> get drills {
  if (_drills is EqualUnmodifiableListView) return _drills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_drills);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuleCardExerciseCopyWith<RuleCardExercise> get copyWith => _$RuleCardExerciseCopyWithImpl<RuleCardExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuleCardExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RuleCardExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.question, question) || other.question == question)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.options, _options)&&const DeepCollectionEquality().equals(other.points, _points)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.drills, _drills)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,question,answer,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_points),note,const DeepCollectionEquality().hash(_drills),itemId,hint);
}

@override
String toString() {
    return 'Exercise.ruleCard(id: $id, title: $title, question: $question, answer: $answer, options: $options, points: $points, note: $note, drills: $drills, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $RuleCardExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $RuleCardExerciseCopyWith(RuleCardExercise value, $Res Function(RuleCardExercise) _then) = _$RuleCardExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String question, String answer, List<String> options, List<RulePoint> points, String? note, List<String> drills, String? itemId, String? hint
});




}
/// @nodoc
class _$RuleCardExerciseCopyWithImpl<$Res>
    implements $RuleCardExerciseCopyWith<$Res> {
  _$RuleCardExerciseCopyWithImpl(this._self, this._then);

  final RuleCardExercise _self;
  final $Res Function(RuleCardExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? question = null,Object? answer = null,Object? options = null,Object? points = null,Object? note = freezed,Object? drills = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(RuleCardExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<RulePoint>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,drills: null == drills ? _self._drills : drills // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class RepeatAfterMeExercise implements Exercise {
  const RepeatAfterMeExercise({required this.id, required this.prompt, required this.answer, this.audio, this.itemId, this.hint,  String? $type}): $type = $type ?? 'repeatAfterMe';
  factory RepeatAfterMeExercise.fromJson(Map<String, dynamic> json) => _$RepeatAfterMeExerciseFromJson(json);

@override final  String id;
 final  String prompt;
 final  String answer;
 final  String? audio;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepeatAfterMeExerciseCopyWith<RepeatAfterMeExercise> get copyWith => _$RepeatAfterMeExerciseCopyWithImpl<RepeatAfterMeExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RepeatAfterMeExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RepeatAfterMeExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,prompt,answer,audio,itemId,hint);
}

@override
String toString() {
    return 'Exercise.repeatAfterMe(id: $id, prompt: $prompt, answer: $answer, audio: $audio, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $RepeatAfterMeExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $RepeatAfterMeExerciseCopyWith(RepeatAfterMeExercise value, $Res Function(RepeatAfterMeExercise) _then) = _$RepeatAfterMeExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, String answer, String? audio, String? itemId, String? hint
});




}
/// @nodoc
class _$RepeatAfterMeExerciseCopyWithImpl<$Res>
    implements $RepeatAfterMeExerciseCopyWith<$Res> {
  _$RepeatAfterMeExerciseCopyWithImpl(this._self, this._then);

  final RepeatAfterMeExercise _self;
  final $Res Function(RepeatAfterMeExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? answer = null,Object? audio = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(RepeatAfterMeExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SayItExercise implements Exercise {
  const SayItExercise({required this.id, required this.english, required this.answer,  List<String> alsoCorrect = const <String>[], this.itemId, this.hint,  String? $type}): _alsoCorrect = alsoCorrect,$type = $type ?? 'sayIt';
  factory SayItExercise.fromJson(Map<String, dynamic> json) => _$SayItExerciseFromJson(json);

@override final  String id;
 final  String english;
 final  String answer;
 final  List<String> _alsoCorrect;
@JsonKey() List<String> get alsoCorrect {
  if (_alsoCorrect is EqualUnmodifiableListView) return _alsoCorrect;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alsoCorrect);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SayItExerciseCopyWith<SayItExercise> get copyWith => _$SayItExerciseCopyWithImpl<SayItExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SayItExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SayItExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.english, english) || other.english == english)&&(identical(other.answer, answer) || other.answer == answer)&&const DeepCollectionEquality().equals(other.alsoCorrect, _alsoCorrect)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,english,answer,const DeepCollectionEquality().hash(_alsoCorrect),itemId,hint);
}

@override
String toString() {
    return 'Exercise.sayIt(id: $id, english: $english, answer: $answer, alsoCorrect: $alsoCorrect, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $SayItExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $SayItExerciseCopyWith(SayItExercise value, $Res Function(SayItExercise) _then) = _$SayItExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String english, String answer, List<String> alsoCorrect, String? itemId, String? hint
});




}
/// @nodoc
class _$SayItExerciseCopyWithImpl<$Res>
    implements $SayItExerciseCopyWith<$Res> {
  _$SayItExerciseCopyWithImpl(this._self, this._then);

  final SayItExercise _self;
  final $Res Function(SayItExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? english = null,Object? answer = null,Object? alsoCorrect = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(SayItExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,alsoCorrect: null == alsoCorrect ? _self._alsoCorrect : alsoCorrect // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class IntonationExercise implements Exercise {
  const IntonationExercise({required this.id, required this.statement, required this.question, this.audio, this.itemId, this.hint,  String? $type}): $type = $type ?? 'intonation';
  factory IntonationExercise.fromJson(Map<String, dynamic> json) => _$IntonationExerciseFromJson(json);

@override final  String id;
 final  String statement;
 final  String question;
 final  String? audio;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntonationExerciseCopyWith<IntonationExercise> get copyWith => _$IntonationExerciseCopyWithImpl<IntonationExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IntonationExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IntonationExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.statement, statement) || other.statement == statement)&&(identical(other.question, question) || other.question == question)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,statement,question,audio,itemId,hint);
}

@override
String toString() {
    return 'Exercise.intonation(id: $id, statement: $statement, question: $question, audio: $audio, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $IntonationExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $IntonationExerciseCopyWith(IntonationExercise value, $Res Function(IntonationExercise) _then) = _$IntonationExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String statement, String question, String? audio, String? itemId, String? hint
});




}
/// @nodoc
class _$IntonationExerciseCopyWithImpl<$Res>
    implements $IntonationExerciseCopyWith<$Res> {
  _$IntonationExerciseCopyWithImpl(this._self, this._then);

  final IntonationExercise _self;
  final $Res Function(IntonationExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? statement = null,Object? question = null,Object? audio = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(IntonationExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,statement: null == statement ? _self.statement : statement // ignore: cast_nullable_to_non_nullable
as String,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AnswerPomponExercise implements Exercise {
  const AnswerPomponExercise({required this.id, required this.question, required this.english,  List<String> sampleAnswers = const <String>[], this.audio, this.itemId, this.hint,  String? $type}): _sampleAnswers = sampleAnswers,$type = $type ?? 'answerPompon';
  factory AnswerPomponExercise.fromJson(Map<String, dynamic> json) => _$AnswerPomponExerciseFromJson(json);

@override final  String id;
 final  String question;
 final  String english;
 final  List<String> _sampleAnswers;
@JsonKey() List<String> get sampleAnswers {
  if (_sampleAnswers is EqualUnmodifiableListView) return _sampleAnswers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sampleAnswers);
}

 final  String? audio;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerPomponExerciseCopyWith<AnswerPomponExercise> get copyWith => _$AnswerPomponExerciseCopyWithImpl<AnswerPomponExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnswerPomponExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerPomponExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.question, question) || other.question == question)&&(identical(other.english, english) || other.english == english)&&const DeepCollectionEquality().equals(other.sampleAnswers, _sampleAnswers)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,question,english,const DeepCollectionEquality().hash(_sampleAnswers),audio,itemId,hint);
}

@override
String toString() {
    return 'Exercise.answerPompon(id: $id, question: $question, english: $english, sampleAnswers: $sampleAnswers, audio: $audio, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $AnswerPomponExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $AnswerPomponExerciseCopyWith(AnswerPomponExercise value, $Res Function(AnswerPomponExercise) _then) = _$AnswerPomponExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String question, String english, List<String> sampleAnswers, String? audio, String? itemId, String? hint
});




}
/// @nodoc
class _$AnswerPomponExerciseCopyWithImpl<$Res>
    implements $AnswerPomponExerciseCopyWith<$Res> {
  _$AnswerPomponExerciseCopyWithImpl(this._self, this._then);

  final AnswerPomponExercise _self;
  final $Res Function(AnswerPomponExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? question = null,Object? english = null,Object? sampleAnswers = null,Object? audio = freezed,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(AnswerPomponExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,sampleAnswers: null == sampleAnswers ? _self._sampleAnswers : sampleAnswers // ignore: cast_nullable_to_non_nullable
as List<String>,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class InterviewPomponExercise implements Exercise {
  const InterviewPomponExercise({required this.id, required this.goal, required  List<String> mustUse, this.questionCount = 3, this.itemId, this.hint,  String? $type}): _mustUse = mustUse,$type = $type ?? 'interviewPompon';
  factory InterviewPomponExercise.fromJson(Map<String, dynamic> json) => _$InterviewPomponExerciseFromJson(json);

@override final  String id;
 final  String goal;
 final  List<String> _mustUse;
 List<String> get mustUse {
  if (_mustUse is EqualUnmodifiableListView) return _mustUse;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mustUse);
}

@JsonKey() final  int questionCount;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InterviewPomponExerciseCopyWith<InterviewPomponExercise> get copyWith => _$InterviewPomponExerciseCopyWithImpl<InterviewPomponExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InterviewPomponExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InterviewPomponExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.goal, goal) || other.goal == goal)&&const DeepCollectionEquality().equals(other.mustUse, _mustUse)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,goal,const DeepCollectionEquality().hash(_mustUse),questionCount,itemId,hint);
}

@override
String toString() {
    return 'Exercise.interviewPompon(id: $id, goal: $goal, mustUse: $mustUse, questionCount: $questionCount, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $InterviewPomponExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $InterviewPomponExerciseCopyWith(InterviewPomponExercise value, $Res Function(InterviewPomponExercise) _then) = _$InterviewPomponExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String goal, List<String> mustUse, int questionCount, String? itemId, String? hint
});




}
/// @nodoc
class _$InterviewPomponExerciseCopyWithImpl<$Res>
    implements $InterviewPomponExerciseCopyWith<$Res> {
  _$InterviewPomponExerciseCopyWithImpl(this._self, this._then);

  final InterviewPomponExercise _self;
  final $Res Function(InterviewPomponExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goal = null,Object? mustUse = null,Object? questionCount = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(InterviewPomponExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,mustUse: null == mustUse ? _self._mustUse : mustUse // ignore: cast_nullable_to_non_nullable
as List<String>,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ChatFillExercise implements Exercise {
  const ChatFillExercise({required this.id, required  List<ChatLine> lines,  List<String> options = const <String>[], this.itemId, this.hint,  String? $type}): _lines = lines,_options = options,$type = $type ?? 'chatFill';
  factory ChatFillExercise.fromJson(Map<String, dynamic> json) => _$ChatFillExerciseFromJson(json);

@override final  String id;
 final  List<ChatLine> _lines;
 List<ChatLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  List<String> _options;
@JsonKey() List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatFillExerciseCopyWith<ChatFillExercise> get copyWith => _$ChatFillExerciseCopyWithImpl<ChatFillExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatFillExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatFillExercise&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_options),itemId,hint);
}

@override
String toString() {
    return 'Exercise.chatFill(id: $id, lines: $lines, options: $options, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $ChatFillExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $ChatFillExerciseCopyWith(ChatFillExercise value, $Res Function(ChatFillExercise) _then) = _$ChatFillExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, List<ChatLine> lines, List<String> options, String? itemId, String? hint
});




}
/// @nodoc
class _$ChatFillExerciseCopyWithImpl<$Res>
    implements $ChatFillExerciseCopyWith<$Res> {
  _$ChatFillExerciseCopyWithImpl(this._self, this._then);

  final ChatFillExercise _self;
  final $Res Function(ChatFillExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lines = null,Object? options = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(ChatFillExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ChatLine>,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GuessGameExercise implements Exercise {
  const GuessGameExercise({required this.id, required this.secret, required this.secretEnglish,  List<String> usefulQuestions = const <String>[], this.itemId, this.hint,  String? $type}): _usefulQuestions = usefulQuestions,$type = $type ?? 'guessGame';
  factory GuessGameExercise.fromJson(Map<String, dynamic> json) => _$GuessGameExerciseFromJson(json);

@override final  String id;
 final  String secret;
 final  String secretEnglish;
 final  List<String> _usefulQuestions;
@JsonKey() List<String> get usefulQuestions {
  if (_usefulQuestions is EqualUnmodifiableListView) return _usefulQuestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_usefulQuestions);
}

@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuessGameExerciseCopyWith<GuessGameExercise> get copyWith => _$GuessGameExerciseCopyWithImpl<GuessGameExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuessGameExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuessGameExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.secretEnglish, secretEnglish) || other.secretEnglish == secretEnglish)&&const DeepCollectionEquality().equals(other.usefulQuestions, _usefulQuestions)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,secret,secretEnglish,const DeepCollectionEquality().hash(_usefulQuestions),itemId,hint);
}

@override
String toString() {
    return 'Exercise.guessGame(id: $id, secret: $secret, secretEnglish: $secretEnglish, usefulQuestions: $usefulQuestions, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $GuessGameExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $GuessGameExerciseCopyWith(GuessGameExercise value, $Res Function(GuessGameExercise) _then) = _$GuessGameExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String secret, String secretEnglish, List<String> usefulQuestions, String? itemId, String? hint
});




}
/// @nodoc
class _$GuessGameExerciseCopyWithImpl<$Res>
    implements $GuessGameExerciseCopyWith<$Res> {
  _$GuessGameExerciseCopyWithImpl(this._self, this._then);

  final GuessGameExercise _self;
  final $Res Function(GuessGameExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? secret = null,Object? secretEnglish = null,Object? usefulQuestions = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(GuessGameExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,secretEnglish: null == secretEnglish ? _self.secretEnglish : secretEnglish // ignore: cast_nullable_to_non_nullable
as String,usefulQuestions: null == usefulQuestions ? _self._usefulQuestions : usefulQuestions // ignore: cast_nullable_to_non_nullable
as List<String>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class DetectiveExercise implements Exercise {
  const DetectiveExercise({required this.id, required this.story, required  List<Suspect> suspects, required this.answer, this.itemId, this.hint,  String? $type}): _suspects = suspects,$type = $type ?? 'detective';
  factory DetectiveExercise.fromJson(Map<String, dynamic> json) => _$DetectiveExerciseFromJson(json);

@override final  String id;
 final  String story;
 final  List<Suspect> _suspects;
 List<Suspect> get suspects {
  if (_suspects is EqualUnmodifiableListView) return _suspects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suspects);
}

/// Name of the guilty suspect.
 final  String answer;
@override final  String? itemId;
@override final  String? hint;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectiveExerciseCopyWith<DetectiveExercise> get copyWith => _$DetectiveExerciseCopyWithImpl<DetectiveExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetectiveExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectiveExercise&&(identical(other.id, id) || other.id == id)&&(identical(other.story, story) || other.story == story)&&const DeepCollectionEquality().equals(other.suspects, _suspects)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.hint, hint) || other.hint == hint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,story,const DeepCollectionEquality().hash(_suspects),answer,itemId,hint);
}

@override
String toString() {
    return 'Exercise.detective(id: $id, story: $story, suspects: $suspects, answer: $answer, itemId: $itemId, hint: $hint)';
}


}

/// @nodoc
abstract mixin class $DetectiveExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory $DetectiveExerciseCopyWith(DetectiveExercise value, $Res Function(DetectiveExercise) _then) = _$DetectiveExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String story, List<Suspect> suspects, String answer, String? itemId, String? hint
});




}
/// @nodoc
class _$DetectiveExerciseCopyWithImpl<$Res>
    implements $DetectiveExerciseCopyWith<$Res> {
  _$DetectiveExerciseCopyWithImpl(this._self, this._then);

  final DetectiveExercise _self;
  final $Res Function(DetectiveExercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? story = null,Object? suspects = null,Object? answer = null,Object? itemId = freezed,Object? hint = freezed,}) {
  return _then(DetectiveExercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as String,suspects: null == suspects ? _self._suspects : suspects // ignore: cast_nullable_to_non_nullable
as List<Suspect>,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RulePoint {

/// The word or pattern the rule is for, such as "tu".
 String get word;/// In plain words, going on from [word].
 String get rule;/// A line Pompon has already recorded.
 String get french; String get english;/// The part of [french] that shows the rule.
 String? get highlight;
/// Create a copy of RulePoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RulePointCopyWith<RulePoint> get copyWith => _$RulePointCopyWithImpl<RulePoint>(this as RulePoint, _$identity);

  /// Serializes this RulePoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RulePoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RulePoint&&(identical(other.word, _this.word) || other.word == _this.word)&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.english, _this.english) || other.english == _this.english)&&(identical(other.highlight, _this.highlight) || other.highlight == _this.highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RulePoint;
  return Object.hash(runtimeType,_this.word,_this.rule,_this.french,_this.english,_this.highlight);
}

@override
String toString() {
  final _this = this as RulePoint;
  return 'RulePoint(word: ${_this.word}, rule: ${_this.rule}, french: ${_this.french}, english: ${_this.english}, highlight: ${_this.highlight})';
}


}

/// @nodoc
abstract mixin class $RulePointCopyWith<$Res>  {
  factory $RulePointCopyWith(RulePoint value, $Res Function(RulePoint) _then) = _$RulePointCopyWithImpl;
@useResult
$Res call({
 String word, String rule, String french, String english, String? highlight
});




}
/// @nodoc
class _$RulePointCopyWithImpl<$Res>
    implements $RulePointCopyWith<$Res> {
  _$RulePointCopyWithImpl(this._self, this._then);

  final RulePoint _self;
  final $Res Function(RulePoint) _then;

/// Create a copy of RulePoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? word = null,Object? rule = null,Object? french = null,Object? english = null,Object? highlight = freezed,}) {
  return _then(RulePoint(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,highlight: freezed == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RulePoint].
extension RulePointPatterns on RulePoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RulePoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RulePoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RulePoint value)  $default,){
final _that = this;
switch (_that) {
case _RulePoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RulePoint value)?  $default,){
final _that = this;
switch (_that) {
case _RulePoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String word,  String rule,  String french,  String english,  String? highlight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RulePoint() when $default != null:
return $default(_that.word,_that.rule,_that.french,_that.english,_that.highlight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String word,  String rule,  String french,  String english,  String? highlight)  $default,) {final _that = this;
switch (_that) {
case _RulePoint():
return $default(_that.word,_that.rule,_that.french,_that.english,_that.highlight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String word,  String rule,  String french,  String english,  String? highlight)?  $default,) {final _that = this;
switch (_that) {
case _RulePoint() when $default != null:
return $default(_that.word,_that.rule,_that.french,_that.english,_that.highlight);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RulePoint implements RulePoint {
  const _RulePoint({required this.word, required this.rule, required this.french, required this.english, this.highlight});
  factory _RulePoint.fromJson(Map<String, dynamic> json) => _$RulePointFromJson(json);

/// The word or pattern the rule is for, such as "tu".
@override final  String word;
/// In plain words, going on from [word].
@override final  String rule;
/// A line Pompon has already recorded.
@override final  String french;
@override final  String english;
/// The part of [french] that shows the rule.
@override final  String? highlight;

/// Create a copy of RulePoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RulePointCopyWith<_RulePoint> get copyWith => __$RulePointCopyWithImpl<_RulePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RulePointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RulePoint&&(identical(other.word, word) || other.word == word)&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.french, french) || other.french == french)&&(identical(other.english, english) || other.english == english)&&(identical(other.highlight, highlight) || other.highlight == highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,word,rule,french,english,highlight);
}

@override
String toString() {
    return 'RulePoint(word: $word, rule: $rule, french: $french, english: $english, highlight: $highlight)';
}


}

/// @nodoc
abstract mixin class _$RulePointCopyWith<$Res> implements $RulePointCopyWith<$Res> {
  factory _$RulePointCopyWith(_RulePoint value, $Res Function(_RulePoint) _then) = __$RulePointCopyWithImpl;
@override @useResult
$Res call({
 String word, String rule, String french, String english, String? highlight
});




}
/// @nodoc
class __$RulePointCopyWithImpl<$Res>
    implements _$RulePointCopyWith<$Res> {
  __$RulePointCopyWithImpl(this._self, this._then);

  final _RulePoint _self;
  final $Res Function(_RulePoint) _then;

/// Create a copy of RulePoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? word = null,Object? rule = null,Object? french = null,Object? english = null,Object? highlight = freezed,}) {
  return _then(_RulePoint(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,highlight: freezed == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SoundOption {

 String get word; String get english;/// What Pompon says for it: the word, or a short line that has it. The
/// other options say the same line with their own word.
 String get french; String? get audio;
/// Create a copy of SoundOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoundOptionCopyWith<SoundOption> get copyWith => _$SoundOptionCopyWithImpl<SoundOption>(this as SoundOption, _$identity);

  /// Serializes this SoundOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SoundOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SoundOption&&(identical(other.word, _this.word) || other.word == _this.word)&&(identical(other.english, _this.english) || other.english == _this.english)&&(identical(other.french, _this.french) || other.french == _this.french)&&(identical(other.audio, _this.audio) || other.audio == _this.audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SoundOption;
  return Object.hash(runtimeType,_this.word,_this.english,_this.french,_this.audio);
}

@override
String toString() {
  final _this = this as SoundOption;
  return 'SoundOption(word: ${_this.word}, english: ${_this.english}, french: ${_this.french}, audio: ${_this.audio})';
}


}

/// @nodoc
abstract mixin class $SoundOptionCopyWith<$Res>  {
  factory $SoundOptionCopyWith(SoundOption value, $Res Function(SoundOption) _then) = _$SoundOptionCopyWithImpl;
@useResult
$Res call({
 String word, String english, String french, String? audio
});




}
/// @nodoc
class _$SoundOptionCopyWithImpl<$Res>
    implements $SoundOptionCopyWith<$Res> {
  _$SoundOptionCopyWithImpl(this._self, this._then);

  final SoundOption _self;
  final $Res Function(SoundOption) _then;

/// Create a copy of SoundOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? word = null,Object? english = null,Object? french = null,Object? audio = freezed,}) {
  return _then(SoundOption(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SoundOption].
extension SoundOptionPatterns on SoundOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SoundOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SoundOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SoundOption value)  $default,){
final _that = this;
switch (_that) {
case _SoundOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SoundOption value)?  $default,){
final _that = this;
switch (_that) {
case _SoundOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String word,  String english,  String french,  String? audio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SoundOption() when $default != null:
return $default(_that.word,_that.english,_that.french,_that.audio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String word,  String english,  String french,  String? audio)  $default,) {final _that = this;
switch (_that) {
case _SoundOption():
return $default(_that.word,_that.english,_that.french,_that.audio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String word,  String english,  String french,  String? audio)?  $default,) {final _that = this;
switch (_that) {
case _SoundOption() when $default != null:
return $default(_that.word,_that.english,_that.french,_that.audio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SoundOption implements SoundOption {
  const _SoundOption({required this.word, required this.english, required this.french, this.audio});
  factory _SoundOption.fromJson(Map<String, dynamic> json) => _$SoundOptionFromJson(json);

@override final  String word;
@override final  String english;
/// What Pompon says for it: the word, or a short line that has it. The
/// other options say the same line with their own word.
@override final  String french;
@override final  String? audio;

/// Create a copy of SoundOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoundOptionCopyWith<_SoundOption> get copyWith => __$SoundOptionCopyWithImpl<_SoundOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SoundOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SoundOption&&(identical(other.word, word) || other.word == word)&&(identical(other.english, english) || other.english == english)&&(identical(other.french, french) || other.french == french)&&(identical(other.audio, audio) || other.audio == audio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,word,english,french,audio);
}

@override
String toString() {
    return 'SoundOption(word: $word, english: $english, french: $french, audio: $audio)';
}


}

/// @nodoc
abstract mixin class _$SoundOptionCopyWith<$Res> implements $SoundOptionCopyWith<$Res> {
  factory _$SoundOptionCopyWith(_SoundOption value, $Res Function(_SoundOption) _then) = __$SoundOptionCopyWithImpl;
@override @useResult
$Res call({
 String word, String english, String french, String? audio
});




}
/// @nodoc
class __$SoundOptionCopyWithImpl<$Res>
    implements _$SoundOptionCopyWith<$Res> {
  __$SoundOptionCopyWithImpl(this._self, this._then);

  final _SoundOption _self;
  final $Res Function(_SoundOption) _then;

/// Create a copy of SoundOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? word = null,Object? english = null,Object? french = null,Object? audio = freezed,}) {
  return _then(_SoundOption(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,french: null == french ? _self.french : french // ignore: cast_nullable_to_non_nullable
as String,audio: freezed == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChatLine {

/// Who sent it, e.g. "Awa" or "Toi".
 String get from;/// The message. A gap is written as "___".
 String get text;/// The word for the gap. Null when the line has no gap.
 String? get answer;
/// Create a copy of ChatLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatLineCopyWith<ChatLine> get copyWith => _$ChatLineCopyWithImpl<ChatLine>(this as ChatLine, _$identity);

  /// Serializes this ChatLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatLine&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.answer, _this.answer) || other.answer == _this.answer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatLine;
  return Object.hash(runtimeType,_this.from,_this.text,_this.answer);
}

@override
String toString() {
  final _this = this as ChatLine;
  return 'ChatLine(from: ${_this.from}, text: ${_this.text}, answer: ${_this.answer})';
}


}

/// @nodoc
abstract mixin class $ChatLineCopyWith<$Res>  {
  factory $ChatLineCopyWith(ChatLine value, $Res Function(ChatLine) _then) = _$ChatLineCopyWithImpl;
@useResult
$Res call({
 String from, String text, String? answer
});




}
/// @nodoc
class _$ChatLineCopyWithImpl<$Res>
    implements $ChatLineCopyWith<$Res> {
  _$ChatLineCopyWithImpl(this._self, this._then);

  final ChatLine _self;
  final $Res Function(ChatLine) _then;

/// Create a copy of ChatLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? text = null,Object? answer = freezed,}) {
  return _then(ChatLine(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatLine].
extension ChatLinePatterns on ChatLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatLine value)  $default,){
final _that = this;
switch (_that) {
case _ChatLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatLine value)?  $default,){
final _that = this;
switch (_that) {
case _ChatLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String text,  String? answer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatLine() when $default != null:
return $default(_that.from,_that.text,_that.answer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String text,  String? answer)  $default,) {final _that = this;
switch (_that) {
case _ChatLine():
return $default(_that.from,_that.text,_that.answer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String text,  String? answer)?  $default,) {final _that = this;
switch (_that) {
case _ChatLine() when $default != null:
return $default(_that.from,_that.text,_that.answer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatLine implements ChatLine {
  const _ChatLine({required this.from, required this.text, this.answer});
  factory _ChatLine.fromJson(Map<String, dynamic> json) => _$ChatLineFromJson(json);

/// Who sent it, e.g. "Awa" or "Toi".
@override final  String from;
/// The message. A gap is written as "___".
@override final  String text;
/// The word for the gap. Null when the line has no gap.
@override final  String? answer;

/// Create a copy of ChatLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatLineCopyWith<_ChatLine> get copyWith => __$ChatLineCopyWithImpl<_ChatLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatLine&&(identical(other.from, from) || other.from == from)&&(identical(other.text, text) || other.text == text)&&(identical(other.answer, answer) || other.answer == answer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,from,text,answer);
}

@override
String toString() {
    return 'ChatLine(from: $from, text: $text, answer: $answer)';
}


}

/// @nodoc
abstract mixin class _$ChatLineCopyWith<$Res> implements $ChatLineCopyWith<$Res> {
  factory _$ChatLineCopyWith(_ChatLine value, $Res Function(_ChatLine) _then) = __$ChatLineCopyWithImpl;
@override @useResult
$Res call({
 String from, String text, String? answer
});




}
/// @nodoc
class __$ChatLineCopyWithImpl<$Res>
    implements _$ChatLineCopyWith<$Res> {
  __$ChatLineCopyWithImpl(this._self, this._then);

  final _ChatLine _self;
  final $Res Function(_ChatLine) _then;

/// Create a copy of ChatLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? text = null,Object? answer = freezed,}) {
  return _then(_ChatLine(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Suspect {

 String get name;/// French question -> French reply.
 Map<String, String> get replies;
/// Create a copy of Suspect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuspectCopyWith<Suspect> get copyWith => _$SuspectCopyWithImpl<Suspect>(this as Suspect, _$identity);

  /// Serializes this Suspect to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Suspect;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Suspect&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.replies, _this.replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Suspect;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.replies));
}

@override
String toString() {
  final _this = this as Suspect;
  return 'Suspect(name: ${_this.name}, replies: ${_this.replies})';
}


}

/// @nodoc
abstract mixin class $SuspectCopyWith<$Res>  {
  factory $SuspectCopyWith(Suspect value, $Res Function(Suspect) _then) = _$SuspectCopyWithImpl;
@useResult
$Res call({
 String name, Map<String, String> replies
});




}
/// @nodoc
class _$SuspectCopyWithImpl<$Res>
    implements $SuspectCopyWith<$Res> {
  _$SuspectCopyWithImpl(this._self, this._then);

  final Suspect _self;
  final $Res Function(Suspect) _then;

/// Create a copy of Suspect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? replies = null,}) {
  return _then(Suspect(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,replies: null == replies ? _self.replies : replies // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Suspect].
extension SuspectPatterns on Suspect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Suspect value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Suspect() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Suspect value)  $default,){
final _that = this;
switch (_that) {
case _Suspect():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Suspect value)?  $default,){
final _that = this;
switch (_that) {
case _Suspect() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  Map<String, String> replies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Suspect() when $default != null:
return $default(_that.name,_that.replies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  Map<String, String> replies)  $default,) {final _that = this;
switch (_that) {
case _Suspect():
return $default(_that.name,_that.replies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  Map<String, String> replies)?  $default,) {final _that = this;
switch (_that) {
case _Suspect() when $default != null:
return $default(_that.name,_that.replies);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Suspect implements Suspect {
  const _Suspect({required this.name, required  Map<String, String> replies}): _replies = replies;
  factory _Suspect.fromJson(Map<String, dynamic> json) => _$SuspectFromJson(json);

@override final  String name;
/// French question -> French reply.
 final  Map<String, String> _replies;
/// French question -> French reply.
@override Map<String, String> get replies {
  if (_replies is EqualUnmodifiableMapView) return _replies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_replies);
}


/// Create a copy of Suspect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuspectCopyWith<_Suspect> get copyWith => __$SuspectCopyWithImpl<_Suspect>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SuspectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Suspect&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.replies, _replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_replies));
}

@override
String toString() {
    return 'Suspect(name: $name, replies: $replies)';
}


}

/// @nodoc
abstract mixin class _$SuspectCopyWith<$Res> implements $SuspectCopyWith<$Res> {
  factory _$SuspectCopyWith(_Suspect value, $Res Function(_Suspect) _then) = __$SuspectCopyWithImpl;
@override @useResult
$Res call({
 String name, Map<String, String> replies
});




}
/// @nodoc
class __$SuspectCopyWithImpl<$Res>
    implements _$SuspectCopyWith<$Res> {
  __$SuspectCopyWithImpl(this._self, this._then);

  final _Suspect _self;
  final $Res Function(_Suspect) _then;

/// Create a copy of Suspect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? replies = null,}) {
  return _then(_Suspect(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,replies: null == replies ? _self._replies : replies // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
