import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/example_card.dart';
import '../../core/widgets/motion/arrive.dart';
import '../../data/models/models.dart';

/// The word on a white card. Until the learner has [picked] a meaning it holds
/// a [question]; then it shows the answer and how they did.
class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.card,
    required this.item,
    this.picked,
    required this.label,
    required this.question,
  });

  final VocabCard card;

  /// Where the word was taught. Null when that lesson changed since.
  final LessonItem? item;

  /// The meaning the learner chose. Null while they haven't.
  final String? picked;

  /// What to do now, above the word.
  final String label;
  final Widget question;

  @override
  Widget build(BuildContext context) {
    final open = picked != null;
    return Container(
      constraints: const BoxConstraints(minHeight: 420),
      padding: const EdgeInsets.all(AppSpace.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.float,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!open) ...[
            Text(
              label,
              style: AppText.label.copyWith(color: AppColors.primaryText),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpace.sm),
          ],
          Text.rich(
            TextSpan(
              text: card.french.withFrenchSpacing,
              locale: const Locale('fr', 'FR'),
            ),
            style: AppText.heading1,
            textAlign: TextAlign.center,
          ),
          if (picked case final picked?)
            Arrive(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _answer(picked),
              ),
            )
          else ...[
            const SizedBox(height: AppSpace.lg),
            question,
          ],
        ],
      ),
    );
  }

  List<Widget> _answer(String picked) => [
    if (item?.pronunciation case final guide?)
      Text(
        guide,
        style: AppText.note.copyWith(color: AppColors.textMuted),
        textAlign: TextAlign.center,
      ),
    const SizedBox(height: AppSpace.md),
    Text(
      card.english,
      style: AppText.heading2.copyWith(color: AppColors.primaryText),
      textAlign: TextAlign.center,
    ),
    const SizedBox(height: AppSpace.md),
    _Verdict(picked: picked, right: picked == card.english),
    if (item?.exampleFrench case final french?) ...[
      const SizedBox(height: AppSpace.xl),
      ExampleCard(
        french: french,
        audio: item?.exampleAudio,
        english: item?.exampleEnglish,
      ),
    ],
  ];
}

/// Never that the learner was wrong, and never by colour alone.
class _Verdict extends StatelessWidget {
  const _Verdict({required this.picked, required this.right});

  final String picked;
  final bool right;

  @override
  Widget build(BuildContext context) {
    final color = right ? AppColors.successText : AppColors.accentText;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIcon(
          right ? AppIcons.done : AppIcons.replay,
          size: 20,
          color: color,
        ),
        const SizedBox(width: AppSpace.sm),
        Flexible(
          child: Text(
            right ? 'You got it!' : 'So close. You picked “$picked”.',
            style: AppText.label.copyWith(color: color),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
