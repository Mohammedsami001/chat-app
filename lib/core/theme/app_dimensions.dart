import 'package:flutter/material.dart';

/// Centralized layout metrics, spacing scale, corner radii, and component dimensions
/// derived from the Stitch design specifications.
abstract final class AppDimensions {
  AppDimensions._();

  // ---------------------------------------------------------------------------
  // Spacing Scale
  // ---------------------------------------------------------------------------
  static const double spaceNone = 0.0;
  static const double spaceXxs = 2.0;
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 12.0;
  static const double spaceBase = 16.0;
  static const double spaceLg = 20.0;
  static const double spaceXl = 24.0;
  static const double spaceXxl = 32.0;

  // Standard EdgeInsets helpers
  static const EdgeInsets paddingScreen = EdgeInsets.symmetric(
    horizontal: 16.0,
  );
  static const EdgeInsets paddingScreenHeader = EdgeInsets.fromLTRB(
    20.0,
    16.0,
    20.0,
    12.0,
  );
  static const EdgeInsets paddingCard = EdgeInsets.all(16.0);
  static const EdgeInsets paddingBubble = EdgeInsets.symmetric(
    horizontal: 14.0,
    vertical: 8.0,
  );
  static const EdgeInsets paddingChip = EdgeInsets.symmetric(
    horizontal: 14.0,
    vertical: 6.0,
  );

  // ---------------------------------------------------------------------------
  // Corner Radii
  // ---------------------------------------------------------------------------
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusBase = 16.0;
  static const double radiusLg = 20.0;
  static const double radiusXl = 24.0;
  static const double radiusPill = 9999.0;

  static const BorderRadius borderRadiusSm = BorderRadius.all(
    Radius.circular(radiusSm),
  );
  static const BorderRadius borderRadiusMd = BorderRadius.all(
    Radius.circular(radiusMd),
  );
  static const BorderRadius borderRadiusBase = BorderRadius.all(
    Radius.circular(radiusBase),
  );
  static const BorderRadius borderRadiusLg = BorderRadius.all(
    Radius.circular(radiusLg),
  );
  static const BorderRadius borderRadiusPill = BorderRadius.all(
    Radius.circular(radiusPill),
  );

  // Chat bubble directional border radius
  static const BorderRadius bubbleOutgoingRadius = BorderRadius.only(
    topLeft: Radius.circular(radiusBase),
    bottomLeft: Radius.circular(radiusBase),
    bottomRight: Radius.circular(radiusBase),
    topRight: Radius.circular(radiusXs),
  );

  static const BorderRadius bubbleIncomingRadius = BorderRadius.only(
    topRight: Radius.circular(radiusBase),
    bottomLeft: Radius.circular(radiusBase),
    bottomRight: Radius.circular(radiusBase),
    topLeft: Radius.circular(radiusXs),
  );

  // ---------------------------------------------------------------------------
  // Icon Sizes
  // ---------------------------------------------------------------------------
  static const double iconXs = 14.0;
  static const double iconSm = 16.0;
  static const double iconMd = 18.0;
  static const double iconBase = 20.0;
  static const double iconLg = 24.0;

  // ---------------------------------------------------------------------------
  // Component Dimensions
  // ---------------------------------------------------------------------------
  /// Floating navigation capsule bar height
  static const double navBarHeight = 62.0;

  /// Floating Action Button dimension
  static const double fabSize = 58.0;

  /// Circular header action button dimension
  static const double headerButtonSize = 40.0;

  /// Quick action button dimension (Calls stay connected)
  static const double quickActionIconSize = 32.0;

  /// Search bar height
  static const double searchBarHeight = 46.0;

  /// Chat message bubble maximum width ratio of viewport
  static const double chatBubbleMaxWidthFactor = 0.82;

  // ---------------------------------------------------------------------------
  // Avatar Dimensions
  // ---------------------------------------------------------------------------
  /// Small sender avatar in group chat feed
  static const double avatarXs = 24.0;

  /// Compact avatar
  static const double avatarSm = 36.0;

  /// Standard list avatar (Calls history, New chat contact)
  static const double avatarMd = 44.0;

  /// Primary chat conversation avatar (Chats home)
  static const double avatarBase = 48.0;

  /// Story carousel tile avatar
  static const double avatarLg = 56.0;

  /// Large profile avatar (Contact Info)
  static const double avatarXl = 96.0;

  /// Hero profile avatar (My Profile Screen)
  static const double avatar2Xl = 112.0;

  // ---------------------------------------------------------------------------
  // Media Collage Stack Dimensions (3-Photo Stack in Chat Feed)
  // ---------------------------------------------------------------------------
  static const double mediaStackWidth = 220.0;
  static const double mediaStackHeight = 170.0;
  static const double mediaCardSideWidth = 105.0;
  static const double mediaCardSideHeight = 135.0;
  static const double mediaCardCenterWidth = 125.0;
  static const double mediaCardCenterHeight = 165.0;
  static const double mediaCardLeftRotation = -0.122; // ~ -7 degrees in radians
  static const double mediaCardRightRotation = 0.105; // ~ +6 degrees in radians
}
