import 'package:flutter/material.dart';

import 'app_dimensions.dart';
import 'app_theme_colors.dart';
import 'app_theme_mode.dart';
import 'app_typography.dart';

/// Centralized application theme configuration integrating all Stitch design tokens
/// and supporting dynamic theme switching across Espresso, Midnight Blue, and Obsidian AMOLED.
abstract final class AppTheme {
  AppTheme._();

  /// Backward-compatible dark theme getter matching the original Espresso palette.
  static ThemeData get darkTheme => themeFor(AppThemeMode.espresso);

  /// Builds a complete [ThemeData] instance for the requested [AppThemeMode].
  static ThemeData themeFor(AppThemeMode mode) {
    final colors = switch (mode) {
      AppThemeMode.espresso => AppThemeColors.espresso,
      AppThemeMode.midnightBlue => AppThemeColors.midnightBlue,
      AppThemeMode.obsidianAmoled => AppThemeColors.obsidianAmoled,
    };

    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: colors.primary,
      onPrimary: colors.background,
      primaryContainer: colors.surfaceContainerHighest,
      onPrimaryContainer: colors.textPrimary,
      secondary: colors.textSand,
      onSecondary: colors.background,
      secondaryContainer: colors.surfaceContainerHigh,
      onSecondaryContainer: colors.textPrimary,
      error: colors.badgeRed,
      onError: Colors.white,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      surfaceContainer: colors.surfaceContainer,
      surfaceContainerHigh: colors.surfaceContainerHigh,
      surfaceContainerHighest: colors.surfaceContainerHighest,
      outline: colors.border,
      outlineVariant: colors.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      fontFamily: AppTypography.fontFamily,
      fontFamilyFallback: AppTypography.fontFamilyFallback,

      // App Bar styling
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headerLarge.copyWith(
          color: colors.textPrimary,
        ),
        iconTheme: IconThemeData(
          color: colors.textPrimary,
          size: AppDimensions.iconBase,
        ),
      ),

      // Card styling
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppDimensions.borderRadiusBase,
          side: BorderSide(color: colors.border),
        ),
        margin: EdgeInsets.zero,
      ),

      // Divider styling
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),

      // Floating Action Button styling
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.fabBackground,
        foregroundColor: colors.fabForeground,
        elevation: 8,
        shape: CircleBorder(side: BorderSide(color: colors.borderGlass)),
      ),

      // Input Decoration styling
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceInput,
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: colors.textDisabled,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 12.0,
        ),
        border: OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
      ),

      // Text Theme
      textTheme: TextTheme(
        headlineLarge: AppTypography.headerLarge.copyWith(
          color: colors.textPrimary,
        ),
        headlineMedium: AppTypography.headerMedium.copyWith(
          color: colors.textPrimary,
        ),
        titleLarge: AppTypography.screenTitle.copyWith(
          color: colors.textPrimary,
        ),
        titleMedium: AppTypography.titleMedium.copyWith(
          color: colors.textPrimary,
        ),
        titleSmall: AppTypography.titleSmall.copyWith(color: colors.textSand),
        bodyLarge: AppTypography.titleMedium.copyWith(
          color: colors.textPrimary,
        ),
        bodyMedium: AppTypography.bodyMedium.copyWith(
          color: colors.textPrimary,
        ),
        bodySmall: AppTypography.bodySmall.copyWith(
          color: colors.textSecondary,
        ),
        labelLarge: AppTypography.chipLabelActive,
        labelMedium: AppTypography.chipLabel,
        labelSmall: AppTypography.badge,
      ),

      // Semantic Color Extension
      extensions: <ThemeExtension<dynamic>>[colors],
    );
  }
}
