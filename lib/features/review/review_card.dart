import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/services/sound.dart';
import '../../core/text/french_text.dart';
import '../../core/widgets/example_card.dart';
import '../../core/widgets/motion/arrive.dart';
import '../../core/widgets/speaker_button.dart';
import '../../data/models/models.dart';

/// The word on a white card. Its meaning shows once [open].
class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.card,
    required this.item,
    required this.open,
  });

  final VocabCard card;

  /// Where the word was taught. Null when that lesson changed since.
  final LessonItem? item;
  final bool open;

  @override
  Widget build(BuildContext context) {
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
              'What does it mean?',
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
          if (open)
            Arrive(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _answer(),
              ),
            )
          else
            ..._prompt(),
        ],
      ),
    );
  }

  List<Widget> _prompt() => [
    const SizedBox(height: AppSpace.lg),
    Center(
      child: ListenButton(
        Sound.french(card.french, asset: card.audio),
        size: 72,
      ),
    ),
    const SizedBox(height: AppSpace.lg),
    Text(
      'Say it out loud first',
      style: AppText.caption.copyWith(color: AppColors.textMuted),
      textAlign: TextAlign.center,
    ),
  ];

  List<Widget> _answer() => [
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
