import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/user_profile.dart';

/// Top profile header displaying the large avatar with edit badge,
/// name, masked phone number, and availability pill badge.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.profile, this.onEditAvatar});

  /// The user profile data.
  final UserProfile profile;

  /// Callback when the avatar or avatar edit badge is tapped.
  final VoidCallback? onEditAvatar;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Column(
      children: [
        // Large Avatar with Gradient Border and Edit Badge
        GestureDetector(
          onTap: onEditAvatar,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 112.0,
                height: 112.0,
                padding: const EdgeInsets.all(3.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      themeColors.accent.withValues(alpha: 0.4),
                      themeColors.surfaceContainer,
                      themeColors.backgroundDark,
                    ],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 16.0,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: AppAvatar(
                  name: profile.name,
                  imageUrl: profile.avatarUrl,
                  size: 106.0,
                ),
              ),
              // Floating Edit Button Badge on Avatar
              Positioned(
                bottom: 2.0,
                right: 2.0,
                child: Container(
                  width: 32.0,
                  height: 32.0,
                  decoration: BoxDecoration(
                    color: themeColors.surfaceContainerHigh,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: themeColors.borderSubtle,
                      width: 1.5,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black54,
                        blurRadius: 6.0,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.camera_alt_outlined,
                      size: 16.0,
                      color: themeColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16.0),

        // User Display Name
        Text(
          '${profile.name}\u200B',
          style: AppTypography.headerMedium.copyWith(
            fontSize: 24.0,
            fontWeight: FontWeight.w700,
            color: themeColors.textPrimary,
            letterSpacing: -0.3,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 4.0),

        // Masked Phone Number
        Text(
          profile.phoneNumber,
          style: AppTypography.bodySmall.copyWith(
            fontSize: 14.0,
            fontWeight: FontWeight.w500,
            color: themeColors.textSecondary,
            letterSpacing: 0.5,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 10.0),

        // Availability Pill Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.5),
          decoration: BoxDecoration(
            color: themeColors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            border: Border.all(color: themeColors.borderSubtle),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8.0,
                height: 8.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: themeColors.statusOnline,
                ),
              ),
              const SizedBox(width: 6.0),
              Text(
                profile.about,
                style: AppTypography.caption.copyWith(
                  fontSize: 12.0,
                  fontWeight: FontWeight.w500,
                  color: themeColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
