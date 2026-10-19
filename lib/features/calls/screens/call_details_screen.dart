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
    final name = record?.name ?? 'Kira Lindegaard';
    final avatarUrl = record?.avatarUrl;
    final phoneNumber = record?.phoneNumber ?? '+45 81 92 34 56';
    final isMissed = record?.isMissed ?? false;
    final isOutgoing = record?.direction == CallDirection.outgoing;
    final isVideo = record?.type == CallType.video;

    final directionIcon = isOutgoing
        ? Icons.call_made_rounded
        : Icons.call_received_rounded;

    final iconColor = isMissed ? AppColors.missedCall : AppColors.textSand;

    final callTitle = isMissed
        ? 'Missed ${isVideo ? 'Video' : 'Voice'} Call'
        : '${isOutgoing ? 'Outgoing' : 'Incoming'} ${isVideo ? 'Video' : 'Voice'} Call';

    final detailsSubtitle = record != null
        ? '${record!.dateGroup}, ${record!.timestamp}${record!.durationText != null ? ' · ${record!.durationText}' : ''}'
        : 'Today, 8:42 PM · 14 mins 28 secs';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: AppIconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => context.pop(),
        ),
        leadingWidth: 56.0,
        title: const Text('Call Details', style: AppTypography.screenTitle),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'Options',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Call options (Delete log, Block contact)'),
                  duration: Duration(milliseconds: 1500),
                ),
              );
            },
          ),
          const SizedBox(width: AppDimensions.spaceBase),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  AppAvatar(
                    name: name,
                    imageUrl: avatarUrl,
                    size: AppDimensions.avatarXl,
                  ),
                  const SizedBox(height: AppDimensions.spaceMd),
                  Text(name, style: AppTypography.headerMedium),
                  const SizedBox(height: AppDimensions.spaceXs),
                  Text(phoneNumber, style: AppTypography.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spaceXl),
            AppSurface(
              child: Row(
                children: [
                  Icon(
                    directionIcon,
                    color: iconColor,
                    size: AppDimensions.iconBase,
                  ),
                  const SizedBox(width: AppDimensions.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(callTitle, style: AppTypography.titleMedium),
                        Text(detailsSubtitle, style: AppTypography.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
