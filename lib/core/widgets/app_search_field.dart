import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_theme_colors.dart';
import '../theme/app_typography.dart';

/// A theme-aware search bar input matching the Stitch search input specification.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    this.controller,
    this.hintText = 'Search',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.autofocus = false,
    this.borderRadius = AppDimensions.borderRadiusPill,
    this.height = AppDimensions.searchBarHeight,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final bool autofocus;
  final BorderRadius borderRadius;
  final double height;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  late final TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_handleTextChange);
  }

  void _handleTextChange() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        color: themeColors.surfaceInput,
        borderRadius: widget.borderRadius,
        border: Border.all(color: themeColors.border),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            color: themeColors.textSecondary,
            size: AppDimensions.iconBase,
          ),
          const SizedBox(width: AppDimensions.spaceSm),
          Expanded(
            child: TextField(
              controller: _controller,
              autofocus: widget.autofocus,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              style: AppTypography.bodyMedium.copyWith(
                color: themeColors.textPrimary,
              ),
              cursorColor: themeColors.primary,
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintText: widget.hintText,
                hintStyle: AppTypography.bodyMedium.copyWith(
                  color: themeColors.textDisabled,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
          if (_hasText)
            GestureDetector(
              onTap: _clear,
              child: Container(
                width: 22.0,
                height: 22.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: themeColors.surfaceContainerHigh,
                ),
                child: Icon(
                  Icons.close_rounded,
                  size: 14.0,
                  color: themeColors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
