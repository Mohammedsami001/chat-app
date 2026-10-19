import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

/// A circular header or action icon button matching the frosted circular
/// button style used throughout Stitch designs.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = AppDimensions.headerButtonSize,
    this.iconSize = AppDimensions.iconBase,
    this.iconColor = AppColors.textSand,
    this.backgroundColor = AppColors.surfaceButton,
    this.borderColor = AppColors.borderSubtle,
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

  /// Icon color.
  final Color iconColor;

  /// Button background color.
  final Color backgroundColor;

  /// Button border outline color.
  final Color borderColor;

  /// Optional accessibility tooltip.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    Widget button = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor,
        border: Border.all(color: borderColor),
      ),
      child: Center(
        child: IconTheme(
          data: IconThemeData(color: iconColor, size: iconSize),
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
          hoverColor: AppColors.surfaceContainerHigh.withValues(alpha: 0.6),
          splashColor: AppColors.primary.withValues(alpha: 0.2),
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
