import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_typography.dart';

/// A theme-aware filter chip matching the horizontal category tabs
/// seen in Chats Home, Calls, and Search screens.
class AppFilterChip extends StatelessWidget {
  const AppFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    this.onTap,
    this.count,
  });

  /// The category name (e.g., "All", "Missed", "Work", "Media").
  final String label;

  /// Whether this chip is currently selected.
  final bool isSelected;

  /// Tap callback.
  final VoidCallback? onTap;

  /// Optional badge counter next to label.
  final int? count;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isSelected
        ? AppColors.chipActive
        : AppColors.chipInactive;
    final borderColor = isSelected
        ? AppColors.borderGlow.withValues(alpha: 0.3)
        : AppColors.border;
    final textStyle = isSelected
        ? AppTypography.chipLabelActive
        : AppTypography.chipLabel;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppDimensions.borderRadiusPill,
        border: Border.all(color: borderColor),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 8.0,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: AppDimensions.borderRadiusPill,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppDimensions.borderRadiusPill,
          hoverColor: AppColors.surfaceContainerHigh.withValues(alpha: 0.4),
          splashColor: AppColors.primary.withValues(alpha: 0.15),
          child: Padding(
            padding: AppDimensions.paddingChip,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: textStyle),
                if (count != null) ...[
                  const SizedBox(width: AppDimensions.spaceXs),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6.0,
                      vertical: 1.0,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withValues(alpha: 0.25)
                          : AppColors.surfaceContainerHighest,
                      borderRadius: AppDimensions.borderRadiusPill,
                    ),
                    child: Text(
                      count.toString(),
                      style: AppTypography.caption.copyWith(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
