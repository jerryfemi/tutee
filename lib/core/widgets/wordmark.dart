import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// The name of the app, as a logo.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key});

  @override
  Widget build(BuildContext context) => Text(
    'tutee',
    style: AppText.heading2.copyWith(color: AppColors.primary),
  );
}
