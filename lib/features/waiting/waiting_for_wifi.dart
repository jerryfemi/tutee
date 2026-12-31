import 'package:flutter/material.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';
import 'waiting_orb.dart';
import 'waiting_page.dart';

/// A unit that isn't on the phone yet, for a learner who downloads only on
/// Wi-Fi and has none now.
class WaitingForWifi extends StatelessWidget {
  const WaitingForWifi({
    super.key,
    required this.bytes,
    required this.onUseMobileData,
    required this.onFinishedLessons,
    required this.onClose,
  });

  /// How big the unit's download is.
  final int bytes;
  final VoidCallback onUseMobileData;
  final VoidCallback onFinishedLessons;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final size = (bytes / 1000000).toStringAsFixed(1);
    return WaitingPage(
      picture: const WaitingOrb(),
      french: 'On attend le Wi-Fi…',
      message:
          'You chose to download only on Wi-Fi. This unit is about $size MB.',
      actions: [
        SquishyButton(
          label: 'Use mobile data this once',
          icon: AppIcons.download,
          onPressed: onUseMobileData,
        ),
        TextLink('Go to finished lessons', onPressed: onFinishedLessons),
      ],
      onClose: onClose,
    );
  }
}
