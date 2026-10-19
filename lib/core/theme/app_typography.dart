import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Centralized typography definitions derived from Stitch design specifications.
/// Uses 'Plus Jakarta Sans' with cross-platform system font fallbacks.
abstract final class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Plus Jakarta Sans';

  static const List<String> fontFamilyFallback = <String>[
    '-apple-system',
    'BlinkMacSystemFont',
    'SF Pro Text',
    'SF Pro Display',
    'Roboto',
    'Segoe UI',
    'Helvetica Neue',
    'sans-serif',
  ];

  // ---------------------------------------------------------------------------
  // Top-Level Screen Headers
  // ---------------------------------------------------------------------------
  /// Large screen title (e.g., "Chats", "Calls", "Updates", "Profile")
  static const TextStyle headerLarge = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 28.0,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.15,
    color: AppColors.textPrimary,
  );

  /// Medium title (e.g., "Mohammed Sami" on profile, contact header)
  static const TextStyle headerMedium = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 22.0,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    height: 1.2,
    color: AppColors.textPrimary,
  );

  /// Centered app bar title (e.g., "New chat", "Search", "Contact Information")
  static const TextStyle screenTitle = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 17.5,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.textPrimary,
  );

  // ---------------------------------------------------------------------------
  // Content & List Titles
  // ---------------------------------------------------------------------------
  /// Conversation title & contact names
  static const TextStyle titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 15.5,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.25,
    color: AppColors.textPrimary,
  );

  /// Card item title / settings row label
  static const TextStyle titleSmall = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  // ---------------------------------------------------------------------------
  // Body Text & Message Content
  // ---------------------------------------------------------------------------
  /// Chat message body text
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    height: 1.35,
    color: AppColors.textPrimary,
  );

  /// List item snippet / secondary subtitle
  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    height: 1.3,
    color: AppColors.textSecondary,
  );

  /// Mention tag text (e.g., "@Rohmad")
  static const TextStyle mention = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  // ---------------------------------------------------------------------------
  // Labels, Section Headers & Captions
  // ---------------------------------------------------------------------------
  /// Uppercase section header label (e.g., "RECENT UPDATES", "SETTINGS")
  static const TextStyle sectionHeader = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11.5,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
    color: AppColors.textSecondary,
  );

  /// Timestamps & small metadata
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  /// Filter chip label
  static const TextStyle chipLabel = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13.0,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  /// Filter chip active label
  static const TextStyle chipLabelActive = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13.0,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  /// Notification badge text
  static const TextStyle badge = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 10.5,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  /// Navigation tab bar label
  static const TextStyle tabLabel = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11.0,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
    color: AppColors.textSecondary,
  );

  /// Navigation tab bar active label
  static const TextStyle tabLabelActive = TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11.0,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: Colors.white,
  );
}
