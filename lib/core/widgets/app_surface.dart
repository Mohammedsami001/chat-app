import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

/// A theme-aware container surface with customizable corner radius,
/// subtle glass border, and optional glassmorphism blur effect.
class AppSurface extends StatelessWidget {
  const AppSurface({
    super.key,
    required this.child,
    this.padding = AppDimensions.paddingCard,
    this.margin,
    this.borderRadius = AppDimensions.borderRadiusBase,
    this.backgroundColor = AppColors.surface,
    this.borderColor = AppColors.border,
    this.borderWidth = 1.0,
    this.blurSigma = 0.0,
    this.onTap,
    this.width,
    this.height,
  });

  /// The widget placed inside the surface container.
  final Widget child;

  /// Internal padding.
  final EdgeInsetsGeometry padding;

  /// External margin.
  final EdgeInsetsGeometry? margin;

  /// Container border radius.
  final BorderRadius borderRadius;

  /// Surface fill color.
  final Color backgroundColor;

  /// Outline border color.
  final Color borderColor;

  /// Outline border width.
  final double borderWidth;

  /// Gaussian blur intensity for glassmorphism (0 disables blur).
  final double blurSigma;

  /// Optional tap callback.
  final VoidCallback? onTap;

  /// Optional fixed width.
  final double? width;

  /// Optional fixed height.
  final double? height;

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: blurSigma > 0 ? backgroundColor : backgroundColor,
        borderRadius: borderRadius,
        border: borderWidth > 0
            ? Border.all(color: borderColor, width: borderWidth)
            : null,
      ),
      child: child,
    );

    if (blurSigma > 0) {
      content = ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: content,
        ),
      );
    }

    if (onTap != null) {
      content = Material(
        color: Colors.transparent,
        borderRadius: borderRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          hoverColor: AppColors.surfaceContainerHigh.withValues(alpha: 0.5),
          splashColor: AppColors.primary.withValues(alpha: 0.1),
          child: content,
        ),
      );
    }

    if (margin != null) {
      content = Padding(padding: margin!, child: content);
    }

    return content;
  }
}
