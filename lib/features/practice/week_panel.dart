import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/growing_panel.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../domain/practice/practice_theme.dart';
import 'day_row.dart';
import 'planned_day.dart';

/// Pompon's theme for each day, growing out of the button [context] belongs to.
/// Any day's theme can be started now.
Future<void> showWeekPanel(
  BuildContext context, {
  required List<PlannedDay> days,
  required ValueChanged<PracticeTheme> onStart,
}) => showGrowingPanel<void>(
  context,
  title: "Pompon's week",
  note: 'One theme a day',
  builder: (context) => WeekPanel(
    days: days,
    onStart: (theme) {
      Navigator.pop(context);
      onStart(theme);
    },
  ),
);

/// Seven days, one of them open: today's, until another one is tapped.
class WeekPanel extends HookWidget {
  const WeekPanel({super.key, required this.days, required this.onStart});

  final List<PlannedDay> days;
  final ValueChanged<PracticeTheme> onStart;

  @override
  Widget build(BuildContext context) {
    final open = useState<PlannedDay?>(null);
    // The same Pompon goes from day to day, so he never has to load again.
    final pompon = useMemoized(GlobalKey.new);

    // Today swells while the panel is still growing.
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          open.value ??= days.firstWhere((day) => day.isToday);
        }
      });
      return null;
    }, const []);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.xs,
      children: [
        for (final day in days)
          DayRow(
            day: day,
            isOpen: day == open.value,
            onOpen: () => open.value = day,
            onStart: () => onStart(day.theme),
            pompon: StandingPompon(
              key: day == open.value ? pompon : null,
              height: 96,
              reaction: day.isToday
                  ? PomponReaction.happy
                  : PomponReaction.none,
            ),
          ),
      ],
    );
  }
}
