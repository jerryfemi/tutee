import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/option_tile.dart';
import '../../core/widgets/squishy_button.dart';

/// The days of the week to be reminded on. The last one can't be taken away:
/// that is what the switch is for.
class DayPicker extends StatelessWidget {
  const DayPicker({super.key, required this.days, required this.onChanged});

  /// From 1 for Monday to 7 for Sunday.
  final Set<int> days;
  final ValueChanged<Set<int>> onChanged;

  static const _names = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  Widget build(BuildContext context) {
    void toggle(int day) {
      final changed = {...days};
      if (!changed.remove(day)) changed.add(day);
      if (changed.isNotEmpty) onChanged(changed);
    }

    return Row(
      spacing: AppSpace.xs,
      children: [
        for (final (i, name) in _names.indexed)
          Expanded(
            child: _Day(
              name,
              selected: days.contains(i + 1),
              onPressed: () => toggle(i + 1),
            ),
          ),
      ],
    );
  }
}

class _Day extends StatelessWidget {
  const _Day(this.name, {required this.selected, required this.onPressed});

  final String name;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final state = selected ? OptionTileState.selected : OptionTileState.idle;
    return SquishyPressable(
      onPressed: onPressed,
      face: selected ? AppColors.primary : AppColors.surface,
      edgeColor: selected ? AppColors.primaryEdge : AppColors.iconButtonEdge,
      edge: 4,
      semanticLabel: state.spoken(name),
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: ExcludeSemantics(
        child: SizedBox(
          height: AppSpace.minTouch,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                name.substring(0, 1),
                style: AppText.label.copyWith(
                  color: selected ? AppColors.onPrimary : AppColors.textMuted,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
