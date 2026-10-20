import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Media viewer screen placeholder for inspecting full-screen shared media and collages.
/// Pushed above the main navigation shell.
class MediaViewerScreen extends StatelessWidget {
  const MediaViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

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
        title: const Text('Media', style: AppTypography.screenTitle),
        actions: [
          AppIconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'Share',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Share media simulation'),
                  duration: Duration(milliseconds: 1500),
                ),
              );
            },
          ),
          const SizedBox(width: AppDimensions.spaceXs),
          AppIconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'More',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Media options (Save to gallery, Set as wallpaper)',
                  ),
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
                height: 320.0,
                decoration: BoxDecoration(
                  color: themeColors.surfaceCard,
                  borderRadius: AppDimensions.borderRadiusBase,
                  border: Border.all(color: themeColors.borderSubtle),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.photo_library_outlined,
                      size: 64.0,
                      color: themeColors.textSecondary,
                    ),
                    const SizedBox(height: AppDimensions.spaceMd),
                    const Text(
                      'Media Viewer',
                      style: AppTypography.headerMedium,
                    ),
                    const SizedBox(height: AppDimensions.spaceXs),
                    const Text(
                      'Shared photos, videos, and media archive',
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
