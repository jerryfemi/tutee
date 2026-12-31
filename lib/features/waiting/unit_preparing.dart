import 'package:flutter/material.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';
import 'waiting_orb.dart';
import 'waiting_page.dart';

/// Opening a unit whose recordings are still on their way.
class UnitPreparing extends StatelessWidget {
  const UnitPreparing({
    super.key,
    required this.number,
    required this.title,
    required this.progress,
    required this.onClose,
  });

  /// The unit's place in its level, from 1.
  final int number;
  final String title;

  /// How much is downloaded, from 0 to 1.
  final double progress;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return WaitingPage(
      picture: WaitingOrb(progress: progress),
      french: 'Un instant…',
      message: 'Pompon is setting things up.',
      detail: RowTile(
        leading: const RowBadge(AppIcons.download),
        title: title,
        note: 'Unit $number · it stays on your phone',
      ),
      onClose: onClose,
    );
  }
}
