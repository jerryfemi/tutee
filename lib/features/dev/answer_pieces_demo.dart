import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/feedback_panel.dart';
import '../../core/widgets/french_text_field.dart';
import '../../core/widgets/option_tile.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/word_pick_tile.dart';
import '../../core/widgets/word_tile.dart';
import '../../data/models/exercise.dart';

/// Three small drills for trying the answer pieces on the test bench. The real
/// drills come in Phase 3.
class AnswerPiecesDemo extends StatelessWidget {
  const AnswerPiecesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OptionTile('Selected', state: OptionTileState.selected),
        SizedBox(height: AppSpace.md),
        OptionTile('Matched', state: OptionTileState.matched),
        SizedBox(height: AppSpace.md),
        _GridTiles(),
        SizedBox(height: AppSpace.xl),
        _PickDemo(),
        SizedBox(height: AppSpace.xxl),
        _TypeDemo(),
        SizedBox(height: AppSpace.xxl),
        _BuildDemo(),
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

/// Typing uses a Check button.
class _TypeDemo extends HookWidget {
  const _TypeDemo();

  static const _drill = Exercise.translate(
    id: 'demo-type',
    english: "It's going well.",
    answer: 'Ça va bien.',
  );

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final typed = useValueListenable(controller).text.trim();
    final grade = useState<AnswerGrade?>(null);

    void check() {
      if (typed.isNotEmpty) grade.value = _drill.grade(typed);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Type "It\'s going well." (then try it without the ç)',
            style: AppText.title),
        const SizedBox(height: AppSpace.md),
        FrenchTextField(
          controller: controller,
          grade: grade.value,
          onSubmitted: check,
        ),
        const SizedBox(height: AppSpace.lg),
        if (grade.value case final result?)
          _Result(
            grade: result,
            answer: 'Ça va bien.',
            onReset: () {
              controller.clear();
              grade.value = null;
            },
          )
        else
          SquishyButton(
              label: 'Check', onPressed: typed.isEmpty ? null : check),
      ],
    );
  }
}

/// Tap words in order; tap a placed word to take it back.
class _BuildDemo extends HookWidget {
  const _BuildDemo();

  static const _tiles = ['habites', 'où', 'tu', '?'];
  static const _drill = Exercise.buildSentence(
    id: 'demo-build',
    english: 'Where do you live?',
    tiles: _tiles,
    answer: 'Où tu habites ?',
    alsoCorrect: ['Tu habites où ?'],
  );

  @override
  Widget build(BuildContext context) {
    final placed = useState(const <int>[]);
    final grade = useState<AnswerGrade?>(null);
    final open = grade.value == null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Build "Where do you live?"', style: AppText.title),
        const SizedBox(height: AppSpace.md),
        Container(
          constraints: const BoxConstraints(minHeight: 72),
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Wrap(
            spacing: AppSpace.sm,
            runSpacing: AppSpace.sm,
            children: [
              for (final i in placed.value)
                WordTile(
                  _tiles[i],
                  onPressed: open
                      ? () => placed.value = [
                            for (final p in placed.value)
                              if (p != i) p,
                          ]
                      : null,
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        Wrap(
          spacing: AppSpace.sm,
          runSpacing: AppSpace.sm,
          alignment: WrapAlignment.center,
          children: [
            for (final (i, word) in _tiles.indexed)
              WordTile(
                word,
                used: placed.value.contains(i),
                onPressed:
                    open ? () => placed.value = [...placed.value, i] : null,
              ),
          ],
        ),
        const SizedBox(height: AppSpace.lg),
        if (grade.value case final result?)
          _Result(
            grade: result,
            answer: 'Où tu habites ?',
            onReset: () {
              placed.value = const [];
              grade.value = null;
            },
          )
        else
          SquishyButton(
            label: 'Check',
            onPressed: placed.value.length < _tiles.length
                ? null
                : () => grade.value = _drill
                    .grade([for (final i in placed.value) _tiles[i]].join(' ')),
          ),
      ],
    );
  }
}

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
          child: WordPickTile('Oui', onPressed: () {}, onListen: () {}),
        ),
        const SizedBox(width: AppSpace.md),
        Expanded(
          child: WordPickTile(
            'Non',
            state: OptionTileState.correct,
            onPressed: null,
            onListen: () {},
          ),
        ),
      ],
    );
  }
}
