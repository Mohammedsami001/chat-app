import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../navigation/app_routes.dart';

/// Main Calls destination screen.
/// Full layout and call history data will be implemented in subsequent phases.
class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Calls'),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.search_rounded),
            tooltip: 'Search calls',
            onPressed: () => context.pushNamed(AppRouteNames.search),
          ),
          const SizedBox(width: AppDimensions.spaceSm),
          AppIconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'More options',
            onPressed: () {},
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
            onTap: () => context.pushNamed(AppRouteNames.callDetails),
            child: Row(
              children: [
                const AppAvatar(
                  name: 'Kira Lindegaard',
                  size: AppDimensions.avatarMd,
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
                      Row(
                        children: [
                          const Icon(
                            Icons.call_received_rounded,
                            size: 14.0,
                            color: AppColors.textSand,
                          ),
                          const SizedBox(width: AppDimensions.spaceXs),
                          Text(
                            'Incoming voice call · 8:42 PM',
                            style: AppTypography.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                AppIconButton(
                  size: 36.0,
                  iconSize: 18.0,
                  icon: const Icon(Icons.phone_rounded),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
