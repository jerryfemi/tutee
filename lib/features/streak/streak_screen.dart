import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/confetti.dart';
import '../../core/widgets/fill_or_scroll.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/pop_in.dart';
import '../../core/widgets/size_to_space.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/week_row.dart';
import '../../domain/streak.dart';
import 'streak_flame.dart';

/// Celebrates a new day of study: the number goes up by one, then today gets
/// its tick. After a break it is calm, with no word about the days missed.
class StreakScreen extends HookWidget {
  const StreakScreen({super.key, required this.streak, required this.onDone});

  final StreakDay streak;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final calm = streak.kind == StreakKind.welcomeBack;
    final counted = useState(still || calm);
    final ticked = useState(still);
    useEffect(() {
      final timers = [
        Timer(AppMotion.streakCount, () => counted.value = true),
        Timer(AppMotion.streakTick, () => ticked.value = true),
      ];
      return () {
        for (final timer in timers) {
          timer.cancel();
        }
      };
    }, const []);

    final background = calm ? AppColors.primarySoft : AppColors.accent;
    final (french, english) = streakWords(streak);
    final number = counted.value ? streak.days : streak.days - 1;

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.dark,
      child: ColoredBox(
        color: background,
        child: Stack(
          children: [
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
                  child: FillOrScroll(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpace.phoneGutter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizeToSpace(
                            min: 180,
                            max: 344,
                            builder: (height) => PopIn(
                              child: _Hero(height: height, calm: calm),
                            ),
                          ),
                          const SizedBox(height: AppSpace.lg),
                          Semantics(
                            container: true,
                            liveRegion: true,
                            label: '${streak.days} $french $english',
                            excludeSemantics: true,
                            child: Column(
                              children: [
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: PopIn(
                                    key: ValueKey(number),
                                    child: Text(
                                      '$number',
                                      style: AppText.bigNumber,
                                    ),
                                  ),
                                ),
                                Text(
                                  french.withFrenchSpacing,
                                  style: AppText.heading2,
                                  textAlign: TextAlign.center,
                                ),
                                Text(
                                  english,
                                  style: AppText.note,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppSpace.lg),
                          WeekRow(
                            studied: [
                              for (final (i, done) in streak.week.indexed)
                                done && (i != streak.today || ticked.value),
                            ],
                          ),
                          const SizedBox(height: AppSpace.lg),
                          SquishyButton(
                            label: 'Keep going',
                            variant: calm
                                ? SquishyVariant.primary
                                : SquishyVariant.onCoral,
                            onPressed: onDone,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (streak.kind == StreakKind.milestone)
              Positioned.fill(child: Confetti(background: background)),
          ],
        ),
      ),
    );
  }
}

/// The French under the number, and what it means.
(String, String) streakWords(StreakDay streak) => switch (streak) {
  StreakDay(kind: StreakKind.first) => ('Premier jour !', 'Your first day'),
  StreakDay(kind: StreakKind.welcomeBack, :final best) => (
    'Content de te revoir !',
    'Good to see you again.${best > 1 ? ' Your best is $best days.' : ''}',
  ),
  StreakDay(days: 7) => ('Une semaine entière !', 'A whole week'),
  StreakDay(:final days) => ('jours de suite !', '$days days in a row'),
};

/// Pompon in front of his flame.
class _Hero extends StatelessWidget {
  const _Hero({required this.height, required this.calm});

  final double height;
  final bool calm;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        width: height * 20 / 21.5,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Positioned.fill(
              child: StreakFlame(
                outer: calm ? AppColors.surface : AppColors.accentSoftEdge,
                inner: calm ? AppColors.bg : AppColors.accentSoft,
              ),
            ),
            StandingPompon(
              height: height * 0.64,
              reaction: calm ? PomponReaction.wave : PomponReaction.happy,
            ),
          ],
        ),
      ),
    );
  }
}
