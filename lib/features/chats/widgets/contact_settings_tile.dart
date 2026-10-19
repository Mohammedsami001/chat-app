import 'package:flutter/material.dart';

/// Reusable setting row item matching the Stitch Contact Information style.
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
    final titleColor = isDestructive
        ? const Color(0xFFF87171) // red-400
        : const Color(0xFFF6EFEB); // brand.textPrimary

    final iconColor = isDestructive
        ? const Color(0xFFF87171)
        : const Color(0xFF9A8E85); // brand.textSecondary

    return InkWell(
      onTap: onTap,
      splashColor: const Color(0x0DFFFFFF),
      highlightColor: const Color(0x08FFFFFF),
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
                      style: const TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF9A8E85),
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
                      style: const TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF9A8E85),
                      ),
                    ),
                    const SizedBox(width: 4.0),
                  ],
                  if (showChevron)
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 18.0,
                      color: Color(0xFF716760),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
