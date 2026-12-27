import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/french_text_field.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../data/models/models.dart';

/// Type the French, then check it. For writing what you hear, translating,
/// and any drill without options to tap.
class TypedAnswers extends HookWidget {
  const TypedAnswers({
    super.key,
    required this.exercise,
    required this.onAnswer,
  });

  final Exercise exercise;
  final ValueChanged<AnswerGrade> onAnswer;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final empty = useValueListenable(controller).text.trim().isEmpty;
    final grade = useState<AnswerGrade?>(null);

    void check() {
      final typed = controller.text.trim();
      if (typed.isEmpty || grade.value != null) return;
      // Puts the keyboard away, to make room for the feedback.
      FocusManager.instance.primaryFocus?.unfocus();
      final result = exercise.grade(typed);
      grade.value = result;
      onAnswer(result);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FrenchTextField(
          controller: controller,
          grade: grade.value,
          onSubmitted: check,
        ),
        if (grade.value == null) ...[
          const SizedBox(height: AppSpace.lg),
          SquishyButton(label: 'Check', onPressed: empty ? null : check),
        ],
      ],
    );
  }
}
