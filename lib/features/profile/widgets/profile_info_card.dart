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
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(AppDimensions.radiusBase),
        border: Border.all(color: AppColors.border),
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
            icon: Icons.person_outline_rounded,
            label: 'NAME',
            value: profile.name,
            onTap: onEditName,
            tooltip: 'Edit name',
          ),

          const Divider(
            height: 1.0,
            thickness: 1.0,
            color: AppColors.divider,
            indent: 14.0,
            endIndent: 14.0,
          ),

          // Row 2: About
          _buildInfoRow(
            icon: Icons.info_outline_rounded,
            label: 'ABOUT',
            value: profile.about,
            onTap: onEditAbout,
            tooltip: 'Edit about',
          ),

          const Divider(
            height: 1.0,
            thickness: 1.0,
            color: AppColors.divider,
            indent: 14.0,
            endIndent: 14.0,
          ),

          // Row 3: Phone
          _buildInfoRow(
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
        hoverColor: AppColors.surfaceContainerHigh.withValues(alpha: 0.5),
        splashColor: AppColors.surfaceContainerHighest.withValues(alpha: 0.2),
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
                  color: const Color(0xFF18100C),
                  border: Border.all(
                    color: AppColors.border.withValues(alpha: 0.6),
                  ),
                ),
                child: Icon(icon, size: 16.0, color: AppColors.textSand),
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
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      value,
                      style: AppTypography.bodyMedium.copyWith(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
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
                color: AppColors.textSecondary,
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
