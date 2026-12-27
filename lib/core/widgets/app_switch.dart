import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Shows if something is on. The row it sits in does the switching.
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.on});

  final bool on;

  static const _width = 52.0;
  static const _knob = 24.0;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration = still ? Duration.zero : AppMotion.pressRelease;

    return Semantics(
      toggled: on,
      child: AnimatedContainer(
        duration: duration,
        width: _width,
        padding: const EdgeInsets.all(AppSpace.xs),
        decoration: BoxDecoration(
          // Dark enough to see that it is there, also when it is off.
          color: on ? AppColors.primary : AppColors.textMuted,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: AnimatedAlign(
          duration: duration,
          curve: AppMotion.ease,
          alignment: on ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: _knob,
            height: _knob,
            decoration: const BoxDecoration(
              color: AppColors.onPrimary,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
