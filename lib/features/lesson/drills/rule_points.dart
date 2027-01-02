import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app/course_providers.dart';
import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/services/sound.dart';
import '../../../core/text/french_text.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../../data/models/models.dart';

/// The parts of a rule, one under the other, each with its example.
class RulePoints extends StatelessWidget {
  const RulePoints(this.points, {super.key});

  final List<RulePoint> points;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, point) in points.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpace.md),
          _Point(point),
        ],
      ],
    );
  }
}

class _Point extends ConsumerWidget {
  const _Point(this.point);

  final RulePoint point;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audio = ref.watch(recordingsProvider).value?[point.french];
    return Container(
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The rule goes under a long pattern, and beside a short word.
          Wrap(
            spacing: AppSpace.md,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                point.word.withFrenchSpacing,
                style: AppText.heading2.copyWith(color: AppColors.primaryText),
              ),
              Text(point.rule.withFrenchSpacing, style: AppText.note),
            ],
          ),
          const SizedBox(height: AppSpace.sm),
          Container(
            padding: const EdgeInsets.only(left: AppSpace.md),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppSpace.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(_marked(), style: AppText.title),
                        if (ref.watch(showEnglishProvider))
                          Text(
                            point.english,
                            style: AppText.caption.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                SpeakerButton(
                  Sound.french(point.french, asset: audio),
                  label: 'Hear the example',
                  icon: AppIcons.playCircle,
                  size: 28,
                  color: AppColors.primaryText,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// The example with the part that shows the rule picked out.
  TextSpan _marked() {
    final french = point.french.withFrenchSpacing;
    final mark = point.highlight?.withFrenchSpacing;
    // A whole word first: the "en" of "bien" isn't the word "en".
    final at = mark == null
        ? -1
        : RegExp(
                '(?<!\\p{L})${RegExp.escape(mark)}(?!\\p{L})',
                unicode: true,
              ).firstMatch(french)?.start ??
              french.indexOf(mark);
    if (at < 0) return TextSpan(text: french);
    return TextSpan(
      children: [
        TextSpan(text: french.substring(0, at)),
        TextSpan(
          text: mark,
          style: const TextStyle(
            color: AppColors.surface,
            backgroundColor: AppColors.primary,
          ),
        ),
        TextSpan(text: french.substring(at + mark!.length)),
      ],
    );
  }
}
