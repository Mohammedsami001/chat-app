import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// An avatar with Google Stitch story rings:
/// - Active unviewed story ring (warm amber/ochre gradient)
/// - Viewed story ring (subdued espresso outline)
/// - User avatar with an add-status '+' badge
class StatusAvatar extends StatelessWidget {
  const StatusAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.isUser = false,
    this.hasActiveStory = false,
    this.isViewed = false,
    this.size = 48.0,
  });

  /// Name used for fallback initials.
  final String name;

  /// Remote profile photo URL.
  final String? imageUrl;

  /// Whether this represents the user's status avatar with the add badge.
  final bool isUser;

  /// Whether there is an unviewed active story (renders warm active ring).
  final bool hasActiveStory;

  /// Whether all stories have been viewed (renders subdued viewed ring).
  final bool isViewed;

  /// Avatar diameter in logical pixels.
  final double size;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    if (isUser) {
      return SizedBox(
        width: size,
        height: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // User Avatar
            AppAvatar(name: name, imageUrl: imageUrl, size: size),
            // Bottom-right Add badge
            Positioned(
              right: -1.0,
              bottom: -1.0,
              child: Container(
                width: 20.0,
                height: 20.0,
                decoration: BoxDecoration(
                  color: themeColors.accent,
                  shape: BoxShape.circle,
                  border: Border.all(color: themeColors.background, width: 2.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.4),
                      blurRadius: 4.0,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.add_rounded,
                    size: 14.0,
                    color: themeColors.backgroundDark,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (hasActiveStory) {
      // Active story ring with theme accent gradient
      return Container(
        width: size + 6.0,
        height: size + 6.0,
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
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: themeColors.background,
          ),
          padding: const EdgeInsets.all(2.0),
          child: AppAvatar(name: name, imageUrl: imageUrl, size: size - 3.0),
        ),
      );
    }

    if (isViewed) {
      // Subdued ring for viewed updates
      return Container(
        width: size + 6.0,
        height: size + 6.0,
        padding: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: themeColors.borderSubtle, width: 1.5),
        ),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: themeColors.background,
          ),
          padding: const EdgeInsets.all(2.0),
          child: AppAvatar(name: name, imageUrl: imageUrl, size: size - 4.0),
        ),
      );
    }

    // Default avatar without ring
    return AppAvatar(name: name, imageUrl: imageUrl, size: size);
  }
}
