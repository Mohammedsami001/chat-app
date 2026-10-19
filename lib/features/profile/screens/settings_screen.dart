import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Settings & preferences screen placeholder.
/// Pushed above the main navigation shell.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
        title: const Text('Settings', style: AppTypography.screenTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        children: [
          _buildSettingsItem(
            icon: Icons.key_rounded,
            title: 'Account',
            subtitle: 'Security notifications, change number',
          ),
          const SizedBox(height: AppDimensions.spaceSm),
          _buildSettingsItem(
            icon: Icons.lock_outline_rounded,
            title: 'Privacy',
            subtitle: 'Block contacts, disappearing messages',
          ),
          const SizedBox(height: AppDimensions.spaceSm),
          _buildSettingsItem(
            icon: Icons.notifications_none_rounded,
            title: 'Notifications',
            subtitle: 'Message, group & call tones',
          ),
          const SizedBox(height: AppDimensions.spaceSm),
          _buildSettingsItem(
            icon: Icons.data_usage_rounded,
            title: 'Storage and Data',
            subtitle: 'Network usage, auto-download',
          ),
          const SizedBox(height: AppDimensions.spaceSm),
          _buildSettingsItem(
            icon: Icons.help_outline_rounded,
            title: 'Help',
            subtitle: 'Help center, contact us, privacy policy',
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return AppSurface(
      child: Row(
        children: [
          Container(
            width: 36.0,
            height: 36.0,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceContainerHigh,
            ),
            child: Icon(
              icon,
              size: AppDimensions.iconSm,
              color: AppColors.textSand,
            ),
          ),
          const SizedBox(width: AppDimensions.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.titleMedium),
                const SizedBox(height: 2.0),
                Text(
                  subtitle,
                  style: AppTypography.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
    );
  }
}
