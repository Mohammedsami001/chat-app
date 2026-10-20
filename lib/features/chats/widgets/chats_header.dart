import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/app_icon_button.dart';
import '../../../navigation/app_routes.dart';

/// Top header bar for the Chats Home screen matching Google Stitch reference.
///
/// Features the bold 30px 'Chats' title along with three frosted circular
/// action buttons: Search, Camera, and More Options.
class ChatsHeader extends StatelessWidget {
  const ChatsHeader({super.key, this.onMorePressed});

  /// Optional callback when more options is pressed.
  final VoidCallback? onMorePressed;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Chats',
            style: TextStyle(
              fontSize: 30.0,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              color: themeColors.textPrimary,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIconButton(
                icon: const Icon(Icons.search_rounded),
                tooltip: 'Search',
                size: AppDimensions.headerButtonSize,
                iconSize: 18.0,
                onPressed: () => context.pushNamed(AppRouteNames.search),
              ),
              const SizedBox(width: AppDimensions.spaceSm),
              AppIconButton(
                icon: const Icon(Icons.camera_alt_outlined),
                tooltip: 'Camera',
                size: AppDimensions.headerButtonSize,
                iconSize: 18.0,
                onPressed: () => context.pushNamed(AppRouteNames.createStatus),
              ),
              const SizedBox(width: AppDimensions.spaceSm),
              AppIconButton(
                icon: const Icon(Icons.more_vert_rounded),
                tooltip: 'More options',
                size: AppDimensions.headerButtonSize,
                iconSize: 18.0,
                onPressed:
                    onMorePressed ??
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Options menu'),
                          duration: const Duration(seconds: 1),
                          backgroundColor: themeColors.surfaceContainerHigh,
                        ),
                      );
                    },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
