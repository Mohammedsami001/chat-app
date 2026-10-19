import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/status_update.dart';

/// Status viewer screen placeholder for inspecting contact updates/stories.
/// Pushed above the main navigation shell.
class StatusViewerScreen extends StatelessWidget {
  const StatusViewerScreen({super.key, this.status});

  /// Optional status update to display.
  final StatusUpdate? status;

  @override
  Widget build(BuildContext context) {
    final name = status?.name ?? 'Kira Lindegaard';
    final avatarUrl = status?.avatarUrl;
    final timestamp = status?.timestamp ?? '12 minutes ago';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: AppIconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => context.pop(),
        ),
        leadingWidth: 56.0,
        title: Row(
          children: [
            AppAvatar(
              name: name,
              imageUrl: avatarUrl,
              size: AppDimensions.avatarSm,
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: AppTypography.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    timestamp,
                    style: AppTypography.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'Options',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Status options (Mute, Report, Share)'),
                  duration: Duration(milliseconds: 1500),
                ),
              );
            },
          ),
          const SizedBox(width: AppDimensions.spaceBase),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceLg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                height: 380.0,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: AppDimensions.borderRadiusBase,
                  border: Border.all(color: AppColors.borderGlass),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.motion_photos_on_outlined,
                      size: 64.0,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: AppDimensions.spaceMd),
                    const Text(
                      'Status Story View',
                      style: AppTypography.headerMedium,
                    ),
                    const SizedBox(height: AppDimensions.spaceXs),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        '$name · Posted $timestamp',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
