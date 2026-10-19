import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Call details screen placeholder.
/// Pushed above the main navigation shell.
class CallDetailsScreen extends StatelessWidget {
  const CallDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
            onPressed: () {},
          ),
          const SizedBox(width: AppDimensions.spaceBase),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        child: Column(
          children: [
            const Center(
              child: Column(
                children: [
                  AppAvatar(
                    name: 'Kira Lindegaard',
                    size: AppDimensions.avatarXl,
                  ),
                  SizedBox(height: AppDimensions.spaceMd),
                  Text('Kira Lindegaard', style: AppTypography.headerMedium),
                  SizedBox(height: AppDimensions.spaceXs),
                  Text('+45 81 92 34 56', style: AppTypography.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spaceXl),
            AppSurface(
              child: Row(
                children: [
                  const Icon(
                    Icons.call_received_rounded,
                    color: AppColors.textSand,
                    size: AppDimensions.iconBase,
                  ),
                  const SizedBox(width: AppDimensions.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Incoming Voice Call',
                          style: AppTypography.titleMedium,
                        ),
                        Text(
                          'Today, 8:42 PM · 14 mins 28 secs',
                          style: AppTypography.bodySmall,
                        ),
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
