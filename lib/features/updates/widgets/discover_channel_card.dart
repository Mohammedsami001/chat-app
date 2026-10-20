import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/status_update.dart';

/// Channel discovery card matching the Google Stitch reference.
class DiscoverChannelCard extends StatelessWidget {
  const DiscoverChannelCard({
    super.key,
    required this.channel,
    this.onFollowToggle,
    this.onTap,
  });

  /// Channel model data.
  final UpdateChannel channel;

  /// Callback when Follow / Following button is pressed.
  final VoidCallback? onFollowToggle;

  /// Callback when the card is tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusBase),
        hoverColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.4),
        splashColor: themeColors.surfaceContainerHighest.withValues(alpha: 0.2),
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: themeColors.surfaceContainer.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(AppDimensions.radiusBase),
            border: Border.all(color: themeColors.borderSubtle),
          ),
          child: Row(
            children: [
              // Channel Avatar
              AppAvatar(
                name: channel.name,
                imageUrl: channel.avatarUrl,
                size: 44.0,
              ),
              const SizedBox(width: AppDimensions.spaceMd),

              // Title and Followers
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      channel.name,
                      style: AppTypography.titleMedium.copyWith(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: themeColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      channel.followerCount,
                      style: AppTypography.caption.copyWith(
                        fontSize: 12.0,
                        color: themeColors.textTertiary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppDimensions.spaceSm),

              // Follow / Following button
              OutlinedButton(
                onPressed: onFollowToggle,
                style: OutlinedButton.styleFrom(
                  backgroundColor: channel.isFollowing
                      ? themeColors.accent
                      : themeColors.surfaceContainerHigh,
                  foregroundColor: channel.isFollowing
                      ? themeColors.backgroundDark
                      : themeColors.textPrimary,
                  side: BorderSide(
                    color: channel.isFollowing
                        ? themeColors.accent
                        : themeColors.borderSubtle,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusPill,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14.0,
                    vertical: 8.0,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  channel.isFollowing ? 'Following' : 'Follow',
                  style: AppTypography.caption.copyWith(
                    fontSize: 12.0,
                    fontWeight: FontWeight.w600,
                    color: channel.isFollowing
                        ? themeColors.backgroundDark
                        : themeColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
