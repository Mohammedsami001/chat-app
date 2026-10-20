import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

/// Specification for a navigation tab item in the floating bottom nav bar.
class NavDestinationItem {
  const NavDestinationItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    this.badgeColor,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final Color? badgeColor;
}

/// A floating capsule navigation bar with a separate circular Floating Action Button (FAB)
/// featuring a theme-adaptive translucent frosted-glass effect with subtle border, soft shadows,
/// and clear active tab accent styling across all main tabs.
class FloatingBottomNavBar extends StatelessWidget {
  const FloatingBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.onFabPressed,
    this.fabTooltip = 'New action',
  });

  /// The index of the currently active navigation tab.
  final int currentIndex;

  /// Triggered when the user taps any navigation tab.
  final ValueChanged<int> onTap;

  /// Triggered when the user taps the circular action button on the right.
  final VoidCallback? onFabPressed;

  /// Tooltip for the circular action button.
  final String fabTooltip;

  static const List<NavDestinationItem> destinations = <NavDestinationItem>[
    NavDestinationItem(
      label: 'Chats',
      icon: Icons.chat_bubble_outline_rounded,
      activeIcon: Icons.chat_bubble_rounded,
      badgeColor: AppColors.badgeRed,
    ),
    NavDestinationItem(
      label: 'Calls',
      icon: Icons.phone_outlined,
      activeIcon: Icons.phone_rounded,
    ),
    NavDestinationItem(
      label: 'Updates',
      icon: Icons.motion_photos_on_outlined,
      activeIcon: Icons.motion_photos_on_rounded,
      badgeColor: AppColors.primaryDeep,
    ),
    NavDestinationItem(
      label: 'Style',
      icon: Icons.palette_outlined,
      activeIcon: Icons.palette_rounded,
    ),
    NavDestinationItem(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520.0),
        child: Row(
          children: [
            // Floating Translucent Frosted Glass Navigation Capsule
            Expanded(
              child: Container(
                height: AppDimensions.navBarHeight,
                decoration: BoxDecoration(
                  borderRadius: AppDimensions.borderRadiusPill,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 24.0,
                      spreadRadius: -2.0,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 8.0,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: AppDimensions.borderRadiusPill,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18.0, sigmaY: 18.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      decoration: BoxDecoration(
                        color: themeColors.surfaceGlassDock,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: themeColors.dockGlassGradient,
                        ),
                        borderRadius: AppDimensions.borderRadiusPill,
                        border: Border.all(
                          color: themeColors.borderGlassDock,
                          width: 1.0,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(
                          destinations.length,
                          (index) => _buildTabItem(
                            context,
                            themeColors: themeColors,
                            item: destinations[index],
                            index: index,
                            isSelected: currentIndex == index,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),

            // Separate Circular Frosted Glass Floating Action Button
            Container(
              width: AppDimensions.fabSize,
              height: AppDimensions.fabSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.35),
                    blurRadius: 24.0,
                    spreadRadius: -2.0,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 8.0,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18.0, sigmaY: 18.0),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: themeColors.fabBackground.withValues(alpha: 0.85),
                      border: Border.all(
                        color: themeColors.borderGlassDock,
                        width: 1.0,
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(),
                      child: InkWell(
                        onTap: onFabPressed,
                        customBorder: const CircleBorder(),
                        hoverColor: themeColors.surfaceContainerHighest
                            .withValues(alpha: 0.5),
                        splashColor: themeColors.primary.withValues(
                          alpha: 0.25,
                        ),
                        child: Tooltip(
                          message: fabTooltip,
                          child: Center(
                            child: Icon(
                              Icons.add_rounded,
                              color: themeColors.fabForeground,
                              size: 26.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(
    BuildContext context, {
    required AppThemeColors themeColors,
    required NavDestinationItem item,
    required int index,
    required bool isSelected,
  }) {
    final color = isSelected
        ? themeColors.navSelected
        : themeColors.navUnselected;
    final textStyle = isSelected
        ? AppTypography.tabLabelActive.copyWith(
            color: themeColors.navSelected,
            fontWeight: FontWeight.w600,
          )
        : AppTypography.tabLabel.copyWith(
            color: themeColors.navUnselected,
            fontWeight: FontWeight.w500,
          );
    final iconData = isSelected ? item.activeIcon : item.icon;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        borderRadius: AppDimensions.borderRadiusPill,
        child: InkWell(
          onTap: () => onTap(index),
          borderRadius: AppDimensions.borderRadiusPill,
          hoverColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.35),
          splashColor: themeColors.primary.withValues(alpha: 0.15),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              color: isSelected
                  ? themeColors.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(iconData, size: AppDimensions.iconBase, color: color),
                    if (isSelected && item.badgeColor != null)
                      Positioned(
                        right: -1.0,
                        top: -1.0,
                        child: Container(
                          width: 6.0,
                          height: 6.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: item.badgeColor,
                            border: Border.all(
                              color: themeColors.surfaceContainer,
                              width: 1.0,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 3.0),
                Text(
                  item.label,
                  style: textStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
