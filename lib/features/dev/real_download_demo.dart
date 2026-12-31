import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/audio_files_providers.dart';
import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/services/sound.dart';
import '../../core/widgets/lesson_progress_bar.dart';
import '../../core/widgets/speaker_button.dart';
import '../../core/widgets/squishy_button.dart';

/// Downloads A1's first unit from the web version, to try the real thing on a
/// phone. The app itself never does this: A1 comes with it.
class RealDownloadDemo extends HookConsumerWidget {
  const RealDownloadDemo({super.key});

  static const _unit = 'a1/u01';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = useState<double?>(null);
    final result = useState('');
    final file = useState<String?>(null);
    if (kIsWeb) return const Text('Only on a phone.');

    Future<void> download() async {
      progress.value = 0;
      file.value = null;
      final time = Stopwatch()..start();
      try {
        final downloads = await ref.read(audioDownloadsProvider.future);
        await downloads.delete(_unit);
        final bytes = await downloads.missingBytes(_unit);
        await for (final value in downloads.download(_unit)) {
          if (!context.mounted) return;
          progress.value = value;
        }
        if (!context.mounted) return;
        final size = (bytes / 1000000).toStringAsFixed(1);
        final seconds = (time.elapsedMilliseconds / 1000).toStringAsFixed(1);
        result.value = '$size MB in $seconds seconds';
        file.value = downloads.fileOf(_unit, 'bonjour.mp3').path;
      } catch (e) {
        if (!context.mounted) return;
        result.value = '$e'; // only testers see this page
      }
      progress.value = null;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        SquishyButton(
          label: 'Download Unit 1 for real',
          icon: AppIcons.download,
          onPressed: progress.value == null ? download : null,
        ),
        if (progress.value case final value?)
          LessonProgressBar(value: value, label: 'Download'),
        if (result.value.isNotEmpty) Text(result.value, style: AppText.body),
        if (file.value case final path?)
          SoundLink(
            'Hear the download',
            sound: Sound.recording(path),
            icon: AppIcons.listen,
          ),
      ],
    );
  }
}
