import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/icons/app_icons.dart';
import '../../../core/services/sound.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../../core/widgets/squishy_button.dart';
import '../../../core/widgets/stage_and_panel.dart';
import '../../../core/widgets/tag.dart';
import '../../../core/widgets/text_link.dart';
import '../../../data/models/models.dart';
import '../../../domain/course/syllable_tip.dart';
import 'lit_word.dart';
import 'part_tile.dart';
import 'use_part_by_part.dart';

/// Hear each part of a word, then all of it. They play one after the other by
/// themselves, and each can be tapped. The panel has a tip for the one that is
/// lit.
///
/// Belongs on [AppColors.primary].
class WordInParts extends HookConsumerWidget {
  const WordInParts(this.item, {super.key, required this.onSay});

  final LessonItem item;
  final VoidCallback onSay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parts = item.syllables;
    final whole = FrenchSound(item.french, asset: item.audio);
    final sounds = useMemoized(
      () => [
        for (final part in parts) FrenchSound(part.french, asset: part.audio),
        whole,
      ],
      [item],
    );
    final slowly = whole.copyWith(slow: true);
    final audio = ref.watch(audioServiceProvider);
    final row = usePartByPart(audio, sounds);

    // The last one is the whole word. It stays lit when the sound is over.
    final lit = useState(0);
    useEffect(() {
      void follow() {
        lit.value = audio.playing.value == slowly
            ? parts.length
            : row.at.value ?? lit.value;
      }

      final changes = Listenable.merge([row.at, audio.playing])
        ..addListener(follow);
      return () => changes.removeListener(follow);
    }, [row]);
    final isWhole = lit.value == parts.length;
    bool isLit(int i) => isWhole || lit.value == i;

    return StageAndPanel(
      stageAlignment: MainAxisAlignment.center,
      stage: [
        const Tag('Break it down'),
        const SizedBox(height: AppSpace.sm),
        LitWord(item.french, parts: parts, isLit: isLit),
        const SizedBox(height: AppSpace.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final (i, part) in parts.indexed) ...[
              if (i > 0) const SizedBox(width: AppSpace.sm),
              Flexible(
                child: PartTile(
                  part,
                  sound: sounds[i],
                  isLit: isLit(i),
                  isSmall: parts.length > 3,
                  onPlay: () {
                    lit.value = i;
                    row.playOnly(sounds[i]);
                  },
                  onStop: row.stop,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpace.lg),
        TextLink(
          row.at.value == null ? 'Play it all' : 'Stop',
          icon: row.at.value == null ? AppIcons.play : AppIcons.stop,
          color: AppColors.onPrimary,
          onPressed: row.at.value == null ? row.start : row.stop,
        ),
        SoundLink(
          'Slower',
          sound: slowly,
          icon: AppIcons.slower,
          color: AppColors.onPrimary,
        ),
      ],
      panel: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The button stays where it is when a tip is shorter.
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 132),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isWhole
                      ? 'All together'
                      : '“${parts[lit.value].text.trim()}”',
                  style: AppText.heading2,
                ),
                const SizedBox(height: AppSpace.sm),
                Text(
                  isWhole
                      ? 'Run the parts together, with no gap. The last one is '
                            'a little longer.'
                      : syllableTip(parts[lit.value]),
                  style: AppText.note,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpace.lg),
          SquishyButton(
            label: 'Now you say it',
            icon: AppIcons.mic,
            onPressed: onSay,
          ),
        ],
      ),
    );
  }
}
