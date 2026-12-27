import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'tokens.dart';

/// Text styles from the design tokens.
///
/// Fredoka = personality (headings, buttons, French lines).
/// Nunito = reading (body, labels, captions).
///
/// google_fonts downloads the fonts the first time on web. Before the store
/// release, bundle the .ttf files in assets/fonts/ so they also work offline
/// (see docs/PLAN.md, Phase 8).
abstract final class AppText {
  static TextStyle _fredoka(double size, double line, FontWeight weight) =>
      GoogleFonts.fredoka(
        fontSize: size,
        height: line / size,
        fontWeight: weight,
        color: AppColors.text,
      );

  static TextStyle _nunito(double size, double line, FontWeight weight) =>
      GoogleFonts.nunito(
        fontSize: size,
        height: line / size,
        fontWeight: weight,
        color: AppColors.text,
      );

  static final display = _fredoka(56, 62, FontWeight.w600);
  static final heading1 = _fredoka(40, 46, FontWeight.w600);
  static final heading2 = _fredoka(28, 34, FontWeight.w600);
  static final frenchLine = _fredoka(30, 38, FontWeight.w500);
  static final button = _fredoka(22, 26, FontWeight.w600);
  static final buttonPhone = _fredoka(20, 24, FontWeight.w600);

  static final title = _nunito(20, 26, FontWeight.w800);
  static final body = _nunito(18, 27, FontWeight.w600);
  static final bodyBold = _nunito(18, 27, FontWeight.w700);
  static final label = _nunito(15, 20, FontWeight.w800);
  static final caption = _nunito(14, 20, FontWeight.w600);

  /// Maps our styles onto Material's slots so stock widgets (AppBar, ListTile,
  /// dialogs) pick up the Tutee look automatically.
  static TextTheme textTheme() => TextTheme(
        displayLarge: display,
        displayMedium: heading1,
        displaySmall: heading1,
        headlineLarge: heading1,
        headlineMedium: heading2,
        headlineSmall: heading2,
        titleLarge: title,
        titleMedium: bodyBold,
        titleSmall: label,
        bodyLarge: body,
        bodyMedium: body.copyWith(fontSize: 16, height: 24 / 16),
        bodySmall: caption.copyWith(color: AppColors.textMuted),
        labelLarge: label,
        labelMedium: label.copyWith(fontSize: 14),
        labelSmall: caption,
      );
}
