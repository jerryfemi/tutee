import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/speech_bubble.dart';

/// Pompon asks at the top; the answers sit in a white sheet near the thumb.
///
/// He is as big as the space allows. When [compact], he steps aside to make
/// room for the keyboard or the feedback.
class DrillLayout extends HookWidget {
  const DrillLayout({
    super.key,
    required this.label,
    required this.question,
    required this.answers,
    required this.compact,
  });

  final String label;
  final Widget question;
  final Widget answers;
  final bool compact;

  static const _tallest = 240.0;
  static const _smallest = 72.0;
  static const _aside = 104.0;

  @override
  Widget build(BuildContext context) {
    // Moves the same Pompon between the two arrangements. A new one would
    // have to load again, and blink.
    final pomponKey = useMemoized(GlobalKey.new);
    final controller = useMemoized(PomponController.new);
    useEffect(() => controller.dispose, [controller]);

    Widget pompon(double height) => ExcludeSemantics(
      child: StandingPompon(
        key: pomponKey,
        height: height,
        controller: controller,
      ),
    );
    final bubble = SpeechBubble(label: label, child: question);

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
                      Flexible(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: _smallest,
                            maxHeight: _tallest,
                          ),
                          // The stack hides the LayoutBuilder from
                          // FillOrScroll, which can't measure one.
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: LayoutBuilder(
                                  builder: (context, box) =>
                                      Center(child: pompon(box.maxHeight)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        LessonSheet(child: answers),
      ],
    );
  }
}

/// The white sheet along the bottom of a lesson screen.
class LessonSheet extends StatelessWidget {
  const LessonSheet({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpace.phoneGutter),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      child: child,
    );
  }
}

/// Gives [child] all the height there is, and scrolls when it needs more, as
/// with large text on a small phone.
class FillOrScroll extends StatelessWidget {
  const FillOrScroll({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: box.maxHeight),
          child: IntrinsicHeight(child: child),
        ),
      ),
    );
  }
}
