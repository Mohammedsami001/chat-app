import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/settings_item.dart';

/// Settings & preferences screen.
/// Pushed above the main navigation shell.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showSettingNotice(BuildContext context, String title) {
    final themeColors = AppThemeColors.of(context);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: themeColors.surfaceDialog,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: BorderSide(color: themeColors.borderSubtle),
        ),
        margin: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 24.0),
        duration: const Duration(seconds: 2),
        content: Text(
          '$title settings (Local placeholder)',
          style: TextStyle(color: themeColors.textPrimary),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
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
          for (final item in SettingsItem.defaultItems) ...[
            AppSurface(
              onTap: () => _showSettingNotice(context, item.title),
              child: Row(
                children: [
                  Container(
                    width: 36.0,
                    height: 36.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: themeColors.surfaceContainerHigh,
                    ),
                    child: Icon(
                      item.icon,
                      size: AppDimensions.iconSm,
                      color: themeColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: AppTypography.titleMedium),
                        const SizedBox(height: 2.0),
                        Text(
                          item.subtitle,
                          style: AppTypography.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: themeColors.textTertiary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spaceSm),
          ],
        ],
      ),
    );
  }
}
