import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_conversation.dart';

/// Conversation list tile matching the Google Stitch reference design.
///
/// Handles avatar / group emblem, online status dots, message previews with
/// sender prefixes, camera attachment icons, read receipts, pin indicators,
/// and unread notification counter badges.
class ConversationTile extends StatelessWidget {
  const ConversationTile({super.key, required this.conversation, this.onTap});

  /// The conversation model to display.
  final ChatConversation conversation;

  /// Optional tap callback (defaults to navigating to individual chat screen).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          onTap ??
          () => context.pushNamed(
            AppRouteNames.individualChat,
            pathParameters: {'id': conversation.id},
          ),
      hoverColor: Colors.white.withValues(alpha: 0.02),
      splashColor: AppColors.primary.withValues(alpha: 0.08),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0x0AFFFFFF), // Stitch divide-white/[0.04]
              width: 1.0,
            ),
          ),
        ),
        child: Row(
          children: [
            // Avatar or Group Emblem
            _buildAvatar(),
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
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                            color: Color(0xFFF5EDE6),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        conversation.timestamp,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF9C8F85),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3.5),

                  // Bottom Row: Message preview and Indicators
                  Row(
                    children: [
                      Expanded(child: _buildMessagePreview()),
                      const SizedBox(width: 8.0),
                      _buildTrailingStatus(),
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

  Widget _buildAvatar() {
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

  Widget _buildMessagePreview() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Outgoing delivery status (Double blue ticks)
        if (conversation.isOutgoing &&
            conversation.deliveryStatus == MessageDeliveryStatus.read) ...[
          const Icon(
            Icons.done_all_rounded,
            size: 16.0,
            color: AppColors.checkBlue,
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
                    style: const TextStyle(
                      color: Color(0xFFB5ABA2),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                if (conversation.hasPhoto) ...[
                  const WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Padding(
                      padding: EdgeInsets.only(right: 4.0),
                      child: Icon(
                        Icons.camera_alt_outlined,
                        size: 14.0,
                        color: Color(0xFFB5ABA2),
                      ),
                    ),
                  ),
                ],
                TextSpan(
                  text: conversation.lastMessage,
                  style: const TextStyle(
                    color: Color(0xFF9C8F85),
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

  Widget _buildTrailingStatus() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Pin indicator
        if (conversation.isPinned) ...[
          const Icon(
            Icons.push_pin_rounded,
            size: 14.0,
            color: Color(0xFF9C8F85),
          ),
          const SizedBox(width: 6.0),
        ],

        // Unread message badge
        if (conversation.unreadCount > 0)
          Container(
            width: 18.0,
            height: 18.0,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.badgeRed, // #DF382B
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
