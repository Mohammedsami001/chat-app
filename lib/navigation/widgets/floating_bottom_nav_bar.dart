import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';
import '../../core/widgets/widgets.dart';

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
/// matching the Google Stitch design specifications across all four main tabs.
class FloatingBottomNavBar extends StatelessWidget {
  const FloatingBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.onFabPressed,
    this.fabTooltip = 'New action',
  });

  /// The index of the currently active navigation tab (0..3).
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
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480.0),
        child: Row(
          children: [
            // Floating Translucent Navigation Capsule
            Expanded(
              child: Container(
                height: AppDimensions.navBarHeight,
                decoration: BoxDecoration(
                  borderRadius: AppDimensions.borderRadiusPill,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.65),
                      blurRadius: 32.0,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: AppSurface(
                  blurSigma: 16.0,
                  backgroundColor: AppColors.surfaceGlass,
                  borderColor: AppColors.borderGlass,
                  borderRadius: AppDimensions.borderRadiusPill,
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(
                      destinations.length,
                      (index) => _buildTabItem(
                        context,
                        item: destinations[index],
                        index: index,
                        isSelected: currentIndex == index,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),

            // Separate Circular Floating Action Button
            Container(
              width: AppDimensions.fabSize,
              height: AppDimensions.fabSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.fabBackground,
                border: Border.all(color: AppColors.borderGlass),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.65),
                    blurRadius: 32.0,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: onFabPressed,
                  customBorder: const CircleBorder(),
                  hoverColor: AppColors.surfaceContainerHighest.withValues(
                    alpha: 0.5,
                  ),
                  splashColor: AppColors.primary.withValues(alpha: 0.25),
                  child: Tooltip(
                    message: fabTooltip,
                    child: const Center(
                      child: Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 26.0,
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
    required NavDestinationItem item,
    required int index,
    required bool isSelected,
  }) {
    final color = isSelected ? Colors.white : AppColors.textSecondary;
    final textStyle = isSelected
        ? AppTypography.tabLabelActive
        : AppTypography.tabLabel;
    final iconData = isSelected ? item.activeIcon : item.icon;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        borderRadius: AppDimensions.borderRadiusPill,
        child: InkWell(
          onTap: () => onTap(index),
          borderRadius: AppDimensions.borderRadiusPill,
          hoverColor: AppColors.surfaceContainerHigh.withValues(alpha: 0.4),
          splashColor: AppColors.primary.withValues(alpha: 0.15),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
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
                              color: AppColors.surfaceContainer,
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
                  style: textStyle.copyWith(color: color),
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
