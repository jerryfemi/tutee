import 'package:flutter/material.dart';

import '../../core/icons/app_icons.dart';
import '../../core/widgets/app_switch.dart';
import '../../core/widgets/row_badge.dart';
import '../../core/widgets/row_tile.dart';

/// Keeps downloads off mobile data. Settings shows it once there is something
/// to download.
class WifiOnlyRow extends StatelessWidget {
  const WifiOnlyRow({super.key, required this.on, required this.onChanged});

  final bool on;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return RowTile(
      leading: const RowBadge(AppIcons.wifi),
      title: 'Only on Wi-Fi',
      note: on ? 'New lessons wait for Wi-Fi' : 'Saves your mobile data',
      trailing: AppSwitch(on: on),
      onTap: () => onChanged(!on),
    );
  }
}
