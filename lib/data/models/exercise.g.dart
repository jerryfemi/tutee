// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WordCardExercise _$WordCardExerciseFromJson(Map<String, dynamic> json) =>
    WordCardExercise(
      id: json['id'] as String,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$WordCardExerciseToJson(WordCardExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

ShadowingExercise _$ShadowingExerciseFromJson(Map<String, dynamic> json) =>
    ShadowingExercise(
      id: json['id'] as String,
      french: json['french'] as String,
      audio: json['audio'] as String?,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$ShadowingExerciseToJson(ShadowingExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'french': instance.french,
      'audio': ?instance.audio,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

SoundCardExercise _$SoundCardExerciseFromJson(Map<String, dynamic> json) =>
    SoundCardExercise(
      id: json['id'] as String,
      title: json['title'] as String,
      french: json['french'] as String,
      steps: (json['steps'] as List<dynamic>).map((e) => e as String).toList(),
      audio: json['audio'] as String?,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$SoundCardExerciseToJson(SoundCardExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'french': instance.french,
      'steps': instance.steps,
      'audio': ?instance.audio,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

ListenAndChooseExercise _$ListenAndChooseExerciseFromJson(
  Map<String, dynamic> json,
) => ListenAndChooseExercise(
  id: json['id'] as String,
  prompt: json['prompt'] as String,
  answer: json['answer'] as String,
  options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
  french: json['french'] as String?,
  audio: json['audio'] as String?,
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$ListenAndChooseExerciseToJson(
  ListenAndChooseExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'prompt': instance.prompt,
  'answer': instance.answer,
  'options': instance.options,
  'french': ?instance.french,
  'audio': ?instance.audio,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

SpeedRoundExercise _$SpeedRoundExerciseFromJson(Map<String, dynamic> json) =>
    SpeedRoundExercise(
      id: json['id'] as String,
      pairs: Map<String, String>.from(json['pairs'] as Map),
      secondsPerWord: (json['secondsPerWord'] as num?)?.toInt() ?? 3,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$SpeedRoundExerciseToJson(SpeedRoundExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pairs': instance.pairs,
      'secondsPerWord': instance.secondsPerWord,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

SoundAlikeExercise _$SoundAlikeExerciseFromJson(Map<String, dynamic> json) =>
    SoundAlikeExercise(
      id: json['id'] as String,
      answer: json['answer'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => SoundOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$SoundAlikeExerciseToJson(SoundAlikeExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'answer': instance.answer,
      'options': instance.options.map((e) => e.toJson()).toList(),
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

DictationExercise _$DictationExerciseFromJson(Map<String, dynamic> json) =>
    DictationExercise(
      id: json['id'] as String,
      answer: json['answer'] as String,
      audio: json['audio'] as String?,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$DictationExerciseToJson(DictationExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'answer': instance.answer,
      'audio': ?instance.audio,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

OddOneOutExercise _$OddOneOutExerciseFromJson(Map<String, dynamic> json) =>
    OddOneOutExercise(
      id: json['id'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      answer: json['answer'] as String,
      why: json['why'] as String?,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$OddOneOutExerciseToJson(OddOneOutExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'options': instance.options,
      'answer': instance.answer,
      'why': ?instance.why,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

MultipleChoiceExercise _$MultipleChoiceExerciseFromJson(
  Map<String, dynamic> json,
) => MultipleChoiceExercise(
  id: json['id'] as String,
  prompt: json['prompt'] as String,
  answer: json['answer'] as String,
  options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$MultipleChoiceExerciseToJson(
  MultipleChoiceExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'prompt': instance.prompt,
  'answer': instance.answer,
  'options': instance.options,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

MatchExercise _$MatchExerciseFromJson(Map<String, dynamic> json) =>
    MatchExercise(
      id: json['id'] as String,
      prompt: json['prompt'] as String,
      pairs: Map<String, String>.from(json['pairs'] as Map),
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$MatchExerciseToJson(MatchExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'prompt': instance.prompt,
      'pairs': instance.pairs,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

QuestionForAnswerExercise _$QuestionForAnswerExerciseFromJson(
  Map<String, dynamic> json,
) => QuestionForAnswerExercise(
  id: json['id'] as String,
  reply: json['reply'] as String,
  answer: json['answer'] as String,
  options:
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$QuestionForAnswerExerciseToJson(
  QuestionForAnswerExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'reply': instance.reply,
  'answer': instance.answer,
  'options': instance.options,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

FillGapExercise _$FillGapExerciseFromJson(Map<String, dynamic> json) =>
    FillGapExercise(
      id: json['id'] as String,
      prompt: json['prompt'] as String,
      answer: json['answer'] as String,
      options:
          (json['options'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$FillGapExerciseToJson(FillGapExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'prompt': instance.prompt,
      'answer': instance.answer,
      'options': instance.options,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

BuildSentenceExercise _$BuildSentenceExerciseFromJson(
  Map<String, dynamic> json,
) => BuildSentenceExercise(
  id: json['id'] as String,
  english: json['english'] as String,
  tiles: (json['tiles'] as List<dynamic>).map((e) => e as String).toList(),
  answer: json['answer'] as String,
  alsoCorrect:
      (json['alsoCorrect'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$BuildSentenceExerciseToJson(
  BuildSentenceExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'english': instance.english,
  'tiles': instance.tiles,
  'answer': instance.answer,
  'alsoCorrect': instance.alsoCorrect,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

RegisterSortExercise _$RegisterSortExerciseFromJson(
  Map<String, dynamic> json,
) => RegisterSortExercise(
  id: json['id'] as String,
  english: json['english'] as String,
  casualToFormal: (json['casualToFormal'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$RegisterSortExerciseToJson(
  RegisterSortExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'english': instance.english,
  'casualToFormal': instance.casualToFormal,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

FixTheMistakeExercise _$FixTheMistakeExerciseFromJson(
  Map<String, dynamic> json,
) => FixTheMistakeExercise(
  id: json['id'] as String,
  wrong: json['wrong'] as String,
  answer: json['answer'] as String,
  why: json['why'] as String,
  options:
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  alsoCorrect:
      (json['alsoCorrect'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$FixTheMistakeExerciseToJson(
  FixTheMistakeExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'wrong': instance.wrong,
  'answer': instance.answer,
  'why': instance.why,
  'options': instance.options,
  'alsoCorrect': instance.alsoCorrect,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

TransformExercise _$TransformExerciseFromJson(Map<String, dynamic> json) =>
    TransformExercise(
      id: json['id'] as String,
      instruction: json['instruction'] as String,
      prompt: json['prompt'] as String,
      answer: json['answer'] as String,
      alsoCorrect:
          (json['alsoCorrect'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$TransformExerciseToJson(TransformExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instruction': instance.instruction,
      'prompt': instance.prompt,
      'answer': instance.answer,
      'alsoCorrect': instance.alsoCorrect,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

TranslateExercise _$TranslateExerciseFromJson(Map<String, dynamic> json) =>
    TranslateExercise(
      id: json['id'] as String,
      english: json['english'] as String,
      answer: json['answer'] as String,
      alsoCorrect:
          (json['alsoCorrect'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      tiles:
          (json['tiles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$TranslateExerciseToJson(TranslateExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'english': instance.english,
      'answer': instance.answer,
      'alsoCorrect': instance.alsoCorrect,
      'tiles': instance.tiles,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

RuleCardExercise _$RuleCardExerciseFromJson(
  Map<String, dynamic> json,
) => RuleCardExercise(
  id: json['id'] as String,
  title: json['title'] as String,
  question: json['question'] as String,
  answer: json['answer'] as String,
  options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
  points: (json['points'] as List<dynamic>)
      .map((e) => RulePoint.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
  drills:
      (json['drills'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$RuleCardExerciseToJson(RuleCardExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'question': instance.question,
      'answer': instance.answer,
      'options': instance.options,
      'points': instance.points.map((e) => e.toJson()).toList(),
      'note': ?instance.note,
      'drills': instance.drills,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

RepeatAfterMeExercise _$RepeatAfterMeExerciseFromJson(
  Map<String, dynamic> json,
) => RepeatAfterMeExercise(
  id: json['id'] as String,
  prompt: json['prompt'] as String,
  answer: json['answer'] as String,
  audio: json['audio'] as String?,
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$RepeatAfterMeExerciseToJson(
  RepeatAfterMeExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'prompt': instance.prompt,
  'answer': instance.answer,
  'audio': ?instance.audio,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

SayItExercise _$SayItExerciseFromJson(Map<String, dynamic> json) =>
    SayItExercise(
      id: json['id'] as String,
      english: json['english'] as String,
      answer: json['answer'] as String,
      alsoCorrect:
          (json['alsoCorrect'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$SayItExerciseToJson(SayItExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'english': instance.english,
      'answer': instance.answer,
      'alsoCorrect': instance.alsoCorrect,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

IntonationExercise _$IntonationExerciseFromJson(Map<String, dynamic> json) =>
    IntonationExercise(
      id: json['id'] as String,
      statement: json['statement'] as String,
      question: json['question'] as String,
      audio: json['audio'] as String?,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$IntonationExerciseToJson(IntonationExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'statement': instance.statement,
      'question': instance.question,
      'audio': ?instance.audio,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

AnswerPomponExercise _$AnswerPomponExerciseFromJson(
  Map<String, dynamic> json,
) => AnswerPomponExercise(
  id: json['id'] as String,
  question: json['question'] as String,
  english: json['english'] as String,
  sampleAnswers:
      (json['sampleAnswers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  audio: json['audio'] as String?,
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$AnswerPomponExerciseToJson(
  AnswerPomponExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'english': instance.english,
  'sampleAnswers': instance.sampleAnswers,
  'audio': ?instance.audio,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

InterviewPomponExercise _$InterviewPomponExerciseFromJson(
  Map<String, dynamic> json,
) => InterviewPomponExercise(
  id: json['id'] as String,
  goal: json['goal'] as String,
  mustUse: (json['mustUse'] as List<dynamic>).map((e) => e as String).toList(),
  questionCount: (json['questionCount'] as num?)?.toInt() ?? 3,
  itemId: json['itemId'] as String?,
  hint: json['hint'] as String?,
  $type: json['type'] as String?,
);

Map<String, dynamic> _$InterviewPomponExerciseToJson(
  InterviewPomponExercise instance,
) => <String, dynamic>{
  'id': instance.id,
  'goal': instance.goal,
  'mustUse': instance.mustUse,
  'questionCount': instance.questionCount,
  'itemId': ?instance.itemId,
  'hint': ?instance.hint,
  'type': instance.$type,
};

ChatFillExercise _$ChatFillExerciseFromJson(Map<String, dynamic> json) =>
    ChatFillExercise(
      id: json['id'] as String,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => ChatLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      options:
          (json['options'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$ChatFillExerciseToJson(ChatFillExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
      'options': instance.options,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

GuessGameExercise _$GuessGameExerciseFromJson(Map<String, dynamic> json) =>
    GuessGameExercise(
      id: json['id'] as String,
      secret: json['secret'] as String,
      secretEnglish: json['secretEnglish'] as String,
      usefulQuestions:
          (json['usefulQuestions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$GuessGameExerciseToJson(GuessGameExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'secret': instance.secret,
      'secretEnglish': instance.secretEnglish,
      'usefulQuestions': instance.usefulQuestions,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

DetectiveExercise _$DetectiveExerciseFromJson(Map<String, dynamic> json) =>
    DetectiveExercise(
      id: json['id'] as String,
      story: json['story'] as String,
      suspects: (json['suspects'] as List<dynamic>)
          .map((e) => Suspect.fromJson(e as Map<String, dynamic>))
          .toList(),
      answer: json['answer'] as String,
      itemId: json['itemId'] as String?,
      hint: json['hint'] as String?,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$DetectiveExerciseToJson(DetectiveExercise instance) =>
    <String, dynamic>{
      'id': instance.id,
      'story': instance.story,
      'suspects': instance.suspects.map((e) => e.toJson()).toList(),
      'answer': instance.answer,
      'itemId': ?instance.itemId,
      'hint': ?instance.hint,
      'type': instance.$type,
    };

_RulePoint _$RulePointFromJson(Map<String, dynamic> json) => _RulePoint(
  word: json['word'] as String,
  rule: json['rule'] as String,
  french: json['french'] as String,
  english: json['english'] as String,
  highlight: json['highlight'] as String?,
);

Map<String, dynamic> _$RulePointToJson(_RulePoint instance) =>
    <String, dynamic>{
      'word': instance.word,
      'rule': instance.rule,
      'french': instance.french,
      'english': instance.english,
      'highlight': ?instance.highlight,
    };

_SoundOption _$SoundOptionFromJson(Map<String, dynamic> json) => _SoundOption(
  word: json['word'] as String,
  english: json['english'] as String,
  french: json['french'] as String,
  audio: json['audio'] as String?,
);

Map<String, dynamic> _$SoundOptionToJson(_SoundOption instance) =>
    <String, dynamic>{
      'word': instance.word,
      'english': instance.english,
      'french': instance.french,
      'audio': ?instance.audio,
    };

_ChatLine _$ChatLineFromJson(Map<String, dynamic> json) => _ChatLine(
  from: json['from'] as String,
  text: json['text'] as String,
  answer: json['answer'] as String?,
);

Map<String, dynamic> _$ChatLineToJson(_ChatLine instance) => <String, dynamic>{
  'from': instance.from,
  'text': instance.text,
  'answer': ?instance.answer,
};

_Suspect _$SuspectFromJson(Map<String, dynamic> json) => _Suspect(
  name: json['name'] as String,
  replies: Map<String, String>.from(json['replies'] as Map),
);

Map<String, dynamic> _$SuspectToJson(_Suspect instance) => <String, dynamic>{
  'name': instance.name,
  'replies': instance.replies,
};
