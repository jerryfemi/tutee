import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/feedback_panel.dart';
import '../../core/widgets/option_tile.dart';
import '../../core/widgets/word_pick_tile.dart';
import '../../data/models/models.dart';
import '../lesson/drills/build_answers.dart';
import '../lesson/drills/fix_answers.dart';
import '../lesson/drills/typed_answers.dart';

/// The answer pieces and the drills made from them, to try on the test bench.
class AnswerPiecesDemo extends StatelessWidget {
  const AnswerPiecesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const OptionTile('Selected', state: OptionTileState.selected),
        const SizedBox(height: AppSpace.md),
        const OptionTile('Matched', state: OptionTileState.matched),
        const SizedBox(height: AppSpace.md),
        const _GridTiles(),
        const SizedBox(height: AppSpace.xl),
        const _PickDemo(),
        const SizedBox(height: AppSpace.xxl),
        _DrillDemo(
          'Type "It\'s going well." (then try it without the ç)',
          answer: _type.answer,
          drill: (onAnswer) =>
              TypedAnswers(exercise: _type, onAnswer: onAnswer),
        ),
        const SizedBox(height: AppSpace.xxl),
        _DrillDemo(
          'Fix the sentence',
          answer: _fix.answer,
          drill: (onAnswer) => FixAnswers(exercise: _fix, onAnswer: onAnswer),
        ),
        const SizedBox(height: AppSpace.xxl),
        _DrillDemo(
          'Build "Where do you live?"',
          answer: _build.answer,
          drill: (onAnswer) => BuildAnswers(
            exercise: _build,
            tiles: _build.tiles,
            onAnswer: onAnswer,
          ),
        ),
      ],
    );
  }
}

/// Tapping checks straight away.
class _PickDemo extends HookWidget {
  const _PickDemo();

  static const _options = ['Bonjour', 'Merci', 'Salut'];
  static const _drill = Exercise.multipleChoice(
    id: 'demo-pick',
    prompt: 'How do you say "thank you"?',
    answer: 'Merci',
    options: _options,
  );

  @override
  Widget build(BuildContext context) {
    final picked = useState<String?>(null);

    OptionTileState stateOf(String option) {
      if (picked.value == null) return OptionTileState.idle;
      if (option == 'Merci') return OptionTileState.correct;
      if (option == picked.value) return OptionTileState.retry;
      return OptionTileState.idle;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('How do you say "thank you"?', style: AppText.title),
        const SizedBox(height: AppSpace.md),
        for (final option in _options) ...[
          OptionTile(
            option,
            state: stateOf(option),
            onPressed:
                picked.value == null ? () => picked.value = option : null,
          ),
          const SizedBox(height: AppSpace.md),
        ],
        if (picked.value case final answer?)
          _Result(
            grade: _drill.grade(answer),
            answer: 'Merci',
            onReset: () => picked.value = null,
          ),
      ],
    );
  }
}

/// A real drill from a lesson, with a way to do it again.
class _DrillDemo extends HookWidget {
  const _DrillDemo(this.title, {required this.answer, required this.drill});

  final String title;
  final String answer;
  final Widget Function(ValueChanged<AnswerGrade> onAnswer) drill;

  @override
  Widget build(BuildContext context) {
    final grade = useState<AnswerGrade?>(null);
    final turn = useState(0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: AppText.title),
        const SizedBox(height: AppSpace.md),
        KeyedSubtree(
          key: ValueKey(turn.value),
          child: drill((result) => grade.value = result),
        ),
        if (grade.value case final result?) ...[
          const SizedBox(height: AppSpace.lg),
          _Result(
            grade: result,
            answer: answer,
            onReset: () {
              grade.value = null;
              turn.value++;
            },
          ),
        ],
      ],
    );
  }
}

const _type = TranslateExercise(
  id: 'demo-type',
  english: "It's going well.",
  answer: 'Ça va bien.',
);

const _build = BuildSentenceExercise(
  id: 'demo-build',
  english: 'Where do you live?',
  tiles: ['habites', 'où', 'tu', '?'],
  answer: 'Où tu habites ?',
  alsoCorrect: ['Tu habites où ?'],
);

const _fix = FixTheMistakeExercise(
  id: 'demo-fix',
  wrong: 'Bon journée !',
  answer: 'Bonne journée !',
  why: 'Journée is a feminine word, so bon becomes bonne.',
  options: ['Bonne', 'Bien', 'Bons', 'Beau'],
);

class _Result extends StatelessWidget {
  const _Result({
    required this.grade,
    required this.answer,
    required this.onReset,
  });

  final AnswerGrade grade;
  final String answer;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return FeedbackPanel(
      grade: grade,
      answer: answer,
      nextLabel: 'Reset',
      onNext: onReset,
    );
  }
}

class _GridTiles extends StatelessWidget {
  const _GridTiles();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: WordPickTile(
            'Oui',
            audio: 'assets/audio/a1/u03/oui.mp3',
            onPressed: () {},
          ),
        ),
        const SizedBox(width: AppSpace.md),
        Expanded(
          child: WordPickTile(
            'Non',
            state: OptionTileState.correct,
            onPressed: null,
          ),
        ),
      ],
    );
  }
}
