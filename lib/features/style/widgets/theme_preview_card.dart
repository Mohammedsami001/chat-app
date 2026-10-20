import 'package:flutter/material.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/theme/app_theme_mode.dart';
import '../../../core/theme/app_typography.dart';

/// A polished interactive theme preview card showcasing a miniature representation
/// of the theme's actual background, incoming/outgoing message bubbles, and accent.
class ThemePreviewCard extends StatelessWidget {
  const ThemePreviewCard({
    super.key,
    required this.mode,
    required this.isSelected,
    required this.onSelect,
  });

  /// The theme mode represented by this preview card.
  final AppThemeMode mode;

  /// Whether this theme is currently active.
  final bool isSelected;

  /// Callback triggered when the card is tapped.
  final ValueChanged<AppThemeMode> onSelect;

  AppThemeColors _getColorsForMode(AppThemeMode mode) {
    return switch (mode) {
      AppThemeMode.espresso => AppThemeColors.espresso,
      AppThemeMode.midnightBlue => AppThemeColors.midnightBlue,
      AppThemeMode.obsidianAmoled => AppThemeColors.obsidianAmoled,
    };
  }

  @override
  Widget build(BuildContext context) {
    final previewColors = _getColorsForMode(mode);
    final activeThemeColors = AppThemeColors.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: activeThemeColors.surface,
        borderRadius: AppDimensions.borderRadiusLg,
        border: Border.all(
          color: isSelected
              ? activeThemeColors.primary
              : activeThemeColors.border,
          width: isSelected ? 2.0 : 1.0,
        ),
        boxShadow: [
          if (isSelected)
            BoxShadow(
              color: activeThemeColors.primary.withValues(alpha: 0.22),
              blurRadius: 16.0,
              spreadRadius: 1.0,
              offset: const Offset(0, 4),
            )
          else
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 8.0,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: AppDimensions.borderRadiusLg,
        child: InkWell(
          onTap: () => onSelect(mode),
          borderRadius: AppDimensions.borderRadiusLg,
          hoverColor: activeThemeColors.surfaceContainerHigh.withValues(
            alpha: 0.4,
          ),
          splashColor: previewColors.primary.withValues(alpha: 0.15),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header: Title, Default Badge, and Selected Radio Indicator
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Accent dot indicator
                    Container(
                      width: 12.0,
                      height: 12.0,
                      decoration: BoxDecoration(
                        color: previewColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: previewColors.primary.withValues(alpha: 0.4),
                            blurRadius: 6.0,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10.0),

                    // Theme Name
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            mode.displayName,
                            style: AppTypography.titleMedium.copyWith(
                              color: activeThemeColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (mode == AppThemeMode.espresso) ...[
                            const SizedBox(width: 8.0),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6.0,
                                vertical: 2.0,
                              ),
                              decoration: BoxDecoration(
                                color: previewColors.primary.withValues(
                                  alpha: 0.15,
                                ),
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  color: previewColors.primary.withValues(
                                    alpha: 0.3,
                                  ),
                                  width: 0.5,
                                ),
                              ),
                              child: Text(
                                'Default',
                                style: TextStyle(
                                  fontSize: 10.0,
                                  fontWeight: FontWeight.w600,
                                  color: previewColors.primary,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Selected Indicator Badge
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 24.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? activeThemeColors.primary
                            : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? activeThemeColors.primary
                              : activeThemeColors.textTertiary,
                          width: 1.5,
                        ),
                      ),
                      child: isSelected
                          ? Icon(
                              Icons.check_rounded,
                              size: 16.0,
                              color: activeThemeColors.background,
                            )
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 6.0),

                // Theme Subtitle
                Text(
                  mode.subtitle,
                  style: AppTypography.bodySmall.copyWith(
                    color: activeThemeColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12.0),

                // Miniature Theme Visual Preview Box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: previewColors.background,
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(color: previewColors.border, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      // Miniature Incoming Message Bubble
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 6.0,
                          ),
                          decoration: BoxDecoration(
                            color: previewColors.bubbleIncoming,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(4.0),
                              topRight: Radius.circular(10.0),
                              bottomLeft: Radius.circular(10.0),
                              bottomRight: Radius.circular(10.0),
                            ),
                            border: Border.all(
                              color: previewColors.borderSubtle,
                              width: 1.0,
                            ),
                          ),
                          child: Text(
                            'Incoming message sample',
                            style: TextStyle(
                              fontSize: 11.0,
                              color: previewColors.bubbleIncomingText,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6.0),

                      // Miniature Outgoing Message Bubble with Accent
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 6.0,
                          ),
                          decoration: BoxDecoration(
                            color: previewColors.bubbleOutgoing,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10.0),
                              topRight: Radius.circular(4.0),
                              bottomLeft: Radius.circular(10.0),
                              bottomRight: Radius.circular(10.0),
                            ),
                            border: Border.all(
                              color: previewColors.borderSubtle,
                              width: 1.0,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Outgoing message',
                                style: TextStyle(
                                  fontSize: 11.0,
                                  color: previewColors.bubbleOutgoingText,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 4.0),
                              Icon(
                                Icons.done_all_rounded,
                                size: 12.0,
                                color: previewColors.checkBlue,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8.0),

                      // Miniature Accent & Dock Bar Preview
                      Container(
                        height: 18.0,
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        decoration: BoxDecoration(
                          color: previewColors.surfaceGlassDock,
                          borderRadius: BorderRadius.circular(10.0),
                          border: Border.all(
                            color: previewColors.borderGlassDock,
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 20.0,
                              height: 4.0,
                              decoration: BoxDecoration(
                                color: previewColors.primary,
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            ),
                            Container(
                              width: 12.0,
                              height: 4.0,
                              decoration: BoxDecoration(
                                color: previewColors.textDisabled,
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            ),
                            Container(
                              width: 12.0,
                              height: 4.0,
                              decoration: BoxDecoration(
                                color: previewColors.textDisabled,
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
