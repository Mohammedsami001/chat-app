import 'package:flutter/material.dart';

import '../theme/app_theme_colors.dart';

/// A theme-aware subtle divider matching Stitch divider specifications.
class AppDivider extends StatelessWidget {
  const AppDivider({
    super.key,
    this.color,
    this.thickness = 1.0,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.height = 1.0,
  }) : _isWarm = false;

  /// Factory for warm-tinted dividers used inside cards.
  const AppDivider.warm({
    super.key,
    this.color,
    this.indent = 12.0,
    this.endIndent = 12.0,
    this.thickness = 1.0,
    this.height = 1.0,
  }) : _isWarm = true;

  final Color? color;
  final bool _isWarm;
  final double thickness;
  final double indent;
  final double endIndent;
  final double height;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final effectiveColor =
        color ?? (_isWarm ? themeColors.dividerWarm : themeColors.divider);

    return Divider(
      color: effectiveColor,
      thickness: thickness,
      indent: indent,
      endIndent: endIndent,
      height: height,
    );
  }
}
