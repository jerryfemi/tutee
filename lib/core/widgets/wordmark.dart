import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// The name of the app, as a logo.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key}) : _big = false;

  /// White, for the blue opening screen.
  const Wordmark.big({super.key}) : _big = true;

  final bool _big;

  @override
  Widget build(BuildContext context) => Text(
    'tutee',
    style: _big
        ? AppText.bigWord.copyWith(color: AppColors.onPrimary)
        : AppText.heading2.copyWith(color: AppColors.primary),
  );
}
