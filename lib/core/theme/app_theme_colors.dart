import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Centralized semantic color tokens for the unified Ivory & Charcoal design system.
/// Implemented as a [ThemeExtension] so any widget dynamically reads tokens
/// via [AppThemeColors.of(context)].
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.background,
    required this.backgroundAlt,
    required this.backgroundDark,
    required this.ambientGlowGradient,
    required this.surface,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.textPrimary,
    required this.textSecondary,
    required this.textSand,
    required this.textTertiary,
    required this.textDisabled,
    required this.primary,
    required this.primaryWarm,
    required this.primaryDeep,
    required this.bubbleOutgoing,
    required this.bubbleIncoming,
    required this.bubbleOutgoingText,
    required this.bubbleIncomingText,
    required this.border,
    required this.borderWarm,
    required this.borderGlass,
    required this.borderGlassDock,
    required this.borderSubtle,
    required this.borderGlow,
    required this.divider,
    required this.dividerWarm,
    required this.surfaceGlassDock,
    required this.dockGlassGradient,
    required this.navSelected,
    required this.navUnselected,
    required this.fabBackground,
    required this.fabForeground,
    required this.surfaceInput,
    required this.surfaceButton,
    required this.chipActive,
    required this.chipInactive,
    required this.badgeRed,
    required this.statusOnline,
    required this.checkBlue,
    required this.reactionBackground,
  });

  // Backgrounds & Canvas
  final Color background;
  final Color backgroundAlt;
  final Color backgroundDark;
  final List<Color> ambientGlowGradient;

  // Surfaces & Containers
  final Color surface;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;

  // Typography
  final Color textPrimary;
  final Color textSecondary;
  final Color textSand;
  final Color textTertiary;
  final Color textDisabled;

  // Primary & Accents
  final Color primary;
  final Color primaryWarm;
  final Color primaryDeep;

  // Message Bubbles
  final Color bubbleOutgoing;
  final Color bubbleIncoming;
  final Color bubbleOutgoingText;
  final Color bubbleIncomingText;

  // Borders & Dividers
  final Color border;
  final Color borderWarm;
  final Color borderGlass;
  final Color borderGlassDock;
  final Color borderSubtle;
  final Color borderGlow;
  final Color divider;
  final Color dividerWarm;

  // Floating Navigation Dock
  final Color surfaceGlassDock;
  final List<Color> dockGlassGradient;
  final Color navSelected;
  final Color navUnselected;
  final Color fabBackground;
  final Color fabForeground;

  // Semantic Aliases for convenient design system access
  Color get accent => primary;
  Color get primaryAccent => primary;
  Color get inverseText => bubbleOutgoingText;
  Color get surfacePrimary => surface;
  Color get surfaceSecondary => surfaceContainerHighest;
  Color get surfaceTertiary => surfaceInput;
  Color get surfaceCard => surface;
  Color get surfaceDialog => surface;
  Color get navIconSelected => navSelected;
  Color get navIconUnselected => navUnselected;

  // Controls, Inputs & Status
  final Color surfaceInput;
  final Color surfaceButton;
  final Color chipActive;
  final Color chipInactive;
  final Color badgeRed;
  final Color statusOnline;
  final Color checkBlue;
  final Color reactionBackground;

  // ---------------------------------------------------------------------------
  // Unified Ivory & Charcoal Preset
  // ---------------------------------------------------------------------------

  /// The unified Ivory & Charcoal design system palette preset.
  static const AppThemeColors ivoryCharcoal = AppThemeColors(
    background: AppColors.background,
    backgroundAlt: AppColors.backgroundAlt,
    backgroundDark: AppColors.backgroundDark,
    ambientGlowGradient: <Color>[
      Colors.transparent,
      Colors.transparent,
      Colors.transparent,
    ],
    surface: AppColors.surface,
    surfaceContainer: AppColors.surfaceContainer,
    surfaceContainerHigh: AppColors.surfaceContainerHigh,
    surfaceContainerHighest: AppColors.surfaceContainerHighest,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textSand: AppColors.textSand,
    textTertiary: AppColors.textTertiary,
    textDisabled: AppColors.textDisabled,
    primary: AppColors.primary,
    primaryWarm: AppColors.primaryWarm,
    primaryDeep: AppColors.primaryDeep,
    bubbleOutgoing: AppColors.bubbleOutgoing,
    bubbleIncoming: AppColors.bubbleIncoming,
    bubbleOutgoingText: AppColors.bubbleOutgoingText,
    bubbleIncomingText: AppColors.bubbleIncomingText,
    border: AppColors.border,
    borderWarm: AppColors.borderWarm,
    borderGlass: AppColors.borderGlass,
    borderGlassDock: AppColors.borderGlassDock,
    borderSubtle: AppColors.borderSubtle,
    borderGlow: AppColors.borderGlow,
    divider: AppColors.divider,
    dividerWarm: AppColors.dividerWarm,
    surfaceGlassDock: AppColors.surfaceGlassDock,
    dockGlassGradient: AppColors.dockGlassGradient,
    navSelected: Color(0xFF242424),
    navUnselected: Color(0xFF858580),
    fabBackground: AppColors.fabBackground,
    fabForeground: AppColors.fabForeground,
    surfaceInput: AppColors.surfaceInput,
    surfaceButton: AppColors.surfaceButton,
    chipActive: AppColors.chipActive,
    chipInactive: AppColors.chipInactive,
    badgeRed: AppColors.badgeRed,
    statusOnline: AppColors.statusOnline,
    checkBlue: AppColors.checkBlue,
    reactionBackground: AppColors.reactionBackground,
  );

  /// Access active theme tokens from context, falling back to [ivoryCharcoal].
  static AppThemeColors of(BuildContext context) {
    return Theme.of(context).extension<AppThemeColors>() ??
        AppThemeColors.ivoryCharcoal;
  }

  @override
  AppThemeColors copyWith({
    Color? background,
    Color? backgroundAlt,
    Color? backgroundDark,
    List<Color>? ambientGlowGradient,
    Color? surface,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? textPrimary,
    Color? textSecondary,
    Color? textSand,
    Color? textTertiary,
    Color? textDisabled,
    Color? primary,
    Color? primaryWarm,
    Color? primaryDeep,
    Color? bubbleOutgoing,
    Color? bubbleIncoming,
    Color? bubbleOutgoingText,
    Color? bubbleIncomingText,
    Color? border,
    Color? borderWarm,
    Color? borderGlass,
    Color? borderGlassDock,
    Color? borderSubtle,
    Color? borderGlow,
    Color? divider,
    Color? dividerWarm,
    Color? surfaceGlassDock,
    List<Color>? dockGlassGradient,
    Color? navSelected,
    Color? navUnselected,
    Color? fabBackground,
    Color? fabForeground,
    Color? surfaceInput,
    Color? surfaceButton,
    Color? chipActive,
    Color? chipInactive,
    Color? badgeRed,
    Color? statusOnline,
    Color? checkBlue,
    Color? reactionBackground,
  }) {
    return AppThemeColors(
      background: background ?? this.background,
      backgroundAlt: backgroundAlt ?? this.backgroundAlt,
      backgroundDark: backgroundDark ?? this.backgroundDark,
      ambientGlowGradient: ambientGlowGradient ?? this.ambientGlowGradient,
      surface: surface ?? this.surface,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textSand: textSand ?? this.textSand,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      primary: primary ?? this.primary,
      primaryWarm: primaryWarm ?? this.primaryWarm,
      primaryDeep: primaryDeep ?? this.primaryDeep,
      bubbleOutgoing: bubbleOutgoing ?? this.bubbleOutgoing,
      bubbleIncoming: bubbleIncoming ?? this.bubbleIncoming,
      bubbleOutgoingText: bubbleOutgoingText ?? this.bubbleOutgoingText,
      bubbleIncomingText: bubbleIncomingText ?? this.bubbleIncomingText,
      border: border ?? this.border,
      borderWarm: borderWarm ?? this.borderWarm,
      borderGlass: borderGlass ?? this.borderGlass,
      borderGlassDock: borderGlassDock ?? this.borderGlassDock,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderGlow: borderGlow ?? this.borderGlow,
      divider: divider ?? this.divider,
      dividerWarm: dividerWarm ?? this.dividerWarm,
      surfaceGlassDock: surfaceGlassDock ?? this.surfaceGlassDock,
      dockGlassGradient: dockGlassGradient ?? this.dockGlassGradient,
      navSelected: navSelected ?? this.navSelected,
      navUnselected: navUnselected ?? this.navUnselected,
      fabBackground: fabBackground ?? this.fabBackground,
      fabForeground: fabForeground ?? this.fabForeground,
      surfaceInput: surfaceInput ?? this.surfaceInput,
      surfaceButton: surfaceButton ?? this.surfaceButton,
      chipActive: chipActive ?? this.chipActive,
      chipInactive: chipInactive ?? this.chipInactive,
      badgeRed: badgeRed ?? this.badgeRed,
      statusOnline: statusOnline ?? this.statusOnline,
      checkBlue: checkBlue ?? this.checkBlue,
      reactionBackground: reactionBackground ?? this.reactionBackground,
    );
  }

  @override
  AppThemeColors lerp(
    covariant ThemeExtension<AppThemeColors>? other,
    double t,
  ) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      background: Color.lerp(background, other.background, t)!,
      backgroundAlt: Color.lerp(backgroundAlt, other.backgroundAlt, t)!,
      backgroundDark: Color.lerp(backgroundDark, other.backgroundDark, t)!,
      ambientGlowGradient: <Color>[
        Color.lerp(ambientGlowGradient[0], other.ambientGlowGradient[0], t)!,
        Color.lerp(ambientGlowGradient[1], other.ambientGlowGradient[1], t)!,
        Color.lerp(ambientGlowGradient[2], other.ambientGlowGradient[2], t)!,
      ],
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceContainer: Color.lerp(
        surfaceContainer,
        other.surfaceContainer,
        t,
      )!,
      surfaceContainerHigh: Color.lerp(
        surfaceContainerHigh,
        other.surfaceContainerHigh,
        t,
      )!,
      surfaceContainerHighest: Color.lerp(
        surfaceContainerHighest,
        other.surfaceContainerHighest,
        t,
      )!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textSand: Color.lerp(textSand, other.textSand, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryWarm: Color.lerp(primaryWarm, other.primaryWarm, t)!,
      primaryDeep: Color.lerp(primaryDeep, other.primaryDeep, t)!,
      bubbleOutgoing: Color.lerp(bubbleOutgoing, other.bubbleOutgoing, t)!,
      bubbleIncoming: Color.lerp(bubbleIncoming, other.bubbleIncoming, t)!,
      bubbleOutgoingText: Color.lerp(
        bubbleOutgoingText,
        other.bubbleOutgoingText,
        t,
      )!,
      bubbleIncomingText: Color.lerp(
        bubbleIncomingText,
        other.bubbleIncomingText,
        t,
      )!,
      border: Color.lerp(border, other.border, t)!,
      borderWarm: Color.lerp(borderWarm, other.borderWarm, t)!,
      borderGlass: Color.lerp(borderGlass, other.borderGlass, t)!,
      borderGlassDock: Color.lerp(borderGlassDock, other.borderGlassDock, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderGlow: Color.lerp(borderGlow, other.borderGlow, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      dividerWarm: Color.lerp(dividerWarm, other.dividerWarm, t)!,
      surfaceGlassDock: Color.lerp(
        surfaceGlassDock,
        other.surfaceGlassDock,
        t,
      )!,
      dockGlassGradient: <Color>[
        Color.lerp(dockGlassGradient[0], other.dockGlassGradient[0], t)!,
        Color.lerp(dockGlassGradient[1], other.dockGlassGradient[1], t)!,
      ],
      navSelected: Color.lerp(navSelected, other.navSelected, t)!,
      navUnselected: Color.lerp(navUnselected, other.navUnselected, t)!,
      fabBackground: Color.lerp(fabBackground, other.fabBackground, t)!,
      fabForeground: Color.lerp(fabForeground, other.fabForeground, t)!,
      surfaceInput: Color.lerp(surfaceInput, other.surfaceInput, t)!,
      surfaceButton: Color.lerp(surfaceButton, other.surfaceButton, t)!,
      chipActive: Color.lerp(chipActive, other.chipActive, t)!,
      chipInactive: Color.lerp(chipInactive, other.chipInactive, t)!,
      badgeRed: Color.lerp(badgeRed, other.badgeRed, t)!,
      statusOnline: Color.lerp(statusOnline, other.statusOnline, t)!,
      checkBlue: Color.lerp(checkBlue, other.checkBlue, t)!,
      reactionBackground: Color.lerp(
        reactionBackground,
        other.reactionBackground,
        t,
      )!,
    );
  }
}
