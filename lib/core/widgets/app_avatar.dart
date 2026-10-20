import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// A theme-aware avatar supporting network/asset images with initials fallback,
/// online status indicator dot, story rings, and notification badges.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    this.imageUrl,
    this.assetPath,
    this.name,
    this.size = AppDimensions.avatarBase,
    this.isOnline = false,
    this.onlineColor,
    this.onlineAtTop = false,
    this.hasActiveStory = false,
    this.hasViewedStory = false,
    this.unreadCount,
    this.showEditBadge = false,
    this.onTap,
    this.onEditTap,
  });

  /// Remote image URL.
  final String? imageUrl;

  /// Local asset image path.
  final String? assetPath;

  /// Fallback name to extract 1 or 2 initials if no image is loaded.
  final String? name;

  /// Diameter of the avatar.
  final double size;

  /// Shows online status indicator dot.
  final bool isOnline;

  /// Color of the online indicator (defaults to AppColors.statusOnlineAmber).
  final Color? onlineColor;

  /// Whether to place the online dot at the top-right rather than bottom-right.
  final bool onlineAtTop;

  /// Renders a warm gradient active story ring around the avatar.
  final bool hasActiveStory;

  /// Renders a muted viewed story ring around the avatar.
  final bool hasViewedStory;

  /// Shows notification count badge at top-right.
  final int? unreadCount;

  /// Shows a circular edit pencil button at bottom-right (for user profile).
  final bool showEditBadge;

  /// Avatar tap callback.
  final VoidCallback? onTap;

  /// Edit button tap callback.
  final VoidCallback? onEditTap;

  String _getInitials(String? text) {
    if (text == null || text.trim().isEmpty) return '?';
    final parts = text.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0].substring(0, parts[0].length >= 2 ? 2 : 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    // Inner image widget with fallback
    Widget avatarContent;

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      avatarContent = Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        width: size,
        height: size,
        errorBuilder: (_, _, _) => _buildFallback(themeColors),
      );
    } else if (assetPath != null && assetPath!.isNotEmpty) {
      avatarContent = Image.asset(
        assetPath!,
        fit: BoxFit.cover,
        width: size,
        height: size,
        errorBuilder: (_, _, _) => _buildFallback(themeColors),
      );
    } else {
      avatarContent = _buildFallback(themeColors);
    }

    // Clip to circle
    Widget circleAvatar = ClipOval(child: avatarContent);

    // Apply story ring if specified
    if (hasActiveStory) {
      circleAvatar = Container(
        padding: const EdgeInsets.all(2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: SweepGradient(
            colors: [
              themeColors.accent,
              themeColors.accent.withValues(alpha: 0.5),
              themeColors.accent,
            ],
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: themeColors.background,
          ),
          child: circleAvatar,
        ),
      );
    } else if (hasViewedStory) {
      circleAvatar = Container(
        padding: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: themeColors.borderSubtle,
        ),
        child: Container(
          padding: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: themeColors.background,
          ),
          child: circleAvatar,
        ),
      );
    } else {
      // Default subtle outer border
      circleAvatar = Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: themeColors.borderSubtle),
        ),
        child: circleAvatar,
      );
    }

    // Wrap with stack for badges
    Widget finalWidget = Stack(
      clipBehavior: Clip.none,
      children: [
        circleAvatar,

        // Online status dot
        if (isOnline)
          Positioned(
            right: 0,
            top: onlineAtTop ? 0 : null,
            bottom: onlineAtTop ? null : 0,
            child: Container(
              width: size > 40 ? 12.0 : 9.0,
              height: size > 40 ? 12.0 : 9.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: onlineColor ?? themeColors.statusOnline,
                border: Border.all(
                  color: themeColors.background,
                  width: size > 40 ? 2.0 : 1.5,
                ),
              ),
            ),
          ),

        // Unread badge at top-right
        if (unreadCount != null && unreadCount! > 0)
          Positioned(
            right: -2,
            top: -2,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 5.0,
                vertical: 2.0,
              ),
              constraints: const BoxConstraints(
                minWidth: 18.0,
                minHeight: 18.0,
              ),
              decoration: BoxDecoration(
                color: themeColors.badgeRed,
                borderRadius: AppDimensions.borderRadiusPill,
                border: Border.all(color: themeColors.background, width: 1.5),
              ),
              child: Center(
                child: Text(
                  unreadCount! > 99 ? '99+' : unreadCount.toString(),
                  style: AppTypography.badge,
                ),
              ),
            ),
          ),

        // Edit button badge
        if (showEditBadge)
          Positioned(
            right: 2,
            bottom: 2,
            child: GestureDetector(
              onTap: onEditTap,
              child: Container(
                width: 30.0,
                height: 30.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: themeColors.surfaceContainerHigh,
                  border: Border.all(
                    color: themeColors.borderSubtle,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 6.0,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.edit_outlined,
                  size: 15.0,
                  color: themeColors.textPrimary,
                ),
              ),
            ),
          ),
      ],
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: finalWidget);
    }

    return finalWidget;
  }

  Widget _buildFallback(AppThemeColors themeColors) {
    final initials = _getInitials(name);
    final fontSize = (size * 0.38).clamp(10.0, 32.0);

    return Container(
      width: size,
      height: size,
      color: themeColors.surfaceContainerHigh,
      child: Center(
        child: initials != '?'
            ? Text(
                initials,
                style: AppTypography.titleMedium.copyWith(
                  fontSize: fontSize,
                  color: themeColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              )
            : Icon(
                Icons.person_rounded,
                size: size * 0.55,
                color: themeColors.textSecondary,
              ),
      ),
    );
  }
}
