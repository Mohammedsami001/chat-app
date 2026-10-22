import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'navigation/app_router.dart';

/// Root application widget configuring global Ivory & Charcoal theme and routing.
class ChatApp extends StatelessWidget {
  const ChatApp({super.key, this.router});

  /// Optional router instance for test isolation.
  final GoRouter? router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      routerConfig: router ?? appRouter,
    );
  }
}
