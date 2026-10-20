import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../models/user_profile.dart';

/// Card displaying the three profile information fields (Name, About, Phone)
/// with edit affordances matching Stitch Screen 08.
class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({
    super.key,
    required this.profile,
    this.onEditName,
    this.onEditAbout,
    this.onPhoneTap,
  });

  /// The user profile data.
  final UserProfile profile;

  /// Callback when editing name.
  final VoidCallback? onEditName;

  /// Callback when editing about.
  final VoidCallback? onEditAbout;

  /// Callback when tapping phone.
  final VoidCallback? onPhoneTap;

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
          // Row 1: Name
          _buildInfoRow(
            themeColors: themeColors,
            icon: Icons.person_outline_rounded,
            label: 'NAME',
            value: profile.name,
            onTap: onEditName,
            tooltip: 'Edit name',
          ),

          Divider(
            height: 1.0,
            thickness: 1.0,
            color: themeColors.borderSubtle,
            indent: 14.0,
            endIndent: 14.0,
          ),

          // Row 2: About
          _buildInfoRow(
            themeColors: themeColors,
            icon: Icons.info_outline_rounded,
            label: 'ABOUT',
            value: profile.about,
            onTap: onEditAbout,
            tooltip: 'Edit about',
          ),

          Divider(
            height: 1.0,
            thickness: 1.0,
            color: themeColors.borderSubtle,
            indent: 14.0,
            endIndent: 14.0,
          ),

          // Row 3: Phone
          _buildInfoRow(
            themeColors: themeColors,
            icon: Icons.phone_outlined,
            label: 'PHONE',
            value: profile.phoneNumber,
            onTap: onPhoneTap,
            tooltip: 'Phone details',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required AppThemeColors themeColors,
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback? onTap,
    required String tooltip,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.0),
        hoverColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.5),
        splashColor: themeColors.surfaceContainerHighest.withValues(alpha: 0.2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
          child: Row(
            children: [
              // Icon Container
              Container(
                width: 32.0,
                height: 32.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: themeColors.surfaceContainerHigh,
                  border: Border.all(color: themeColors.borderSubtle),
                ),
                child: Icon(icon, size: 16.0, color: themeColors.textPrimary),
              ),
              const SizedBox(width: 12.0),

              // Label and Value
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: AppTypography.caption.copyWith(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.8,
                        color: themeColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      value,
                      style: AppTypography.bodyMedium.copyWith(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: themeColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Edit Action Icon
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: tooltip,
                iconSize: 16.0,
                color: themeColors.textSecondary,
                onPressed: onTap,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 32.0,
                  minHeight: 32.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
