import 'package:flutter/material.dart';

/// App-wide look. One seed colour drives the whole Material 3 palette.
class AppTheme {
  static const _seed = Color(0xFF2E5BBA); // French blue

  static ThemeData light() => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _seed),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      );

  static ThemeData dark() => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seed,
          brightness: Brightness.dark,
        ),
      );
}
