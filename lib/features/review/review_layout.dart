import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/fill_or_scroll.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';

/// A review: the way out and the progress on top, the card in the middle, and
/// what to press at the bottom.
class ReviewLayout extends StatelessWidget {
  const ReviewLayout({
    super.key,
    required this.progress,
    required this.onLeave,
    required this.card,
    required this.actions,
  });

  final double progress;
  final VoidCallback onLeave;
  final Widget card;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpace.phoneGutter),
                child: Row(
                  children: [
                    SquishyIconButton(
                      icon: AppIcons.close,
                      label: 'Stop reviewing',
                      size: AppSpace.minTouch,
                      onPressed: onLeave,
                    ),
                    const SizedBox(width: AppSpace.lg),
                    Expanded(
                      child: LessonProgressBar(
                        value: progress,
                        label: 'Review progress',
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: FillOrScroll(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpace.phoneGutter,
                      0,
                      AppSpace.phoneGutter,
                      AppSpace.phoneGutter,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: Center(child: card)),
                        const SizedBox(height: AppSpace.lg),
                        actions,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
