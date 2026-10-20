import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../navigation/app_routes.dart';
import '../models/settings_item.dart';
import '../models/user_profile.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_info_card.dart';
import '../widgets/settings_list_card.dart';

/// Main Profile destination screen matching Google Stitch design export.
///
/// Features:
/// - Sticky header with title and more options action
/// - Profile identity section with large avatar, name, masked phone number,
///   and availability pill badge
/// - Profile information card with editable Name, About, and read-only Phone
/// - Settings section with the 6 standard Stitch rows (Account, Privacy, Chats,
///   Notifications, Storage and data, Help)
/// - App version label at bottom
/// - Fully responsive, scrollable layout integrated with the shared bottom navigation
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserProfile _profile = UserProfile.defaultProfile;

  Future<void> _openEditProfile() async {
    final result = await context.pushNamed(
      AppRouteNames.editProfile,
      extra: _profile,
    );

    if (result is UserProfile && mounted) {
      setState(() {
        _profile = result;
      });
    }
  }

  void _showPhoneNotice() {
    final themeColors = AppThemeColors.of(context);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: themeColors.surfaceDialog,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: BorderSide(color: themeColors.borderSubtle),
        ),
        margin: const EdgeInsets.fromLTRB(
          16.0,
          0.0,
          16.0,
          AppDimensions.navBarHeight + 24.0,
        ),
        duration: const Duration(seconds: 2),
        content: Text(
          'Phone number is linked to your SIM / device and cannot be changed here.',
          style: TextStyle(color: themeColors.textPrimary),
        ),
      ),
    );
  }

  void _handleSettingsItemTap(SettingsItem item) {
    context.pushNamed(AppRouteNames.settings);
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: themeColors.background,
          gradient: RadialGradient(
            center: const Alignment(0.0, -0.64),
            radius: 0.85,
            colors: themeColors.ambientGlowGradient,
            stops: const [0.0, 0.45, 0.85],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              20.0,
              16.0,
              20.0,
              AppDimensions.navBarHeight + 40.0,
            ),
            children: [
              // Top App Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Profile',
                    style: AppTypography.headerLarge.copyWith(
                      color: themeColors.textPrimary,
                    ),
                  ),
                  AppIconButton(
                    icon: const Icon(Icons.more_vert_rounded),
                    tooltip: 'More options',
                    size: 40.0,
                    iconSize: 20.0,
                    backgroundColor: themeColors.surfaceGlassDock,
                    borderColor: themeColors.borderSubtle,
                    iconColor: themeColors.textPrimary,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Profile options'),
                          duration: Duration(milliseconds: 1200),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16.0),

              // Profile Identity (Avatar, Name, Phone, Availability)
              ProfileHeader(profile: _profile, onEditAvatar: _openEditProfile),
              const SizedBox(height: 24.0),

              // Profile Information Card (Name, About, Phone)
              ProfileInfoCard(
                profile: _profile,
                onEditName: _openEditProfile,
                onEditAbout: _openEditProfile,
                onPhoneTap: _showPhoneNotice,
              ),
              const SizedBox(height: 24.0),

              // Settings Header & Subtitle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'SETTINGS',
                      style: AppTypography.caption.copyWith(
                        fontSize: 11.0,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: themeColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    Flexible(
                      child: Text(
                        'Preferences & Settings',
                        style: AppTypography.caption.copyWith(
                          fontSize: 11.0,
                          fontWeight: FontWeight.w500,
                          color: themeColors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8.0),

              // Settings List Card (6 standard Stitch items)
              SettingsListCard(
                items: SettingsItem.defaultItems,
                onItemTap: _handleSettingsItemTap,
              ),
              const SizedBox(height: 24.0),

              // App Version Footer
              Center(
                child: Text(
                  'Chat App · Version 1.0.0',
                  style: AppTypography.caption.copyWith(
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                    color: themeColors.textTertiary,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
