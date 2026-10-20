import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/user_profile.dart';

/// Interactive screen to edit user profile information locally.
/// Pushed above the main navigation shell.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, this.profile});

  /// Optional initial user profile data.
  final UserProfile? profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _aboutController;
  late final String _phone;

  @override
  void initState() {
    super.initState();
    final profile = widget.profile ?? UserProfile.defaultProfile;
    _nameController = TextEditingController(text: profile.name);
    _aboutController = TextEditingController(text: profile.about);
    _phone = profile.phoneNumber;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final themeColors = AppThemeColors.of(context);
    final updated = (widget.profile ?? UserProfile.defaultProfile).copyWith(
      name: _nameController.text.trim().isNotEmpty
          ? _nameController.text.trim()
          : 'Mohammed Sami',
      about: _aboutController.text.trim().isNotEmpty
          ? _aboutController.text.trim()
          : 'Available to chat',
    );

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: themeColors.surfaceDialog,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: BorderSide(color: themeColors.borderSubtle),
        ),
        margin: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 24.0),
        duration: const Duration(seconds: 2),
        content: Text(
          'Profile details updated locally',
          style: TextStyle(color: themeColors.textPrimary),
        ),
      ),
    );

    context.pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
      appBar: AppBar(
        leading: AppIconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => context.pop(),
        ),
        leadingWidth: 56.0,
        title: const Text('Edit Profile', style: AppTypography.screenTitle),
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: Text(
              'Save',
              style: AppTypography.titleSmall.copyWith(
                color: themeColors.accent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spaceSm),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        children: [
          // Centered Avatar with Photo Edit Badge
          Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                AppAvatar(
                  name: _nameController.text.isNotEmpty
                      ? _nameController.text
                      : 'Mohammed Sami',
                  imageUrl:
                      widget.profile?.avatarUrl ??
                      UserProfile.defaultProfile.avatarUrl,
                  size: AppDimensions.avatarXl,
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Tooltip(
                    message: 'Change photo',
                    child: GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Photo update simulation: Profile avatar updated locally.',
                            ),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Container(
                        width: 32.0,
                        height: 32.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: themeColors.accent,
                        ),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          size: 16.0,
                          color: themeColors.backgroundDark,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXl),

          // Editable Fields Surface
          AppSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NAME',
                  style: AppTypography.caption.copyWith(
                    fontSize: 11.0,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                    color: themeColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceXs),
                TextField(
                  controller: _nameController,
                  style: AppTypography.titleMedium.copyWith(
                    color: themeColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 4.0),
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceMd),
                const AppDivider(),
                const SizedBox(height: AppDimensions.spaceMd),
                Text(
                  'ABOUT',
                  style: AppTypography.caption.copyWith(
                    fontSize: 11.0,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                    color: themeColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceXs),
                TextField(
                  controller: _aboutController,
                  style: AppTypography.bodySmall.copyWith(
                    color: themeColors.textPrimary,
                    fontSize: 14.0,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 4.0),
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceMd),
                const AppDivider(),
                const SizedBox(height: AppDimensions.spaceMd),
                Text(
                  'PHONE NUMBER (READ-ONLY)',
                  style: AppTypography.caption.copyWith(
                    fontSize: 11.0,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                    color: themeColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceXs),
                Row(
                  children: [
                    Text(
                      _phone,
                      style: AppTypography.bodySmall.copyWith(
                        color: themeColors.textTertiary,
                        fontSize: 14.0,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 16.0,
                      color: themeColors.textTertiary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
