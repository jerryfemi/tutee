import 'package:flutter/material.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import '../../domain/today_plan.dart';

/// One step of today's plan. It turns mint once it is done.
class PlanRow extends StatelessWidget {
  const PlanRow(this.step, {super.key, required this.onTap});

  final PlanStep step;

  /// Null when there is nowhere to go for it.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final PlanStep(:task, :done, :count) = step;
    final (icon, title, note) = switch (task) {
      PlanTask.firstWord => (
        AppIcons.mic,
        'Say your first word',
        'In lesson 1, with Pompon',
      ),
      PlanTask.startStreak => (
        AppIcons.streak,
        'Start your streak',
        'Finish one lesson today',
      ),
      PlanTask.review when done => (
        AppIcons.cards,
        'Review your words',
        'All fresh for now',
      ),
      PlanTask.review => (
        AppIcons.cards,
        'Review $count ${count == 1 ? 'word' : 'words'}',
        'So they stick',
      ),
      PlanTask.lesson when done => (
        AppIcons.streak,
        'Finish a lesson',
        'Done for today',
      ),
      PlanTask.lesson => (
        AppIcons.streak,
        'Finish a lesson',
        count == 0 ? 'Starts a new streak' : 'Keeps your streak going',
      ),
    };

    return RowTile(
      leading: done ? const RowBadge.done() : RowBadge(icon),
      title: title,
      note: note,
      tone: done ? RowTone.done : RowTone.plain,
      onTap: done ? null : onTap,
    );
  }
}
