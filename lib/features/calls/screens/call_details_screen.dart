import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/call_record.dart';

/// Call details screen.
/// Pushed above the main navigation shell.
class CallDetailsScreen extends StatelessWidget {
  const CallDetailsScreen({super.key, this.record});

  /// Optional call record passed via route extra.
  final CallRecord? record;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final name = record?.name ?? 'Kira Lindegaard';
    final avatarUrl = record?.avatarUrl;
    final phoneNumber = record?.phoneNumber ?? '+45 81 92 34 56';
    final isMissed = record?.isMissed ?? false;
    final isOutgoing = record?.direction == CallDirection.outgoing;
    final isVideo = record?.type == CallType.video;

    final directionIcon = isOutgoing
        ? Icons.call_made_rounded
        : Icons.call_received_rounded;

    final iconColor = isMissed ? AppColors.missedCall : themeColors.textSand;

    final callTitle = isMissed
        ? 'Missed ${isVideo ? 'Video' : 'Voice'} Call'
        : '${isOutgoing ? 'Outgoing' : 'Incoming'} ${isVideo ? 'Video' : 'Voice'} Call';

    final detailsSubtitle = record != null
        ? '${record!.dateGroup}, ${record!.timestamp}${record!.durationText != null ? ' · ${record!.durationText}' : ''}'
        : 'Today, 8:42 PM · 14 mins 28 secs';

    return Scaffold(
      backgroundColor: themeColors.background,
      appBar: AppBar(
        leading: AppIconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => context.pop(),
        ),
        leadingWidth: 56.0,
        title: Text(
          'Call Details',
          style: AppTypography.screenTitle.copyWith(
            color: themeColors.textPrimary,
          ),
        ),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'Options',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                    'Call options (Delete log, Block contact)',
                  ),
                  backgroundColor: themeColors.surfaceContainerHigh,
                  duration: const Duration(milliseconds: 1500),
                ),
              );
            },
          ),
          const SizedBox(width: AppDimensions.spaceMd),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        children: [
          // Contact Card with Avatar, Name, and Phone
          AppSurface(
            child: Column(
              children: [
                AppAvatar(name: name, imageUrl: avatarUrl, size: 72.0),
                const SizedBox(height: AppDimensions.spaceMd),
                Text(
                  name,
                  style: AppTypography.screenTitle.copyWith(
                    color: themeColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  phoneNumber,
                  style: AppTypography.bodySmall.copyWith(
                    color: themeColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceLg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppIconButton(
                      icon: const Icon(Icons.phone_rounded),
                      tooltip: 'Voice call',
                      onPressed: () {},
                    ),
                    const SizedBox(width: AppDimensions.spaceLg),
                    AppIconButton(
                      icon: const Icon(Icons.videocam_rounded),
                      tooltip: 'Video call',
                      onPressed: () {},
                    ),
                    const SizedBox(width: AppDimensions.spaceLg),
                    AppIconButton(
                      icon: const Icon(Icons.chat_bubble_outline_rounded),
                      tooltip: 'Message',
                      onPressed: () => context.pop(),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceLg),

          // Call Record Details Surface
          AppSurface(
            child: Row(
              children: [
                Icon(directionIcon, color: iconColor, size: 20.0),
                const SizedBox(width: AppDimensions.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        callTitle,
                        style: AppTypography.titleMedium.copyWith(
                          color: themeColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        detailsSubtitle,
                        style: AppTypography.bodySmall.copyWith(
                          color: themeColors.textSecondary,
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
    );
  }
}
