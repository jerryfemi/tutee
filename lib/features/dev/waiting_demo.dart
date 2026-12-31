import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/row_tile.dart';
import '../settings/wifi_only_row.dart';
import '../waiting/level_preparing.dart';
import '../waiting/no_internet.dart';
import '../waiting/unit_preparing.dart';
import '../waiting/waiting_for_wifi.dart';

/// The screens for audio that isn't on the phone yet, with a pretend download.
/// The app doesn't show them until step 6.6 in docs/PLAN.md.
class WaitingDemo extends HookWidget {
  const WaitingDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final wifiOnly = useState(false);

    void open(Widget Function(VoidCallback close) screen) {
      Navigator.of(context, rootNavigator: true).push(
        MaterialPageRoute<void>(
          builder: (context) => screen(() => Navigator.pop(context)),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.md,
      children: [
        for (final (title, screen) in <(String, Widget Function(VoidCallback))>[
          (
            'Going to a new level',
            (close) => _PretendDownload(
              builder: (progress) => LevelPreparing(
                level: 'A2',
                firstUnit: 'Last weekend',
                progress: progress,
                onClose: close,
              ),
            ),
          ),
          (
            'Opening a unit',
            (close) => _PretendDownload(
              builder: (progress) => UnitPreparing(
                number: 3,
                title: 'Daily habits',
                progress: progress,
                onClose: close,
              ),
            ),
          ),
          (
            'No internet',
            (close) => NoInternet(
              onRetry: close,
              onFinishedLessons: close,
              onClose: close,
            ),
          ),
          (
            'Waiting for Wi-Fi',
            (close) => WaitingForWifi(
              bytes: 1400000,
              onUseMobileData: close,
              onFinishedLessons: close,
              onClose: close,
            ),
          ),
        ])
          RowTile(title: title, onTap: () => open(screen)),
        WifiOnlyRow(
          on: wifiOnly.value,
          onChanged: (on) => wifiOnly.value = on,
        ),
      ],
    );
  }
}

/// Fills up in jumps, as a real download does, and starts again.
class _PretendDownload extends HookWidget {
  const _PretendDownload({required this.builder});

  final Widget Function(double progress) builder;

  static const _steps = 8;

  @override
  Widget build(BuildContext context) {
    final step = useState(0);
    useEffect(() {
      final timer = Timer.periodic(
        const Duration(milliseconds: 700),
        (timer) => step.value = timer.tick % (_steps + 1),
      );
      return timer.cancel;
    }, const []);
    return builder(step.value / _steps);
  }
}
