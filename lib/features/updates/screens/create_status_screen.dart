import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Create status update screen placeholder.
/// Pushed above the main navigation shell.
class CreateStatusScreen extends StatelessWidget {
  const CreateStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
      appBar: AppBar(
        leading: AppIconButton(
          icon: const Icon(Icons.close_rounded),
          tooltip: 'Close',
          onPressed: () => context.pop(),
        ),
        leadingWidth: 56.0,
        title: const Text('Add Status', style: AppTypography.screenTitle),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceLg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.edit_note_rounded,
                size: 64.0,
                color: themeColors.textSecondary,
              ),
              const SizedBox(height: AppDimensions.spaceMd),
              const Text(
                'Create Status Update',
                style: AppTypography.headerMedium,
              ),
              const SizedBox(height: AppDimensions.spaceSm),
              Text(
                'Type a status or upload a photo/video update',
                style: AppTypography.bodySmall,
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppButton(
                    label: 'Camera',
                    icon: const Icon(Icons.camera_alt_rounded),
                    variant: AppButtonVariant.secondary,
                    onPressed: () {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Camera capture simulation: Photo attached to status.',
                          ),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: AppDimensions.spaceMd),
                  AppButton(
                    label: 'Text Status',
                    icon: const Icon(Icons.text_fields_rounded),
                    onPressed: () {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Text status simulation: Status updated locally.',
                          ),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
