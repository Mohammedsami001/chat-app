import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// New contact form screen placeholder.
/// Pushed above the main navigation shell.
class NewContactScreen extends StatelessWidget {
  const NewContactScreen({super.key});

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
        title: const Text('New contact', style: AppTypography.screenTitle),
      ),
      body: const Center(
        child: Text(
          'New Contact Form Placeholder',
          style: AppTypography.titleMedium,
        ),
      ),
    );
  }
}
