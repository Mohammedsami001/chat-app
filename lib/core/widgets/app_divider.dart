import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// A theme-aware subtle divider matching Stitch divider specifications.
class AppDivider extends StatelessWidget {
  const AppDivider({
    super.key,
    this.color = AppColors.divider,
    this.thickness = 1.0,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.height = 1.0,
  });

  /// Factory for warm-tinted dividers used inside cards.
  const AppDivider.warm({
    super.key,
    this.indent = 12.0,
    this.endIndent = 12.0,
    this.thickness = 1.0,
    this.height = 1.0,
  }) : color = AppColors.dividerWarm;

  final Color color;
  final double thickness;
  final double indent;
  final double endIndent;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: color,
      thickness: thickness,
      indent: indent,
      endIndent: endIndent,
      height: height,
    );
  }
}
