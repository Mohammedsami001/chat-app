import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../models/chat_category.dart';

/// Horizontal category filter chip bar for Chats Home matching Google Stitch design.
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

          return _buildChip(category, isSelected);
        },
      ),
    );
  }

  Widget _buildChip(ChatCategory category, bool isSelected) {
    final backgroundColor = isSelected
        ? const Color(0xFF463830) // Stitch exact active chip background
        : const Color(0xBF271E19); // Stitch 75% #271E19 inactive background

    final textColor = isSelected
        ? Colors.white
        : const Color(0xFF9D8F85); // Stitch inactive text color

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppDimensions.borderRadiusPill,
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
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
          hoverColor: AppColors.surfaceContainerHigh.withValues(alpha: 0.4),
          splashColor: AppColors.primary.withValues(alpha: 0.15),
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
