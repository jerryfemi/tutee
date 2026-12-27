import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/squishy_button.dart';

/// One question while getting to know the learner: how far along they are,
/// what is asked, and the way on, which stays in reach of the thumb.
class OnboardingLayout extends StatelessWidget {
  const OnboardingLayout({
    super.key,
    required this.part,
    this.onBack,
    required this.children,
    required this.actions,
  });

  /// Which of the [_parts] this is, from 1.
  final int part;

  /// Null on the first one.
  final VoidCallback? onBack;
  final List<Widget> children;

  /// The main button, and sometimes a quiet one under it.
  final List<Widget> actions;

  static const _parts = 4;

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
                    if (onBack case final onBack?) ...[
                      SquishyIconButton(
                        icon: AppIcons.back,
                        label: 'Back',
                        size: AppSpace.minTouch,
                        onPressed: onBack,
                      ),
                      const SizedBox(width: AppSpace.md),
                    ],
                    Expanded(
                      child: LessonProgressBar(
                        value: part / _parts,
                        label: 'Getting started',
                        parts: [
                          for (var i = 1; i <= _parts; i++) i <= part ? 1 : 0,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpace.phoneGutter,
                    0,
                    AppSpace.phoneGutter,
                    AppSpace.phoneGutter,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.phoneGutter,
                  AppSpace.sm,
                  AppSpace.phoneGutter,
                  AppSpace.md,
                ),
                child: Column(children: actions),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What is asked, and a line to put the learner at ease.
class OnboardingQuestion extends StatelessWidget {
  const OnboardingQuestion(this.question, {super.key, required this.note});

  final String question;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(question, style: AppText.heading2),
          ),
          const SizedBox(height: AppSpace.xs),
          Text(note, style: AppText.note.copyWith(color: AppColors.textMuted)),
        ],
      ),
    );
  }
}
