import 'package:flutter/material.dart';

/// Centralized color palette derived directly from Google Stitch design exports.
/// Visual direction: Dark espresso-brown messaging application with warm surfaces,
/// subtle glass borders, caramel/amber accents, and high-contrast readable text.
abstract final class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Canvas & Backgrounds (Exact Stitch values)
  // ---------------------------------------------------------------------------
  /// Main background canvas across screens (#130E0B / #140F0C)
  static const Color background = Color(0xFF130E0B);

  /// Alternate slightly warmer canvas (#140F0C)
  static const Color backgroundAlt = Color(0xFF140F0C);

  /// Deepest background tone (#0E0907 / #0F0B09)
  static const Color backgroundDark = Color(0xFF0E0907);

  /// Ambient top radial gradient warm glow colors
  static const Color ambientGlowCenter = Color(
    0x478A4F2E,
  ); // rgba(138, 79, 46, 0.28)
  static const Color ambientGlowMid = Color(
    0x26371E12,
  ); // rgba(55, 30, 18, 0.15)
  static const Color ambientGlowOuter = Color(0x00120D0A);

  // ---------------------------------------------------------------------------
  // Surfaces & Cards (Warm Espresso & Frosted Glass)
  // ---------------------------------------------------------------------------
  /// Standard card & conversation item surface (#201510)
  static const Color surface = Color(0xFF201510);

  /// Slightly elevated container surface (#221611)
  static const Color surfaceContainer = Color(0xFF221611);

  /// Elevated card & hover state (#2A1C16)
  static const Color surfaceContainerHigh = Color(0xFF2A1C16);

  /// Highest surface elevation / chip fill (#35231C)
  static const Color surfaceContainerHighest = Color(0xFF35231C);

  /// Glassmorphic translucent surface used in floating navbar (~72% #201510)
  static const Color surfaceGlass = Color(0xB8201510);

  /// Translucent glass dock surface (~72% dark espresso-brown #201510)
  static const Color surfaceGlassDock = Color(0xB8201510);

  /// Two-tone subtle vertical gradient for floating glass dock depth
  static const List<Color> dockGlassGradient = <Color>[
    Color(0xCC261A13), // 80% warm espresso highlight at the top edge
    Color(0xAD1C120D), // 68% deeper espresso at bottom
  ];

  /// Input field capsule background (90% #251B14)
  static const Color surfaceInput = Color(0xE6251B14);

  /// Circular header action button background (60% #342822)
  static const Color surfaceButton = Color(0x99342822);

  /// Outgoing message bubble (#221912 / espresso-800)
  static const Color bubbleOutgoing = Color(0xFF221912);

  /// Incoming message bubble (90% #2A2017 / espresso-750)
  static const Color bubbleIncoming = Color(0xE62A2017);

  // ---------------------------------------------------------------------------
  // Brand & Accent Colors (Caramel, Amber & Warm Earth)
  // ---------------------------------------------------------------------------
  /// Primary warm amber accent (#E0A364 / #D49B6A)
  static const Color primary = Color(0xFFE0A364);

  /// Primary variant (#D49B6A)
  static const Color primaryWarm = Color(0xFFD49B6A);

  /// Deep warm ochre accent (#C97A48 / #E07A3B)
  static const Color primaryDeep = Color(0xFFC97A48);

  /// Floating Action Button background (#392C25)
  static const Color fabBackground = Color(0xFF392C25);

  /// Active filter chip fill (#463830)
  static const Color chipActive = Color(0xFF463830);

  /// Inactive filter chip fill (75% #271E19)
  static const Color chipInactive = Color(0xBF271E19);

  // Story ring gradient tokens
  static const List<Color> storyRingActiveGradient = <Color>[
    Color(0xFFC97A48),
    Color(0xFFE0A364),
    Color(0xFFA85A2A),
    Color(0xFFC97A48),
  ];
  static const Color storyRingViewed = Color(0xFF3B2820);

  // ---------------------------------------------------------------------------
  // Typography Colors (Warm Sand & Cream)
  // ---------------------------------------------------------------------------
  /// Primary high-contrast text (#F5EEE8 / #F4EDE6)
  static const Color textPrimary = Color(0xFFF5EEE8);

  /// Secondary muted text for subtitles and timestamps (#9C897D / #998D84)
  static const Color textSecondary = Color(0xFF9C897D);

  /// Muted sand text (#C5B3A5 / #D6C7BC)
  static const Color textSand = Color(0xFFC5B3A5);

  /// Tertiary subtle text (#7D6B60 / #716760)
  static const Color textTertiary = Color(0xFF7D6B60);

  /// Disabled / placeholder text (#67564A)
  static const Color textDisabled = Color(0xFF67564A);

  // ---------------------------------------------------------------------------
  // Borders, Outlines & Dividers
  // ---------------------------------------------------------------------------
  /// Primary card border (#332720 / #35231C)
  static const Color border = Color(0xFF332720);

  /// Warm secondary border (#3D271D)
  static const Color borderWarm = Color(0xFF3D271D);

  /// Translucent subtle glass border (8% white)
  static const Color borderGlass = Color(0x14FFFFFF);

  /// Translucent glass dock border highlight (15% warm sand)
  static const Color borderGlassDock = Color(0x26F5EEE8);

  /// Very subtle border (4% white)
  static const Color borderSubtle = Color(0x0AFFFFFF);

  /// Amber border highlight
  static const Color borderGlow = Color(0x66E0A364);

  /// Standard divider line (4% white)
  static const Color divider = Color(0x0AFFFFFF);

  /// Warm divider (#35231C at 40% opacity)
  static const Color dividerWarm = Color(0x6635231C);

  // ---------------------------------------------------------------------------
  // Functional Status Colors
  // ---------------------------------------------------------------------------
  /// Unread notification count badge (#DF382B / #EA2E2E)
  static const Color badgeRed = Color(0xFFDF382B);

  /// Online user status dot (#10B981)
  static const Color statusOnline = Color(0xFF10B981);

  /// Warm amber online indicator used in Stitch chats home (#E87038)
  static const Color statusOnlineAmber = Color(0xFFE87038);

  /// Read receipt double-ticks (#509CF6 / #4FA8FF)
  static const Color checkBlue = Color(0xFF509CF6);

  /// Missed call alert (#E05C52)
  static const Color missedCall = Color(0xFFE05C52);

  /// Destructive action / block contact (#EF4444)
  static const Color destructive = Color(0xFFEF4444);

  /// Reaction pill background (90% #221912)
  static const Color reactionBackground = Color(0xE6221912);
}
