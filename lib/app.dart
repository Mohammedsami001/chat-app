import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_theme_controller.dart';
import 'navigation/app_router.dart';

/// Root application widget configuring global theme and routing.
class ChatApp extends StatelessWidget {
  const ChatApp({super.key, this.router});

  /// Optional router instance for test isolation.
  final GoRouter? router;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppThemeController.instance,
      builder: (BuildContext context, _) {
        final currentMode = AppThemeController.instance.currentTheme;

        return MaterialApp.router(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.themeFor(currentMode),
          routerConfig: router ?? appRouter,
        );
      },
    );
  }
}
