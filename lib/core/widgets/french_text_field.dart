import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../data/models/models.dart';
import 'squishy_button.dart';

/// A box for typing French, with the accented letters one tap away.
///
/// Autocorrect and suggestions are off: they would fix the learner's mistakes
/// before we could help with them. Set [grade] after checking.
class FrenchTextField extends HookWidget {
  const FrenchTextField({
    super.key,
    required this.controller,
    this.grade,
    this.onSubmitted,
    this.hint = 'Type in French',
  });

  final TextEditingController controller;
  final AnswerGrade? grade;
  final VoidCallback? onSubmitted;
  final String hint;

  static const _common = ['é', 'è', 'ê', 'à', 'ç', 'ù'];
  static const _rare = ['â', 'î', 'ô', 'û', 'ë', 'ï', 'œ'];

  @override
  Widget build(BuildContext context) {
    final focus = useFocusNode();
    final showRare = useState(false);
    final open = grade == null;

    void insert(String letter) {
      final value = controller.value;
      final at = value.selection.isValid
          ? value.selection
          : TextSelection.collapsed(offset: value.text.length);
      final caret = TextSelection.collapsed(offset: at.start + letter.length);
      controller.value = TextEditingValue(
        text: value.text.replaceRange(at.start, at.end, letter),
        selection: caret,
      );
      if (focus.hasFocus) return;
      focus.requestFocus();
      // Some browsers select everything on focus; put the cursor back.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) controller.selection = caret;
      });
    }

    final outline = answerOutline(grade);
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: color, width: 2),
        );

    // Keeps the keyboard open while the accent keys are tapped.
    return TextFieldTapRegion(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            focusNode: focus,
            readOnly: !open,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.done,
            style: AppText.title,
            onSubmitted: open ? (_) => onSubmitted?.call() : null,
            decoration: InputDecoration(
              hintText: hint,
              // A height of its own. Measured by the text alone, it can come
              // out 1px short, and a full screen then overflows.
              constraints: BoxConstraints.tightFor(
                height: AppSpace.phoneGutter * 2 +
                    MediaQuery.textScalerOf(context)
                        .scale(AppText.title.fontSize! * AppText.title.height!),
              ),
              enabledBorder: border(outline),
              focusedBorder: border(open ? AppColors.primary : outline),
            ),
          ),
          if (open) ...[
            const SizedBox(height: AppSpace.sm),
            Wrap(
              spacing: AppSpace.xs,
              runSpacing: AppSpace.xs,
              children: [
                for (final letter in [
                  ..._common,
                  if (showRare.value) ..._rare,
                ])
                  _LetterKey(letter, onPressed: () => insert(letter)),
                if (!showRare.value)
                  _LetterKey('…',
                      label: 'More letters',
                      onPressed: () => showRare.value = true),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// The outline around something the learner wrote or built, once checked.
Color answerOutline(AnswerGrade? grade) => switch (grade) {
      null => AppColors.border,
      AnswerGrade.correct || AnswerGrade.mostlyRight => AppColors.successStrong,
      AnswerGrade.missedAccent => AppColors.primary,
      AnswerGrade.tryAgain => AppColors.accentEdge,
    };

class _LetterKey extends StatelessWidget {
  const _LetterKey(this.letter, {required this.onPressed, this.label});

  final String letter;
  final String? label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SquishyPressable(
      onPressed: onPressed,
      face: AppColors.primarySoft,
      edgeColor: AppColors.iconButtonEdge,
      edge: 4,
      semanticLabel: label ?? letter,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: AppSpace.minTouch,
          child: Center(
            child: Text(letter,
                style: AppText.title.copyWith(color: AppColors.primaryText)),
          ),
        ),
      ),
    );
  }
}
