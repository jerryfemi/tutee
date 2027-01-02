import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/squishy_button.dart';
import '../../data/models/models.dart';
import '../lesson/drills/rule_card.dart';
import '../lesson/drills/rule_guess.dart';
import '../lesson/rule_sheet.dart';

const _rule = RuleCardExercise(
  id: 'demo-rule',
  title: 'Tu or toi?',
  question: 'How do you say “with you”?',
  note: 'You already know “Et toi ?” (And you?)',
  answer: 'Avec toi',
  options: ['Avec tu', 'Avec toi', 'Avec es'],
  points: [
    RulePoint(
      word: 'tu',
      rule: 'goes right before a verb',
      french: 'Tu es de Paris ?',
      english: 'Are you from Paris?',
      highlight: 'es',
    ),
    RulePoint(
      word: 'toi',
      rule: 'comes after avec, pour, chez or et, or stands alone',
      french: 'Et toi ?',
      english: 'And you?',
      highlight: 'Et',
    ),
  ],
);

/// The guess, the rule card and the way back to it.
class RuleCardDemo extends HookWidget {
  const RuleCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final turn = useState(0);
    final guessed = useState(false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 700,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: guessed.value ? AppColors.primary : AppColors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: guessed.value
              ? RuleCard(
                  exercise: _rule,
                  onDone: () {
                    guessed.value = false;
                    turn.value++;
                  },
                )
              : RuleGuess(
                  key: ValueKey(turn.value),
                  exercise: _rule,
                  onNext: () => guessed.value = true,
                ),
        ),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(
          label: 'Open the rule sheet',
          variant: SquishyVariant.soft,
          onPressed: () => showRuleSheet(context, _rule),
        ),
      ],
    );
  }
}
