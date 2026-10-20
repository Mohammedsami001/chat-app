import 'package:flutter/material.dart';

import '../../../core/theme/app_theme_colors.dart';

/// Reusable setting row item matching the Stitch Contact Information style
/// and dynamically adapting to the active application theme.
class ContactSettingsTile extends StatelessWidget {
  const ContactSettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.trailingText,
    this.showChevron = true,
    this.onTap,
    this.isDestructive = false,
  });

  /// Leading icon.
  final IconData icon;

  /// Primary label text.
  final String title;

  /// Optional secondary description (e.g. for Encryption).
  final String? subtitle;

  /// Custom trailing widget (e.g. Switch).
  final Widget? trailing;

  /// Optional text displayed next to chevron (e.g. 'Off').
  final String? trailingText;

  /// Whether to display a trailing chevron when trailing widget is null.
  final bool showChevron;

  /// Action when tapped.
  final VoidCallback? onTap;

  /// Highlights title and icon in red accent for danger zone actions.
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    final titleColor = isDestructive
        ? themeColors.badgeRed
        : themeColors.textPrimary;

    final iconColor = isDestructive
        ? themeColors.badgeRed
        : themeColors.textSecondary;

    return InkWell(
      onTap: onTap,
      splashColor: themeColors.primary.withValues(alpha: 0.1),
      highlightColor: Colors.white.withValues(alpha: 0.04),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            // Leading Icon
            Icon(icon, size: 20.0, color: iconColor),
            const SizedBox(width: 14.0),

            // Title & Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: titleColor,
                      letterSpacing: -0.1,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2.0),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.normal,
                        color: themeColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Trailing
            if (trailing != null)
              trailing!
            else if (trailingText != null || showChevron)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (trailingText != null) ...[
                    Text(
                      trailingText!,
                      style: TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.normal,
                        color: themeColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                  ],
                  if (showChevron)
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 18.0,
                      color: themeColors.textTertiary,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
