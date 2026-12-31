import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import 'road_to_level.dart';
import 'waiting_page.dart';

/// Going to a new level whose first unit is still on its way.
class LevelPreparing extends StatelessWidget {
  const LevelPreparing({
    super.key,
    required this.level,
    required this.firstUnit,
    required this.progress,
    required this.onClose,
  });

  /// Such as "A2".
  final String level;

  /// The title of the unit that opens when it is ready.
  final String firstUnit;

  /// How much of that unit is downloaded, from 0 to 1.
  final double progress;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: WaitingPage(
        onBlue: true,
        picture: RoadToLevel(level: level, progress: progress),
        french: 'On prépare le niveau $level…',
        message: 'Preparing your new level.',
        detail: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpace.lg,
              vertical: AppSpace.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Text(
              'First up: $firstUnit',
              style: AppText.label.copyWith(color: AppColors.primaryText),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        onClose: onClose,
      ),
    );
  }
}
