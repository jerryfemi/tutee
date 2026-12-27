import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../domain/course/course_map.dart';

/// What the learner can do in real life after a level, ticked as they get
/// there.
class CanDoList extends StatelessWidget {
  const CanDoList({super.key, required this.level});

  final LevelProgress level;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.lg,
        vertical: AppSpace.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        children: [
          for (final ability in level.summary.canDo)
            _CanDoRow(ability.text, done: level.can(ability)),
        ],
      ),
    );
  }
}

class _CanDoRow extends StatelessWidget {
  const _CanDoRow(this.text, {required this.done});

  final String text;
  final bool done;

  static const _size = 26.0;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        checked: done,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpace.md),
          child: Row(
            children: [
              if (done)
                const AppIcon(
                  AppIcons.done,
                  size: _size,
                  color: AppColors.successStrong,
                )
              else
                Container(
                  width: _size,
                  height: _size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.iconButtonEdge,
                      width: 3,
                    ),
                  ),
                ),
              const SizedBox(width: AppSpace.md),
              Expanded(child: Text(text, style: AppText.note)),
            ],
          ),
        ),
      ),
    );
  }
}
