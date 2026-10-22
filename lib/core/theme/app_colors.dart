import 'package:flutter/material.dart';

/// Centralized color palette defining the unified Ivory & Charcoal design system.
/// Visual direction: Minimalistic, clean, uncluttered, premium, and soft light palette.
abstract final class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Canvas & Backgrounds (Ivory & Charcoal)
  // ---------------------------------------------------------------------------
  /// Primary background canvas across screens (#F7F7F5)
  static const Color background = Color(0xFFF7F7F5);
  static const Color primaryBackground = background;

  /// Alternate slightly warmer canvas (#F5F4F0)
  static const Color backgroundAlt = Color(0xFFF5F4F0);

  /// Deeper background surface tone (#EFEFEA)
  static const Color backgroundDark = Color(0xFFEFEFEA);

  /// Minimal clean ambient glow (zero harsh gradients)
  static const Color ambientGlowCenter = Colors.transparent;
  static const Color ambientGlowMid = Colors.transparent;
  static const Color ambientGlowOuter = Colors.transparent;

  // ---------------------------------------------------------------------------
  // Surfaces & Cards (Pure White & Warm Grey)
  // ---------------------------------------------------------------------------
  /// Primary surface: Cards, dialogs, sheets, and elevated surfaces (#FFFFFF)
  static const Color surface = Color(0xFFFFFFFF);
  static const Color primarySurface = surface;

  /// Secondary container surface (#FFFFFF)
  static const Color surfaceContainer = Color(0xFFFFFFFF);

  /// Slightly elevated container surface (#F2F1ED)
  static const Color surfaceContainerHigh = Color(0xFFF2F1ED);

  /// Secondary surface: Received message bubbles and secondary containers (#EAE9E4)
  static const Color surfaceContainerHighest = Color(0xFFEAE9E4);
  static const Color secondarySurface = surfaceContainerHighest;

  /// Glassmorphic translucent surface used in floating navbar (85% #FFFFFF)
  static const Color surfaceGlass = Color(0xD9FFFFFF);

  /// Translucent glass dock surface (85% pure white #FFFFFF)
  static const Color surfaceGlassDock = Color(0xD9FFFFFF);
  static const Color navigationSurface = surfaceGlassDock;

  /// Subtle vertical gradient for floating glass dock depth
  static const List<Color> dockGlassGradient = <Color>[
    Color(0xEEFFFFFF), // 93% white at top highlight edge
    Color(0xD9FFFFFF), // 85% white at bottom
  ];

  /// Tertiary surface: Input fields, composer, and subtle interactive backgrounds (#EDECE7)
  static const Color surfaceInput = Color(0xFFEDECE7);
  static const Color tertiarySurface = surfaceInput;
  static const Color composerBackground = surfaceInput;

  /// Subtle circular button surface (#EDECE7)
  static const Color surfaceButton = Color(0xFFEDECE7);

  /// Sent message bubble: Charcoal (#303030)
  static const Color bubbleOutgoing = Color(0xFF303030);

  /// Received message bubble: Warm light grey (#EAE9E4)
  static const Color bubbleIncoming = Color(0xFFEAE9E4);

  /// Sent message bubble text: Pure white (#FFFFFF)
  static const Color bubbleOutgoingText = Color(0xFFFFFFFF);

  /// Received message bubble text: Charcoal (#242424)
  static const Color bubbleIncomingText = Color(0xFF242424);

  // ---------------------------------------------------------------------------
  // Brand & Accent Colors (Charcoal & Deep Monochromes)
  // ---------------------------------------------------------------------------
  /// Primary accent: Primary buttons, selected controls, key actions (#303030)
  static const Color primary = Color(0xFF303030);
  static const Color primaryAccent = primary;

  /// Primary variant (#424242)
  static const Color primaryWarm = Color(0xFF424242);

  /// Deep primary charcoal (#1E1E1E)
  static const Color primaryDeep = Color(0xFF1E1E1E);

  /// Floating Action Button background: Charcoal (#303030)
  static const Color fabBackground = Color(0xFF303030);

  /// Floating Action Button foreground: White (#FFFFFF)
  static const Color fabForeground = Color(0xFFFFFFFF);

  /// Inverse text / white on dark surfaces (#FFFFFF)
  static const Color textInverse = Color(0xFFFFFFFF);
  static const Color inverseText = Color(0xFFFFFFFF);

  /// Active filter chip fill: Charcoal (#303030)
  static const Color chipActive = Color(0xFF303030);

  /// Inactive filter chip fill: Tertiary surface (#EDECE7)
  static const Color chipInactive = Color(0xFFEDECE7);

  // Story ring gradient tokens (minimal clean monochrome / subtle warmth)
  static const List<Color> storyRingActiveGradient = <Color>[
    Color(0xFF303030),
    Color(0xFF555550),
    Color(0xFF303030),
    Color(0xFF555550),
  ];
  static const Color storyRingViewed = Color(0xFFB5B4AE);

  // ---------------------------------------------------------------------------
  // Typography Colors (Charcoal & Muted Greys)
  // ---------------------------------------------------------------------------
  /// Primary high-contrast text: Charcoal (#242424)
  static const Color textPrimary = Color(0xFF242424);

  /// Secondary muted text for timestamps, descriptions, labels (#858580)
  static const Color textSecondary = Color(0xFF858580);

  /// Muted secondary text alias (#858580)
  static const Color textSand = Color(0xFF858580);

  /// Tertiary subtle text (#9E9E99)
  static const Color textTertiary = Color(0xFF9E9E99);

  /// Disabled controls and inactive elements (#B5B4AE)
  static const Color textDisabled = Color(0xFFB5B4AE);
  static const Color disabled = textDisabled;
  static const Color disabledContent = textDisabled;

  // ---------------------------------------------------------------------------
  // Navigation Bar Icons
  // ---------------------------------------------------------------------------
  static const Color navIconSelected = Color(0xFF242424);
  static const Color navIconUnselected = Color(0xFF858580);

  // ---------------------------------------------------------------------------
  // Borders, Outlines & Dividers
  // ---------------------------------------------------------------------------
  /// Card borders, dividers, and separators (#E7E6E1)
  static const Color border = Color(0xFFE7E6E1);

  /// Secondary border (#DFDDD7)
  static const Color borderWarm = Color(0xFFDFDDD7);

  /// Translucent subtle glass border (20% #E7E6E1)
  static const Color borderGlass = Color(0x33E7E6E1);

  /// Translucent glass dock border highlight (40% white)
  static const Color borderGlassDock = Color(0x66FFFFFF);
  static const Color navigationBorder = borderGlassDock;

  /// Very subtle border (#E7E6E1)
  static const Color borderSubtle = Color(0xFFE7E6E1);

  /// Subtle charcoal border highlight
  static const Color borderGlow = Color(0x1F303030);

  /// Standard divider line (#E7E6E1)
  static const Color divider = Color(0xFFE7E6E1);

  /// Secondary divider (#DFDDD7)
  static const Color dividerWarm = Color(0xFFDFDDD7);

  // ---------------------------------------------------------------------------
  // Functional Status Colors
  // ---------------------------------------------------------------------------
  /// Unread notification count badge (#DC2626)
  static const Color badgeRed = Color(0xFFDC2626);

  /// Online user status dot (#10B981)
  static const Color statusOnline = Color(0xFF10B981);

  /// Subtle online indicator (#10B981)
  static const Color statusOnlineAmber = Color(0xFF10B981);

  /// Read receipt indicator (#303030)
  static const Color checkBlue = Color(0xFF303030);

  /// Missed call alert (#DC2626)
  static const Color missedCall = Color(0xFFDC2626);

  /// Destructive action / block contact (#DC2626)
  static const Color destructive = Color(0xFFDC2626);

  /// Reaction pill background: Tertiary surface (#EDECE7)
  static const Color reactionBackground = Color(0xFFEDECE7);
}
