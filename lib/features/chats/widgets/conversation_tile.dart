import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_conversation.dart';

/// Conversation list tile matching the Google Stitch reference design.
///
/// Handles avatar / group emblem, online status dots, message previews with
/// sender prefixes, camera attachment icons, read receipts, pin indicators,
/// and unread notification counter badges with theme-adaptive colors.
class ConversationTile extends StatelessWidget {
  const ConversationTile({super.key, required this.conversation, this.onTap});

  /// The conversation model to display.
  final ChatConversation conversation;

  /// Optional tap callback (defaults to navigating to individual chat screen).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return InkWell(
      onTap:
          onTap ??
          () => context.pushNamed(
            AppRouteNames.individualChat,
            pathParameters: {'id': conversation.id},
          ),
      hoverColor: Colors.white.withValues(alpha: 0.02),
      splashColor: themeColors.primary.withValues(alpha: 0.08),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: themeColors.divider, width: 1.0),
          ),
        ),
        child: Row(
          children: [
            // Avatar or Group Emblem
            _buildAvatar(themeColors),
            const SizedBox(width: 14.0),

            // Content Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Name and Timestamp
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          conversation.name,
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                            color: themeColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        conversation.timestamp,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: themeColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3.5),

                  // Bottom Row: Message preview and Indicators
                  Row(
                    children: [
                      Expanded(child: _buildMessagePreview(themeColors)),
                      const SizedBox(width: 8.0),
                      _buildTrailingStatus(themeColors),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(AppThemeColors themeColors) {
    if (conversation.groupEmblemColor != null) {
      return Container(
        width: 48.0,
        height: 48.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: conversation.groupEmblemColor,
          border: Border.all(color: const Color(0x3310B981), width: 1.0),
        ),
        child: Center(
          child: Icon(
            conversation.groupEmblemIcon ?? Icons.star_rounded,
            size: 24.0,
            color: const Color(0xFF9AF0D3),
          ),
        ),
      );
    }

    return AppAvatar(
      imageUrl: conversation.avatarUrl,
      name: conversation.name,
      size: 48.0,
      isOnline: conversation.isOnline,
      onlineColor: AppColors.statusOnlineAmber,
      onlineAtTop: true,
    );
  }

  Widget _buildMessagePreview(AppThemeColors themeColors) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Outgoing delivery status (Double blue ticks)
        if (conversation.isOutgoing &&
            conversation.deliveryStatus == MessageDeliveryStatus.read) ...[
          Icon(
            Icons.done_all_rounded,
            size: 16.0,
            color: themeColors.checkBlue,
          ),
          const SizedBox(width: 4.0),
        ],

        // Message text with optional sender prefix & photo icon
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                if (conversation.senderPrefix != null) ...[
                  TextSpan(
                    text: '${conversation.senderPrefix} ',
                    style: TextStyle(
                      color: themeColors.textSand,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                if (conversation.hasPhoto) ...[
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 4.0),
                      child: Icon(
                        Icons.camera_alt_outlined,
                        size: 14.0,
                        color: themeColors.textSand,
                      ),
                    ),
                  ),
                ],
                TextSpan(
                  text: conversation.lastMessage,
                  style: TextStyle(
                    color: themeColors.textSecondary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildTrailingStatus(AppThemeColors themeColors) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Pin indicator
        if (conversation.isPinned) ...[
          Icon(
            Icons.push_pin_rounded,
            size: 14.0,
            color: themeColors.textTertiary,
          ),
          const SizedBox(width: 6.0),
        ],

        // Unread message badge
        if (conversation.unreadCount > 0)
          Container(
            width: 18.0,
            height: 18.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: themeColors.badgeRed,
            ),
            child: Center(
              child: Text(
                conversation.unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  height: 1.0,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
