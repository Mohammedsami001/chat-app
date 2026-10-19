import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../navigation/app_routes.dart';

/// Main Profile destination screen.
/// Full layout and account preferences will be implemented in subsequent phases.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () => context.pushNamed(AppRouteNames.settings),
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
            onTap: () => context.pushNamed(AppRouteNames.editProfile),
            child: Row(
              children: [
                const AppAvatar(
                  name: 'Mohammed Sami',
                  size: AppDimensions.avatarBase,
                  showEditBadge: true,
                ),
                const SizedBox(width: AppDimensions.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mohammed Sami',
                        style: AppTypography.titleMedium,
                      ),
                      const SizedBox(height: AppDimensions.spaceXs),
                      Text(
                        '+91 XXXXX XXXXX · Available to chat',
                        style: AppTypography.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceMd),
          AppSurface(
            onTap: () => context.pushNamed(AppRouteNames.settings),
            child: Row(
              children: [
                Container(
                  width: 36.0,
                  height: 36.0,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surfaceContainerHigh,
                  ),
                  child: const Icon(
                    Icons.tune_rounded,
                    size: AppDimensions.iconSm,
                    color: AppColors.textSand,
                  ),
                ),
                const SizedBox(width: AppDimensions.spaceMd),
                const Expanded(
                  child: Text(
                    'Preferences & Settings',
                    style: AppTypography.titleSmall,
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
