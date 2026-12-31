import 'package:flutter/material.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import 'waiting_orb.dart';
import 'waiting_page.dart';

/// A unit that isn't on the phone yet, and no internet to get it.
class NoInternet extends StatelessWidget {
  const NoInternet({
    super.key,
    required this.onRetry,
    required this.onFinishedLessons,
    required this.onClose,
  });

  final VoidCallback onRetry;
  final VoidCallback onFinishedLessons;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return WaitingPage(
      picture: const WaitingOrb(),
      french: 'Pas de connexion',
      message:
          "You're not connected to the internet. This unit carries on by "
          "itself when you're back online.",
      actions: [
        SquishyButton(
          label: 'Try again',
          icon: AppIcons.replay,
          onPressed: onRetry,
        ),
        TextLink('Go to finished lessons', onPressed: onFinishedLessons),
      ],
      onClose: onClose,
    );
  }
}
