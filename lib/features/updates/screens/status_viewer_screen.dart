import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Status viewer screen placeholder for inspecting contact updates/stories.
/// Pushed above the main navigation shell.
class StatusViewerScreen extends StatelessWidget {
  const StatusViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        title: const Row(
          children: [
            AppAvatar(name: 'Kira Lindegaard', size: AppDimensions.avatarSm),
            SizedBox(width: AppDimensions.spaceSm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Kira Lindegaard', style: AppTypography.titleMedium),
                Text('12 minutes ago', style: AppTypography.caption),
              ],
            ),
          ],
        ),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'Options',
            onPressed: () {},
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
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.motion_photos_on_outlined,
                      size: 64.0,
                      color: AppColors.primary,
                    ),
                    SizedBox(height: AppDimensions.spaceMd),
                    Text(
                      'Status Story View',
                      style: AppTypography.headerMedium,
                    ),
                    SizedBox(height: AppDimensions.spaceXs),
                    Text(
                      'Interactive story player will be implemented in Phase 4',
                      style: AppTypography.bodySmall,
                      textAlign: TextAlign.center,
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
