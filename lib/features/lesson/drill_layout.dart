import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/lip_sync/use_lip_sync.dart';
import '../../core/widgets/motion/arrive.dart';
import '../../core/widgets/motion/flight.dart';
import '../../core/widgets/motion/hop.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/pompon/use_pompon_controller.dart';
import '../../core/widgets/size_to_space.dart';
import '../../core/widgets/speech_bubble.dart';
import '../../core/widgets/stage_and_panel.dart';
import 'drill_tag.dart';

/// Pompon asks; the answers sit in a white panel near the thumb, or beside him
/// on a wide screen.
///
/// He is as big as the space allows. When [compact], he steps aside to make
/// room for the keyboard or the feedback above the panel.
class DrillLayout extends HookConsumerWidget {
  const DrillLayout({
    super.key,
    this.turn = 0,
    required this.label,
    this.tag,
    required this.question,
    required this.answers,
    required this.compact,
    this.reaction = PomponReaction.none,
    this.feedback,
  });

  /// A new one brings in its question. Pompon stays.
  final int turn;
  final String label;

  /// What a practice is about. Lessons have none.
  final DrillTag? tag;
  final Widget question;
  final Widget answers;
  final bool compact;

  /// How Pompon feels about it. He hops when he is happy.
  final PomponReaction reaction;

  /// How the answer went, once there is one.
  final Widget? feedback;

  static const _smallest = 72.0;
  static const _aside = 104.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aside = compact && !ScreenSize.fitsTwoHalves(context);
    // Moves the same Pompon between the two arrangements. A new one would
    // have to load again, and blink.
    final pomponKey = useMemoized(GlobalKey.new);
    final bubbleKey = useMemoized(GlobalKey.new, [turn]);
    final controller = usePomponController();
    useLipSync(controller, ref.watch(audioServiceProvider).speaking);
    useEffect(() {
      controller.reaction = reaction;
      return null;
    }, [reaction]);

    Widget pompon(double height) => ExcludeSemantics(
      child: Flight(
        key: pomponKey,
        id: #pompon,
        resizes: true,
        child: Hop(
          when: reaction == PomponReaction.happy,
          // Once he and the answer are in their places.
          delay: AppMotion.fly,
          child: StandingPompon(height: height, controller: controller),
        ),
      ),
    );
    final bubble = Flight(
      key: bubbleKey,
      id: (#bubble, turn),
      child: Arrive.next(
        child: SpeechBubble(label: label, corner: tag, child: question),
      ),
    );

    return StageAndPanel(
      stage: aside
          ? [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  pompon(_aside),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpace.xxxl),
                      child: bubble,
                    ),
                  ),
                ],
              ),
            ]
          : [
              bubble,
              const SizedBox(height: AppSpace.xl),
              SizeToSpace(
                min: _smallest,
                max: ScreenSize.of(context).tallestPompon,
                builder: pompon,
              ),
            ],
      panel: answers,
      feedback: feedback,
    );
  }
}
