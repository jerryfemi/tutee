import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';

/// The lesson player's own pieces: the progress bar and the quit question.
class LessonPiecesDemo extends HookWidget {
  const LessonPiecesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final step = useState(1);

    return Column(
      children: [
        LessonProgressBar(step.value / 4),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(
          label: 'Fill the bar',
          onPressed: () => step.value = (step.value + 1) % 5,
        ),
        const SizedBox(height: AppSpace.md),
        SquishyButton(
          label: 'Ask before leaving',
          variant: SquishyVariant.soft,
          onPressed: () => showConfirmDialog(
            context,
            title: 'Leave the lesson?',
            message: 'Your place is saved.',
            stayLabel: 'Keep going',
            confirmLabel: 'Leave',
          ),
        ),
      ],
    );
  }
}
