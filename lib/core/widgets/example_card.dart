import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme.dart';
import '../icons/app_icons.dart';
import '../lip_sync/use_lip_sync.dart';
import '../services/sound.dart';
import '../text/french_text.dart';
import 'pompon/standing_pompon.dart';
import 'pompon/use_pompon_controller.dart';
import 'speaker_button.dart';

/// Pompon using a word in a sentence.
class ExampleCard extends HookConsumerWidget {
  const ExampleCard({
    super.key,
    required this.french,
    required this.audio,
    required this.english,
  });

  final String french;

  /// His recording of [french]. Without one, the device's voice says it.
  final String? audio;
  final String? english;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pompon = usePomponController();
    useLipSync(pompon, ref.watch(audioServiceProvider).speaking);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          ExcludeSemantics(
            child: StandingPompon(height: 46, controller: pompon),
          ),
          const SizedBox(width: AppSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(french.withFrenchSpacing, style: AppText.title),
                if (english case final english?
                    when ref.watch(showEnglishProvider))
                  Text(
                    english,
                    style: AppText.caption.copyWith(color: AppColors.textMuted),
                  ),
              ],
            ),
          ),
          SpeakerButton(
            Sound.french(french, asset: audio),
            label: 'Hear the example',
            icon: AppIcons.playCircle,
            size: 28,
            color: AppColors.primaryText,
          ),
        ],
      ),
    );
  }
}
