import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../icons/app_icons.dart';
import 'pop_in.dart';

/// Monday to Sunday, with a tick on each day studied.
class WeekRow extends StatelessWidget {
  const WeekRow({super.key, required this.studied, this.today});

  /// Seven days, from Monday. A tick pops in when its day turns true.
  final List<bool> studied;

  /// Rings this day, from 0 for Monday, until it is studied.
  final int? today;

  static const _short = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _full = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday',
    'Sunday', //
  ];

  @override
  Widget build(BuildContext context) {
    final days = [
      for (final (i, done) in studied.indexed)
        if (done) _full[i],
    ];
    return Semantics(
      label: days.isEmpty
          ? 'No days studied this week'
          : 'Studied this week: ${days.join(', ')}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpace.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          children: [
            for (final (i, done) in studied.indexed)
              Expanded(
                child: _Day(name: _short[i], done: done, isToday: i == today),
              ),
          ],
        ),
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({required this.name, required this.done, required this.isToday});

  final String name;
  final bool done;
  final bool isToday;

  static const _size = 32.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: _size,
          height: _size,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            shape: BoxShape.circle,
            border: isToday && !done
                ? Border.all(color: AppColors.primary, width: 2)
                : null,
          ),
          child: done
              ? const PopIn(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.successStrong,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: AppIcon(
                        AppIcons.tick,
                        size: 18,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                )
              : null,
        ),
        const SizedBox(height: AppSpace.xs),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(name, style: AppText.caption),
        ),
      ],
    );
  }
}
