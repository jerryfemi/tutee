import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/speech_bubble.dart';

/// The soft blue top of Home: hello, the streak, and Pompon waving.
class HomeGreeting extends HookWidget {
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
    final waving = useState(true);
    useEffect(() {
      final timer = Timer(AppMotion.wave, () => waving.value = false);
      return timer.cancel;
    }, const []);

    final hello = isFirstDay ? 'Bienvenue' : 'Salut';
    final note = switch (minutesLeft) {
      _ when isFirstDay => 'Welcome! Your first lesson is ready.',
      null => 'Good to see you.',
      0 => "That's your goal for today. Bravo!",
      1 => 'Good to see you. 1 minute left today.',
      final left => 'Good to see you. $left minutes left today.',
    };
    final (french, english) = switch ((isFirstDay, hasLesson)) {
      (true, _) => ('On commence ?', 'Shall we start?'),
      (_, true) => ('On continue ?', 'Shall we carry on?'),
      (_, false) => ('On révise ?', 'Shall we review?'),
    };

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
            Row(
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
            ),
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
                ExcludeSemantics(
                  child: StandingPompon(
                    height: 150,
                    reaction: waving.value
                        ? PomponReaction.wave
                        : PomponReaction.none,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
