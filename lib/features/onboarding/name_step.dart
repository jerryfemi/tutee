import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import 'onboarding_layout.dart';

/// What Pompon calls the learner. They can keep it to themselves.
class NameStep extends HookWidget {
  const NameStep({
    super.key,
    required this.name,
    required this.onBack,
    required this.onNext,
  });

  final String? name;
  final VoidCallback onBack;
  final ValueChanged<String?> onNext;

  static const _longest = 24;

  @override
  Widget build(BuildContext context) {
    final field = useTextEditingController(text: name);
    final typed = useListenableSelector(field, () => field.text.trim());
    final next = typed.isEmpty ? null : () => onNext(typed);

    return OnboardingLayout(
      part: 2,
      onBack: onBack,
      actions: [
        SquishyButton(label: 'Continue', icon: AppIcons.next, onPressed: next),
        TextLink("I'd rather not say", onPressed: () => onNext(null)),
      ],
      children: [
        const OnboardingQuestion(
          'What should Pompon call you?',
          note: 'Your first name, or anything you like.',
        ),
        TextField(
          controller: field,
          autofocus: true,
          autocorrect: false,
          autofillHints: const [AutofillHints.givenName],
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          maxLength: _longest,
          style: AppText.title,
          decoration: const InputDecoration(
            labelText: 'First name',
            counterText: '',
          ),
          onSubmitted: (_) => next?.call(),
        ),
      ],
    );
  }
}
