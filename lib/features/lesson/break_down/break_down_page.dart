import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/widgets/page_top.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../data/models/models.dart';
import '../drills/speaking/speaking_drill.dart';
import 'word_in_parts.dart';

/// A new word part by part, and then the learner says it. Goes back to the
/// word: it is an extra, so it has no score and no place in the lesson.
class BreakDownPage extends HookWidget {
  const BreakDownPage(this.item, {super.key});

  final LessonItem item;

  @override
  Widget build(BuildContext context) {
    final saying = useState(false);
    void close() => Navigator.pop(context);

    return AnnotatedRegion(
      value: saying.value
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: saying.value
            ? AppColors.primarySoft
            : AppColors.primary,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SafeArea(
              bottom: false,
              child: PageTop(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SquishyIconButton(
                    icon: AppIcons.close,
                    label: 'Back to the word',
                    size: AppSpace.minTouch,
                    onPressed: close,
                  ),
                ),
              ),
            ),
            Expanded(
              // The top is under the status bar already.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: saying.value
                    ? SpeakingDrill(
                        exercise: Exercise.repeatAfterMe(
                          id: item.id,
                          prompt: 'Listen, then say it.',
                          answer: item.french,
                          audio: item.audio,
                          itemId: item.id,
                        ),
                        item: item,
                        onDone: close,
                        onSkip: close,
                      )
                    : WordInParts(item, onSay: () => saying.value = true),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
