import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/speech_bubble.dart';
import '../../core/widgets/squishy_button.dart';
import '../../domain/practice/practice_book.dart';
import '../../domain/practice/practice_theme.dart';
import '../lesson/drill_tag.dart';
import '../practice/pick_card.dart';
import '../practice/planned_day.dart';
import '../practice/practice_done.dart';
import '../practice/practice_tile.dart';
import '../practice/practice_words.dart';
import '../practice/topic_sheet.dart';
import '../practice/week_panel.dart';

/// Pompon's pick, the choices under it, and the sheets and end of a practice.
class PracticePiecesDemo extends StatelessWidget {
  const PracticePiecesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final monday = DateTime(2026, 3, 9);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        PickCard(
          theme: PracticeTheme.verbs,
          day: monday,
          minutes: 5,
          onStart: () {},
        ),
        const PickDoneCard(tomorrow: PracticeTheme.listening),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpace.md,
            children: [
              Expanded(
                child: PracticeTile(
                  icon: AppIcons.running,
                  title: 'Verbs',
                  note: "être, s'appeler",
                  onPressed: () {},
                ),
              ),
              Expanded(
                child: PracticeTile(
                  icon: AppIcons.headphones,
                  title: 'Listening',
                  note: 'Opens in lesson 2',
                  locked: true,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
        const PracticeTile(
          icon: AppIcons.replay,
          title: 'My mistakes',
          note: 'Nothing to fix',
          wide: true,
          onPressed: null,
        ),
        SpeechBubble(
          label: 'Fill the gap',
          corner: const DrillTag(AppIcons.running, 'Verbs'),
          child: Text('Nous … amis.', style: AppText.frenchSmall),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Builder(
            builder: (context) => SquishyIconButton(
              icon: AppIcons.calendar,
              label: "Pompon's week",
              size: AppSpace.minTouch,
              onPressed: () => showWeekPanel(
                context,
                days: [
                  for (final (i, name) in weekdays.indexed)
                    PlannedDay(
                      name,
                      PracticeTheme.plannedFor(
                        DateTime(2026, 3, monday.day + i),
                      ),
                      note: i == 3 ? 'Opens in lesson 2' : '5 min',
                      canStart: i != 3,
                      isToday: i == 0,
                    ),
                ],
                onStart: (_) {},
              ),
            ),
          ),
        ),
        SquishyButton(
          label: 'Which words?',
          variant: SquishyVariant.soft,
          onPressed: () => showTopicSheet(context, const [
            PracticeTopic('Greetings', words: 9, toRefresh: 3),
            PracticeTopic('Numbers', words: 20),
          ]),
        ),
        SquishyButton(
          label: 'End of a practice',
          variant: SquishyVariant.soft,
          onPressed: () => Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute<void>(
              builder: (context) => Scaffold(
                body: PracticeDone(
                  message: 'Your verbs are getting stronger.',
                  drills: 15,
                  minutes: 5,
                  score: 87,
                  missed: const ['Vous êtes', 'Ils sont'],
                  againLabel: 'Practise verbs again',
                  onDone: () => Navigator.pop(context),
                  onAgain: () => Navigator.pop(context),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
