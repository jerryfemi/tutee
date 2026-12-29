import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/text/french_text.dart';
import '../../core/text/time_text.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/speech_bubble.dart';
import 'use_hello_wave.dart';

/// The top of Home: hello and the streak. On a phone it is soft blue, with
/// Pompon waving. On a wider screen he stands in the ContinueCard.
class HomeGreeting extends StatelessWidget {
  const HomeGreeting({
    super.key,
    required this.isFirstDay,
    required this.hasLesson,
    this.name,
    this.minutesLeft,
    required this.streak,
  });

  final bool isFirstDay;
  final bool hasLesson;

  /// What Pompon calls the learner, if they told him.
  final String? name;

  /// Of the daily goal, if they set one.
  final int? minutesLeft;

  /// The pill in the corner.
  final Widget streak;

  @override
  Widget build(BuildContext context) {
    final hello = isFirstDay ? 'Bienvenue' : 'Salut';
    final note = switch (minutesLeft) {
      _ when isFirstDay => 'Welcome! Your first lesson is ready.',
      null => 'Good to see you.',
      0 => "That's your goal for today. Bravo!",
      final left => 'Good to see you. ${minutesInWords(left)} left today.',
    };
    final (french, english) = switch ((isFirstDay, hasLesson)) {
      (true, _) => ('On commence ?', 'Shall we start?'),
      (_, true) => ('On continue ?', 'Shall we carry on?'),
      (_, false) => ('On révise ?', 'Shall we review?'),
    };

    final title = Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${[hello, ?name].join(', ')} !'.withFrenchSpacing,
                style: AppText.heading2,
              ),
              Text(
                note,
                style: AppText.caption.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpace.sm),
        streak,
      ],
    );

    final size = ScreenSize.of(context);
    if (size != ScreenSize.phone) {
      return SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            size.gutter,
            AppSpace.xxl,
            size.gutter,
            AppSpace.sm,
          ),
          child: title,
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.phoneGutter),
      decoration: const BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.xl),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SizedBox(height: AppSpace.phoneGutter),
            title,
            const SizedBox(height: AppSpace.lg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpace.xxl),
                    child: SpeechBubble.line(
                      french,
                      english,
                      tail: BubbleTail.right,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpace.sm),
                const _Pompon(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Pompon extends HookWidget {
  const _Pompon();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: StandingPompon(height: 150, reaction: useHelloWave()),
  );
}
