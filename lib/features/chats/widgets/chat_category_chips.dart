import 'package:flutter/material.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../models/chat_category.dart';

/// Horizontal category filter chip bar for Chats Home matching the Ivory & Charcoal design.
///
/// Supports 'All', 'Favorites', 'Work', 'Groups', and 'Communities' with
/// reactive selection state and animated visual transitions.
class ChatCategoryChips extends StatelessWidget {
  const ChatCategoryChips({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  /// The currently active category.
  final ChatCategory selectedCategory;

  /// Callback when a category chip is tapped.
  final ValueChanged<ChatCategory> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return SizedBox(
      height: 38.0,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        itemCount: ChatCategory.values.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8.0),
        itemBuilder: (context, index) {
          final category = ChatCategory.values[index];
          final isSelected = category == selectedCategory;

          return _buildChip(context, themeColors, category, isSelected);
        },
      ),
    );
  }

  Widget _buildChip(
    BuildContext context,
    AppThemeColors themeColors,
    ChatCategory category,
    bool isSelected,
  ) {
    final backgroundColor = isSelected
        ? themeColors.chipActive
        : themeColors.chipInactive;

    final textColor = isSelected ? Colors.white : themeColors.textSecondary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppDimensions.borderRadiusPill,
        border: Border.all(
          color: isSelected ? themeColors.chipActive : themeColors.border,
          width: 1.0,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 4.0,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: AppDimensions.borderRadiusPill,
        child: InkWell(
          onTap: () => onCategorySelected(category),
          borderRadius: AppDimensions.borderRadiusPill,
          hoverColor: Colors.black.withValues(alpha: 0.04),
          splashColor: Colors.black.withValues(alpha: 0.08),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isSelected ? 16.0 : 14.0,
              vertical: 7.0,
            ),
            child: Center(
              child: Text(
                category.label,
                style: TextStyle(
                  color: textColor,
                  fontSize: 13.0,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  letterSpacing: -0.1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
