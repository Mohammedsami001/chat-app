import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_theme_colors.dart';

/// A circular header or action icon button matching the frosted circular
/// button style used throughout Stitch designs.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = AppDimensions.headerButtonSize,
    this.iconSize = AppDimensions.iconBase,
    this.iconColor,
    this.backgroundColor,
    this.borderColor,
    this.tooltip,
  });

  /// The icon widget or IconData to display.
  final Widget icon;

  /// Triggered on tap.
  final VoidCallback? onPressed;

  /// Overall circular button diameter.
  final double size;

  /// Icon size.
  final double iconSize;

  /// Icon color (defaults to [AppThemeColors.textPrimary]).
  final Color? iconColor;

  /// Button background color (defaults to [AppThemeColors.surfaceButton]).
  final Color? backgroundColor;

  /// Button border outline color (defaults to [AppThemeColors.borderSubtle]).
  final Color? borderColor;

  /// Optional accessibility tooltip.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final effectiveIconColor = iconColor ?? themeColors.textPrimary;
    final effectiveBg = backgroundColor ?? themeColors.surfaceButton;
    final effectiveBorder = borderColor ?? themeColors.borderSubtle;

    Widget button = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: effectiveBg,
        border: Border.all(color: effectiveBorder),
      ),
      child: Center(
        child: IconTheme(
          data: IconThemeData(color: effectiveIconColor, size: iconSize),
          child: icon,
        ),
      ),
    );

    if (onPressed != null) {
      button = Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          hoverColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.6),
          splashColor: themeColors.primary.withValues(alpha: 0.2),
          child: button,
        ),
      );
    }

    if (tooltip != null) {
      button = Tooltip(message: tooltip!, child: button);
    }

    return button;
  }
}
