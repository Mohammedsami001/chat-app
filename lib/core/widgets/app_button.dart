import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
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
    final Color backgroundColor;
    final Color foregroundColor;
    final BorderSide? borderSide;

    switch (variant) {
      case AppButtonVariant.primary:
        backgroundColor = AppColors.primary;
        foregroundColor = AppColors.background;
        borderSide = null;
      case AppButtonVariant.secondary:
        backgroundColor = AppColors.surfaceContainerHigh;
        foregroundColor = AppColors.textPrimary;
        borderSide = const BorderSide(color: AppColors.borderWarm);
      case AppButtonVariant.outline:
        backgroundColor = Colors.transparent;
        foregroundColor = AppColors.primary;
        borderSide = const BorderSide(color: AppColors.borderWarm);
      case AppButtonVariant.destructive:
        backgroundColor = AppColors.destructive.withValues(alpha: 0.12);
        foregroundColor = AppColors.destructive;
        borderSide = BorderSide(
          color: AppColors.destructive.withValues(alpha: 0.3),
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
