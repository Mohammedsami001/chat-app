import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/status_update.dart';
import 'status_avatar.dart';

/// A status row item matching the Google Stitch Updates design.
class StatusTile extends StatelessWidget {
  const StatusTile({
    super.key,
    required this.status,
    this.isUser = false,
    this.onTap,
    this.onOptionsTap,
  });

  /// The status update data.
  final StatusUpdate status;

  /// Whether this row represents "My status".
  final bool isUser;

  /// Callback when the row is tapped.
  final VoidCallback? onTap;

  /// Callback when the options button is tapped (for user status).
  final VoidCallback? onOptionsTap;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    final titleColor = status.isViewed
        ? themeColors.textSecondary
        : themeColors.textPrimary;

    final subtitleColor = status.isViewed
        ? themeColors.textTertiary
        : themeColors.textSecondary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusBase),
        hoverColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.5),
        splashColor: themeColors.surfaceContainerHighest.withValues(alpha: 0.3),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 9.0),
          child: Row(
            children: [
              // Avatar with appropriate ring or plus badge
              StatusAvatar(
                name: status.name,
                imageUrl: status.avatarUrl,
                isUser: isUser,
                hasActiveStory: !isUser && !status.isViewed,
                isViewed: !isUser && status.isViewed,
                size: 46.0,
              ),
              const SizedBox(width: 14.0),

              // Title and timestamp
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      status.name,
                      style: AppTypography.titleMedium.copyWith(
                        fontSize: 15.0,
                        fontWeight: status.isViewed
                            ? FontWeight.w500
                            : FontWeight.w600,
                        color: titleColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      status.timestamp,
                      style: AppTypography.bodySmall.copyWith(
                        fontSize: 13.0,
                        color: subtitleColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Optional options button for My status
              if (isUser && onOptionsTap != null)
                AppIconButton(
                  icon: const Icon(Icons.more_horiz_rounded),
                  tooltip: 'Status settings',
                  size: 34.0,
                  iconSize: 18.0,
                  iconColor: themeColors.textTertiary,
                  backgroundColor: Colors.transparent,
                  borderColor: Colors.transparent,
                  onPressed: onOptionsTap,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
