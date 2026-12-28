import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../text/french_text.dart';

/// Which bottom corner of a bubble points at Pompon.
enum BubbleTail { left, right }

/// What Pompon says or asks, with its tail corner towards him.
class SpeechBubble extends StatelessWidget {
  const SpeechBubble({
    super.key,
    this.label,
    this.corner,
    this.tail = BubbleTail.left,
    required this.child,
  });

  /// A short French line, and what it means unless the learner turned that
  /// off.
  SpeechBubble.line(
    String french,
    String english, {
    super.key,
    this.tail = BubbleTail.left,
  }) : label = null,
       corner = null,
       child = _Line(french, english);

  /// A short line above, such as "Pick one".
  final String? label;

  /// Something small at the other end of [label].
  final Widget? corner;
  final BubbleTail tail;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    Radius cornerOf(BubbleTail side) =>
        Radius.circular(tail == side ? AppRadius.xs : AppRadius.md);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(AppRadius.md),
          topRight: const Radius.circular(AppRadius.md),
          bottomRight: cornerOf(BubbleTail.right),
          bottomLeft: cornerOf(BubbleTail.left),
        ),
        boxShadow: AppShadows.float,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label case final label?) ...[
            SizedBox(
              width: double.infinity,
              // The corner goes under a long label.
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: AppSpace.sm,
                children: [
                  Text(
                    label,
                    style: AppText.label.copyWith(color: AppColors.primaryText),
                  ),
                  ?corner,
                ],
              ),
            ),
            const SizedBox(height: AppSpace.xs),
          ],
          child,
        ],
      ),
    );
  }
}

class _Line extends ConsumerWidget {
  const _Line(this.french, this.english);

  final String french;
  final String english;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(french.withFrenchSpacing, style: AppText.title),
        if (ref.watch(showEnglishProvider))
          Text(
            english,
            style: AppText.caption.copyWith(color: AppColors.textMuted),
          ),
      ],
    );
  }
}
