import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_theme_mode.dart';

/// Centralized semantic color tokens for the multi-theme architecture.
/// Implemented as a [ThemeExtension] so any widget can dynamically read
/// tokens via [AppThemeColors.of(context)].
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    this.mode = AppThemeMode.espresso,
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

  /// The active theme mode identifier corresponding to this palette.
  final AppThemeMode mode;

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

  // Semantic Aliases for phase requirement terminology
  Color get accent => primary;
  Color get surfacePrimary => surface;
  Color get surfaceSecondary => surfaceContainer;
  Color get surfaceCard => surfaceContainer;
  Color get surfaceDialog => surfaceContainerHigh;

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
  // Preset Palettes
  // ---------------------------------------------------------------------------

  /// 1. Espresso (Original Default Stitch Theme)
  static const AppThemeColors espresso = AppThemeColors(
    mode: AppThemeMode.espresso,
    background: AppColors.background,
    backgroundAlt: AppColors.backgroundAlt,
    backgroundDark: AppColors.backgroundDark,
    ambientGlowGradient: <Color>[
      Color(0x478A4F2E),
      Color(0x26371E12),
      Color(0x00120D0A),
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
    bubbleOutgoingText: AppColors.textPrimary,
    bubbleIncomingText: AppColors.textPrimary,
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
    navSelected: AppColors.primary,
    navUnselected: AppColors.textSecondary,
    fabBackground: AppColors.fabBackground,
    fabForeground: Colors.white,
    surfaceInput: AppColors.surfaceInput,
    surfaceButton: AppColors.surfaceButton,
    chipActive: AppColors.chipActive,
    chipInactive: AppColors.chipInactive,
    badgeRed: AppColors.badgeRed,
    statusOnline: AppColors.statusOnline,
    checkBlue: AppColors.checkBlue,
    reactionBackground: AppColors.reactionBackground,
  );

  /// 2. Midnight Blue (Deep Dark Navy with Refined Blue Accents)
  static const AppThemeColors midnightBlue = AppThemeColors(
    mode: AppThemeMode.midnightBlue,
    background: Color(0xFF0B1120),
    backgroundAlt: Color(0xFF0E1626),
    backgroundDark: Color(0xFF070B14),
    ambientGlowGradient: <Color>[
      Color(0x38244A80),
      Color(0x1C151F32),
      Color(0x000B1120),
    ],
    surface: Color(0xFF151F32),
    surfaceContainer: Color(0xFF182338),
    surfaceContainerHigh: Color(0xFF1E2D47),
    surfaceContainerHighest: Color(0xFF253757),
    textPrimary: Color(0xFFF1F5FC),
    textSecondary: Color(0xFFA4B0C4),
    textSand: Color(0xFFC3D2E8),
    textTertiary: Color(0xFF7585A1),
    textDisabled: Color(0xFF55657E),
    primary: Color(0xFF6EA8FE),
    primaryWarm: Color(0xFF85B8FF),
    primaryDeep: Color(0xFF4A8BF0),
    bubbleOutgoing: Color(0xFF244A80),
    bubbleIncoming: Color(0xFF172237),
    bubbleOutgoingText: Color(0xFFF1F5FC),
    bubbleIncomingText: Color(0xFFF1F5FC),
    border: Color(0xFF29364C),
    borderWarm: Color(0xFF33435E),
    borderGlass: Color(0x266EA8FE),
    borderGlassDock: Color(0x3D6EA8FE),
    borderSubtle: Color(0x1A29364C),
    borderGlow: Color(0x666EA8FE),
    divider: Color(0xFF29364C),
    dividerWarm: Color(0x6629364C),
    surfaceGlassDock: Color(0xCC151F32),
    dockGlassGradient: <Color>[Color(0xDD1C2940), Color(0xBF151F32)],
    navSelected: Color(0xFF6EA8FE),
    navUnselected: Color(0xFFA4B0C4),
    fabBackground: Color(0xFF244A80),
    fabForeground: Colors.white,
    surfaceInput: Color(0xE6151F32),
    surfaceButton: Color(0x991C2940),
    chipActive: Color(0xFF244A80),
    chipInactive: Color(0xBF151F32),
    badgeRed: Color(0xFFDF382B),
    statusOnline: Color(0xFF10B981),
    checkBlue: Color(0xFF6EA8FE),
    reactionBackground: Color(0xE6172237),
  );

  /// 3. Obsidian AMOLED (Pure Black OLED Monochrome)
  static const AppThemeColors obsidianAmoled = AppThemeColors(
    mode: AppThemeMode.obsidianAmoled,
    background: Color(0xFF000000),
    backgroundAlt: Color(0xFF050505),
    backgroundDark: Color(0xFF000000),
    ambientGlowGradient: <Color>[
      Colors.transparent,
      Colors.transparent,
      Colors.transparent,
    ],
    surface: Color(0xFF0A0A0A),
    surfaceContainer: Color(0xFF0F0F0F),
    surfaceContainerHigh: Color(0xFF181818),
    surfaceContainerHighest: Color(0xFF222222),
    textPrimary: Color(0xFFF5F5F5),
    textSecondary: Color(0xFFA3A3A3),
    textSand: Color(0xFFD4D4D4),
    textTertiary: Color(0xFF737373),
    textDisabled: Color(0xFF525252),
    primary: Color(0xFFE5E5E5),
    primaryWarm: Color(0xFFFFFFFF),
    primaryDeep: Color(0xFFCCCCCC),
    bubbleOutgoing: Color(0xFF292929),
    bubbleIncoming: Color(0xFF151515),
    bubbleOutgoingText: Color(0xFFFFFFFF),
    bubbleIncomingText: Color(0xFFF5F5F5),
    border: Color(0xFF262626),
    borderWarm: Color(0xFF333333),
    borderGlass: Color(0x24FFFFFF),
    borderGlassDock: Color(0x33404040),
    borderSubtle: Color(0x1F262626),
    borderGlow: Color(0x66E5E5E5),
    divider: Color(0xFF262626),
    dividerWarm: Color(0x66262626),
    surfaceGlassDock: Color(0xD90A0A0A),
    dockGlassGradient: <Color>[Color(0xE6141414), Color(0xCC0A0A0A)],
    navSelected: Color(0xFFFFFFFF),
    navUnselected: Color(0xFFA3A3A3),
    fabBackground: Color(0xFF262626),
    fabForeground: Colors.white,
    surfaceInput: Color(0xE60F0F0F),
    surfaceButton: Color(0x99181818),
    chipActive: Color(0xFF292929),
    chipInactive: Color(0xBF121212),
    badgeRed: Color(0xFFEF4444),
    statusOnline: Color(0xFF10B981),
    checkBlue: Color(0xFFE5E5E5),
    reactionBackground: Color(0xE6151515),
  );

  /// Access active theme tokens from context, falling back to [espresso].
  static AppThemeColors of(BuildContext context) {
    return Theme.of(context).extension<AppThemeColors>() ??
        AppThemeColors.espresso;
  }

  @override
  AppThemeColors copyWith({
    AppThemeMode? mode,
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
      mode: mode ?? this.mode,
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
      mode: t < 0.5 ? mode : other.mode,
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
