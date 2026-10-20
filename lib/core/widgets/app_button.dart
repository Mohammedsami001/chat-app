import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_theme_colors.dart';
import '../theme/app_typography.dart';

enum AppButtonVariant { primary, secondary, outline, destructive }

/// A theme-aware pill action button (e.g., "Follow", "Message", or general actions).
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Widget? icon;
  final bool isLoading;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final Color backgroundColor;
    final Color foregroundColor;
    final BorderSide? borderSide;

    switch (variant) {
      case AppButtonVariant.primary:
        backgroundColor = themeColors.primary;
        foregroundColor = themeColors.background;
        borderSide = null;
      case AppButtonVariant.secondary:
        backgroundColor = themeColors.surfaceContainerHigh;
        foregroundColor = themeColors.textPrimary;
        borderSide = BorderSide(color: themeColors.borderWarm);
      case AppButtonVariant.outline:
        backgroundColor = Colors.transparent;
        foregroundColor = themeColors.primary;
        borderSide = BorderSide(color: themeColors.borderWarm);
      case AppButtonVariant.destructive:
        backgroundColor = themeColors.badgeRed.withValues(alpha: 0.12);
        foregroundColor = themeColors.badgeRed;
        borderSide = BorderSide(
          color: themeColors.badgeRed.withValues(alpha: 0.3),
        );
    }

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 14.0,
            height: 14.0,
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
            ),
          ),
          const SizedBox(width: AppDimensions.spaceSm),
        ] else if (icon != null) ...[
          IconTheme(
            data: IconThemeData(
              color: foregroundColor,
              size: AppDimensions.iconSm,
            ),
            child: icon!,
          ),
          const SizedBox(width: AppDimensions.spaceSm),
        ],
        Text(
          label,
          style: AppTypography.titleSmall.copyWith(
            color: foregroundColor,
            fontWeight: FontWeight.w600,
            fontSize: 13.0,
          ),
        ),
      ],
    );

    return Material(
      color: backgroundColor,
      shape: StadiumBorder(side: borderSide ?? BorderSide.none),
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        customBorder: const StadiumBorder(),
        hoverColor: Colors.white.withValues(alpha: 0.08),
        splashColor: Colors.white.withValues(alpha: 0.15),
        child: Padding(padding: padding, child: content),
      ),
    );
  }
}
