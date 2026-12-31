import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../data/models/models.dart';
import '../services/sound.dart';
import '../text/french_text.dart';
import 'app_sheet.dart';
import 'example_card.dart';
import 'speaker_button.dart';
import 'squishy_button.dart';

/// What a word means, how it sounds, and Pompon using it.
Future<void> showWordSheet(BuildContext context, LessonItem item) =>
    showAppSheet<void>(
      context,
      builder: (context) {
        final muted = AppText.note.copyWith(color: AppColors.textMuted);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.french.withFrenchSpacing,
                        style: AppText.frenchLine,
                      ),
                      if (item.pronunciation case final guide?)
                        Text(guide, style: muted),
                    ],
                  ),
                ),
                SpeakerButton(Sound.french(item.french, asset: item.audio)),
              ],
            ),
            const SizedBox(height: AppSpace.md),
            Text(item.english, style: AppText.title),
            if (item.note case final note?) ...[
              const SizedBox(height: AppSpace.xs),
              Text(note, style: muted),
            ],
            if (item.exampleFrench case final example?) ...[
              const SizedBox(height: AppSpace.lg),
              ExampleCard(
                french: example,
                audio: item.exampleAudio,
                english: item.exampleEnglish,
              ),
            ],
            const SizedBox(height: AppSpace.lg),
            SquishyButton(
              label: 'Close',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
