import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../core/lip_sync/use_lip_sync.dart';
import '../../core/widgets/bottom_panel.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/pompon/use_pompon_controller.dart';
import '../../core/widgets/size_to_space.dart';
import '../../core/widgets/speech_bubble.dart';
import 'drill_tag.dart';

/// Pompon asks at the top; the answers sit in a white sheet near the thumb.
///
/// He is as big as the space allows. When [compact], he steps aside to make
/// room for the keyboard or the feedback.
class DrillLayout extends HookConsumerWidget {
  const DrillLayout({
    super.key,
    required this.label,
    this.tag,
    required this.question,
    required this.answers,
    required this.compact,
    this.reaction = PomponReaction.none,
  });

  final String label;

  /// What a practice is about. Lessons have none.
  final DrillTag? tag;
  final Widget question;
  final Widget answers;
  final bool compact;

  /// How Pompon feels about it.
  final PomponReaction reaction;

  static const _tallest = 240.0;
  static const _smallest = 72.0;
  static const _aside = 104.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Moves the same Pompon between the two arrangements. A new one would
    // have to load again, and blink.
    final pomponKey = useMemoized(GlobalKey.new);
    final controller = usePomponController();
    useLipSync(controller, ref.watch(audioServiceProvider).speaking);
    useEffect(() {
      controller.reaction = reaction;
      return null;
    }, [reaction]);

    Widget pompon(double height) => ExcludeSemantics(
      child: StandingPompon(
        key: pomponKey,
        height: height,
        controller: controller,
      ),
    );
    final bubble = SpeechBubble(
      label: label,
      corner: tag,
      child: question,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.phoneGutter,
            ),
            child: compact
                ? Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        pompon(_aside),
                        const SizedBox(width: AppSpace.sm),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpace.xxxl,
                            ),
                            child: bubble,
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      bubble,
                      const SizedBox(height: AppSpace.md),
                      SizeToSpace(
                        min: _smallest,
                        max: _tallest,
                        builder: pompon,
                      ),
                    ],
                  ),
          ),
        ),
        BottomPanel(child: answers),
      ],
    );
  }
}
