import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/form_page.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/page_top.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/two_halves.dart';
import '../../core/widgets/wordmark.dart';
import 'pompon_says.dart';

/// One step of getting to know the learner: how far along they are, what it is
/// about, and the way on, which stays in reach of the thumb.
///
/// With [pompon], he stands on the left of a wide screen and the rest on the
/// right.
class OnboardingLayout extends StatelessWidget {
  const OnboardingLayout({
    super.key,
    required this.part,
    this.onBack,
    this.pompon,
    required this.children,
    required this.actions,
  });

  /// Which of the [_parts] this is, from 1.
  final int part;

  /// Null on the first one.
  final VoidCallback? onBack;
  final PomponSays? pompon;
  final List<Widget> children;

  /// The main button, and sometimes a quiet one under it.
  final List<Widget> actions;

  static const _parts = 3;

  @override
  Widget build(BuildContext context) {
    final pompon = this.pompon;
    final size = ScreenSize.of(context);

    return SafeArea(
      child: Column(
        children: [
          PageTop(child: _header(context)),
          Expanded(
            child: pompon != null && ScreenSize.fitsTwoHalves(context)
                ? TwoHalves(
                    left: pompon.sized(null),
                    right: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ...children,
                          const SizedBox(height: AppSpace.xl),
                          ...actions,
                        ],
                      ),
                    ),
                  )
                : FormPage(
                    actions: actions,
                    children: [
                      if (pompon != null) ...[
                        // An upright tablet has room for more of him.
                        size == ScreenSize.phone
                            ? pompon
                            : pompon.sized(size.largestOrb),
                        const SizedBox(height: AppSpace.lg),
                      ],
                      ...children,
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) => Row(
    children: [
      if (onBack case final onBack?) ...[
        SquishyIconButton(
          icon: AppIcons.back,
          label: 'Back',
          size: AppSpace.minTouch,
          onPressed: onBack,
        ),
        const SizedBox(width: AppSpace.md),
      ] else if (ScreenSize.of(context) != ScreenSize.phone) ...[
        const Wordmark(),
        const SizedBox(width: AppSpace.xxl),
      ],
      Expanded(
        child: LessonProgressBar(
          value: part / _parts,
          label: 'Getting started',
          parts: [for (var i = 1; i <= _parts; i++) i <= part ? 1 : 0],
        ),
      ),
    ],
  );
}

/// The big line under Pompon, or beside him.
class OnboardingTitle extends StatelessWidget {
  const OnboardingTitle(this.title, {super.key, this.note});

  final String title;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final align = ScreenSize.fitsTwoHalves(context)
        ? TextAlign.start
        : TextAlign.center;
    final isDesktop = ScreenSize.of(context) == ScreenSize.desktop;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: isDesktop ? AppText.display : AppText.heading1,
            textAlign: align,
          ),
        ),
        if (note case final note?) ...[
          const SizedBox(height: AppSpace.sm),
          Text(
            note,
            style: AppText.note.copyWith(color: AppColors.textMuted),
            textAlign: align,
          ),
        ],
      ],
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
