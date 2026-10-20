import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/call_record.dart';

/// A call history row matching the Google Stitch Calls design.
///
/// Displays contact avatar, name, call direction/type indicator, timestamp,
/// and a right-side phone or video action button with theme adaptation.
class CallHistoryTile extends StatelessWidget {
  const CallHistoryTile({
    super.key,
    required this.record,
    this.onTap,
    this.onAvatarTap,
    this.onCallAction,
  });

  /// The call record to display.
  final CallRecord record;

  /// Callback when the whole row is tapped.
  final VoidCallback? onTap;

  /// Callback when the contact avatar is tapped.
  final VoidCallback? onAvatarTap;

  /// Callback when the right-side call button (phone or video) is tapped.
  final VoidCallback? onCallAction;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final statusColor = record.isMissed
        ? AppColors.missedCall
        : themeColors.textSand;

    final directionIcon = record.direction == CallDirection.outgoing
        ? Icons.call_made_rounded
        : Icons.call_received_rounded;

    final actionIcon = record.type == CallType.voice
        ? Icons.phone_rounded
        : Icons.videocam_rounded;

    final actionTooltip = record.type == CallType.voice
        ? (record.isMissed ? 'Call ${record.name} back' : 'Call ${record.name}')
        : 'Video call ${record.name}';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      hoverColor: Colors.white.withValues(alpha: 0.04),
      splashColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.2),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceXs,
          vertical: 9.0,
        ),
        child: Row(
          children: [
            // Contact Avatar
            GestureDetector(
              onTap: onAvatarTap ?? onTap,
              child: AppAvatar(
                name: record.name,
                imageUrl: record.avatarUrl,
                size: AppDimensions.avatarMd,
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),

            // Name and Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    record.name,
                    style: AppTypography.titleMedium.copyWith(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w500,
                      color: themeColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3.0),
                  Row(
                    children: [
                      Icon(directionIcon, size: 14.0, color: statusColor),
                      const SizedBox(width: 5.0),
                      Expanded(
                        child: Text(
                          record.subtitle,
                          style: AppTypography.bodySmall.copyWith(
                            fontSize: 12.0,
                            color: statusColor,
                            fontWeight: record.isMissed
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: AppDimensions.spaceSm),

            // Right-side call action icon button
            AppIconButton(
              icon: Icon(actionIcon),
              tooltip: actionTooltip,
              size: 38.0,
              iconSize: 19.0,
              iconColor: themeColors.textSand,
              backgroundColor: Colors.transparent,
              borderColor: Colors.transparent,
              onPressed: onCallAction,
            ),
          ],
        ),
      ),
    );
  }
}
