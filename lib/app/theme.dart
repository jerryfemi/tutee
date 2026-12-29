import 'package:flutter/material.dart';

import '../core/icons/app_icons.dart';
import 'theme/tokens.dart';
import 'theme/typography.dart';

export 'theme/screen_size.dart';
export 'theme/tokens.dart';
export 'theme/typography.dart';

/// The Tutee look (Bleu Paris). The same on every platform by design: Tutee
/// has its own playful style rather than Material or Cupertino.
///
/// Dark theme is not designed yet (see the design guide's open items).
abstract final class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primarySoft,
      onPrimaryContainer: AppColors.primaryText,
      secondary: AppColors.accent,
      onSecondary: AppColors.text,
      secondaryContainer: AppColors.accentSoft,
      onSecondaryContainer: AppColors.accentText,
      tertiary: AppColors.successStrong,
      onTertiary: AppColors.onPrimary,
      tertiaryContainer: AppColors.successSoft,
      onTertiaryContainer: AppColors.successText,
      surface: AppColors.surface,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.textMuted,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
      error: AppColors.accentText,
    );

    final textTheme = AppText.textTheme();

    // Stock buttons get the same ring as FocusRing, drawn on their own edge.
    final focusStyle = ButtonStyle(
      side: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused)
            ? const BorderSide(
                color: AppColors.focusRing,
                width: AppFocus.width,
              )
            : null,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      fontFamily: 'Nunito',
      textTheme: textTheme,
      focusColor: AppColors.focusFill,
      iconButtonTheme: IconButtonThemeData(style: focusStyle),
      textButtonTheme: TextButtonThemeData(style: focusStyle),
      filledButtonTheme: FilledButtonThemeData(style: focusStyle),
      splashFactory: NoSplash.splashFactory, // squish, not ripple
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppText.heading2.copyWith(fontSize: 24, height: 1.2),
      ),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) => const AppIcon(AppIcons.back),
        closeButtonIconBuilder: (_) => const AppIcon(AppIcons.close),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: AppSpace.sm),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: const BorderSide(color: AppColors.border, width: 2),
        ),
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        iconColor: AppColors.primaryText,
        titleTextStyle: AppText.bodyBold,
        subtitleTextStyle: AppText.caption.copyWith(color: AppColors.textMuted),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.border, thickness: 2),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        hoverColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpace.lg, vertical: AppSpace.md),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.border, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.border, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        hintStyle: AppText.body.copyWith(color: AppColors.textMuted),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.text,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.primarySoft,
      ),
    );
  }
}
