import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';

/// The top of a lesson: the way out, how far along it is, and help.
class LessonHeader extends StatelessWidget {
  const LessonHeader({
    super.key,
    required this.progress,
    required this.parts,
    required this.onBlue,
    required this.onLeave,
    required this.onHint,
  });

  final double progress;
  final List<double> parts;
  final bool onBlue;
  final VoidCallback onLeave;

  /// Null when there is no hint to give.
  final VoidCallback? onHint;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.phoneGutter),
        child: Row(
          children: [
            SquishyIconButton(
              icon: AppIcons.close,
              label: 'Leave the lesson',
              size: AppSpace.minTouch,
              onPressed: onLeave,
            ),
            const SizedBox(width: AppSpace.lg),
            Expanded(
              child: LessonProgressBar(
                value: progress,
                parts: parts,
                onBlue: onBlue,
              ),
            ),
            if (onHint != null) ...[
              const SizedBox(width: AppSpace.lg),
              SquishyIconButton(
                icon: AppIcons.hint,
                label: 'Get a hint',
                size: AppSpace.minTouch,
                onPressed: onHint,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
