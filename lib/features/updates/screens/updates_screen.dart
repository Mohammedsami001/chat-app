import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../navigation/app_routes.dart';

/// Main Updates destination screen.
/// Full layout and status updates will be implemented in subsequent phases.
class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Updates'),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            tooltip: 'Camera',
            onPressed: () {},
          ),
          const SizedBox(width: AppDimensions.spaceSm),
          AppIconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Text status',
            onPressed: () => context.pushNamed(AppRouteNames.createStatus),
          ),
          const SizedBox(width: AppDimensions.spaceBase),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          16.0,
          12.0,
          16.0,
          AppDimensions.navBarHeight + 40.0,
        ),
        children: [
          AppSurface(
            onTap: () => context.pushNamed(AppRouteNames.statusViewer),
            child: Row(
              children: [
                const AppAvatar(
                  name: 'Kira Lindegaard',
                  size: AppDimensions.avatarBase,
                  hasActiveStory: true,
                ),
                const SizedBox(width: AppDimensions.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kira Lindegaard',
                        style: AppTypography.titleMedium,
                      ),
                      const SizedBox(height: AppDimensions.spaceXs),
                      Text('12 minutes ago', style: AppTypography.bodySmall),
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
