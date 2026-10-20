import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../models/settings_item.dart';

/// Card containing the 6 settings rows matching Stitch Screen 08.
class SettingsListCard extends StatelessWidget {
  const SettingsListCard({super.key, required this.items, this.onItemTap});

  /// The list of settings items to render.
  final List<SettingsItem> items;

  /// Callback when a settings item is tapped.
  final ValueChanged<SettingsItem>? onItemTap;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Container(
      decoration: BoxDecoration(
        color: themeColors.surfaceCard,
        borderRadius: BorderRadius.circular(AppDimensions.radiusBase),
        border: Border.all(color: themeColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            _buildSettingsRow(context, themeColors, items[i]),
            if (i < items.length - 1)
              Divider(
                height: 1.0,
                thickness: 1.0,
                color: themeColors.borderSubtle,
                indent: 58.0,
                endIndent: 14.0,
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildSettingsRow(
    BuildContext context,
    AppThemeColors themeColors,
    SettingsItem item,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onItemTap?.call(item),
        borderRadius: BorderRadius.circular(12.0),
        hoverColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.5),
        splashColor: themeColors.surfaceContainerHighest.withValues(alpha: 0.2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
          child: Row(
            children: [
              // Icon Box
              Container(
                width: 36.0,
                height: 36.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: themeColors.surfaceContainerHigh,
                  border: Border.all(color: themeColors.borderSubtle),
                ),
                child: Icon(
                  item.icon,
                  size: 18.0,
                  color: themeColors.textPrimary,
                ),
              ),
              const SizedBox(width: 14.0),

              // Title and Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.title,
                      style: AppTypography.titleMedium.copyWith(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: themeColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      item.subtitle,
                      style: AppTypography.caption.copyWith(
                        fontSize: 12.0,
                        color: themeColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8.0),

              // Chevron Right
              Icon(
                Icons.chevron_right_rounded,
                size: 20.0,
                color: themeColors.textTertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
