import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_icon_button.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_conversation.dart';

/// Conversation header bar matching the Google Stitch Individual Chat reference.
///
/// Features back navigation, contact/group avatar, title, member/online status,
/// and action buttons for video call, voice call, and chat details with theme adaptation.
class IndividualChatHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const IndividualChatHeader({
    super.key,
    required this.conversation,
    this.onBackTap,
    this.onTitleTap,
  });

  /// The active conversation being displayed.
  final ChatConversation conversation;

  /// Custom back callback (defaults to context.pop()).
  final VoidCallback? onBackTap;

  /// Custom header title tap callback (defaults to navigating to contact info).
  final VoidCallback? onTitleTap;

  @override
  Size get preferredSize => const Size.fromHeight(60.0);

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final subtitleText = conversation.isGroup
        ? 'Akbar, Fawsy, Khai, Kira, Musa, Smi...'
        : (conversation.isOnline ? 'Online' : 'Last seen recently');

    return Container(
      decoration: BoxDecoration(
        color: themeColors.surfaceGlassDock,
        border: Border(
          bottom: BorderSide(color: themeColors.divider, width: 1.0),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
          child: Row(
            children: [
              // Back Button
              AppIconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                tooltip: 'Back',
                size: 36.0,
                iconSize: 20.0,
                backgroundColor: Colors.transparent,
                borderColor: Colors.transparent,
                iconColor: themeColors.textSand,
                onPressed: onBackTap ?? () => context.pop(),
              ),

              // Contact / Group Info (Avatar + Name & Subtitle)
              Expanded(
                child: InkWell(
                  onTap:
                      onTitleTap ??
                      () => context.pushNamed(
                        AppRouteNames.contactInfo,
                        extra: conversation,
                        queryParameters: {'id': conversation.id},
                      ),
                  borderRadius: BorderRadius.circular(12.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4.0,
                      vertical: 2.0,
                    ),
                    child: Row(
                      children: [
                        _buildHeaderAvatar(),
                        const SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                conversation.name,
                                style: TextStyle(
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.2,
                                  color: themeColors.textPrimary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 1.0),
                              Text(
                                subtitleText,
                                style: TextStyle(
                                  fontSize: 11.0,
                                  fontWeight: FontWeight.w400,
                                  color: themeColors.textSecondary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Action Buttons: Video Call, Voice Call, More Options
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIconButton(
                    icon: const Icon(Icons.videocam_outlined),
                    tooltip: 'Video call',
                    size: 34.0,
                    iconSize: 19.0,
                    backgroundColor: Colors.transparent,
                    borderColor: Colors.transparent,
                    iconColor: themeColors.textSand,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Video call placeholder'),
                          duration: const Duration(seconds: 1),
                          backgroundColor: themeColors.surfaceContainerHigh,
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 2.0),
                  AppIconButton(
                    icon: const Icon(Icons.phone_outlined),
                    tooltip: 'Voice call',
                    size: 34.0,
                    iconSize: 18.0,
                    backgroundColor: Colors.transparent,
                    borderColor: Colors.transparent,
                    iconColor: themeColors.textSand,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Voice call placeholder'),
                          duration: const Duration(seconds: 1),
                          backgroundColor: themeColors.surfaceContainerHigh,
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 2.0),
                  AppIconButton(
                    icon: const Icon(Icons.more_vert_rounded),
                    tooltip: 'Chat details',
                    size: 34.0,
                    iconSize: 18.0,
                    backgroundColor: Colors.transparent,
                    borderColor: Colors.transparent,
                    iconColor: themeColors.textSand,
                    onPressed: () => context.pushNamed(
                      AppRouteNames.contactInfo,
                      extra: conversation,
                      queryParameters: {'id': conversation.id},
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderAvatar() {
    if (conversation.groupEmblemColor != null) {
      return Container(
        width: 36.0,
        height: 36.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: conversation.groupEmblemColor,
          border: Border.all(color: const Color(0x3310B981), width: 1.0),
        ),
        child: Center(
          child: Icon(
            conversation.groupEmblemIcon ?? Icons.star_rounded,
            size: 18.0,
            color: const Color(0xFF9AF0D3),
          ),
        ),
      );
    }

    return AppAvatar(
      imageUrl: conversation.avatarUrl,
      name: conversation.name,
      size: 36.0,
      isOnline: conversation.isOnline,
      onlineColor: AppColors.statusOnlineAmber,
      onlineAtTop: true,
    );
  }
}
