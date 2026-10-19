import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Edit profile screen placeholder.
/// Pushed above the main navigation shell.
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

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
        title: const Text('Edit Profile', style: AppTypography.screenTitle),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              'Save',
              style: AppTypography.titleSmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spaceSm),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        children: [
          const Center(
            child: Stack(
              children: [
                AppAvatar(name: 'Mohammed Sami', size: AppDimensions.avatarXl),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 16.0,
                    backgroundColor: AppColors.primary,
                    child: Icon(
                      Icons.camera_alt_rounded,
                      size: 16.0,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXl),
          AppSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Name', style: AppTypography.caption),
                const SizedBox(height: AppDimensions.spaceXs),
                const Text('Mohammed Sami', style: AppTypography.titleMedium),
                const SizedBox(height: AppDimensions.spaceMd),
                const AppDivider(),
                const SizedBox(height: AppDimensions.spaceMd),
                const Text('About', style: AppTypography.caption),
                const SizedBox(height: AppDimensions.spaceXs),
                Text('Available to chat', style: AppTypography.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
