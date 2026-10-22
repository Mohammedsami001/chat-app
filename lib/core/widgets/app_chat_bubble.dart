import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';
import '../theme/app_theme_colors.dart';
import '../theme/app_typography.dart';
import 'app_avatar.dart';

/// Represents an emoji reaction attached to a message bubble.
class AppReaction {
  const AppReaction({required this.emoji, required this.count});

  final String emoji;
  final int count;
}

/// A theme-aware directional chat bubble matching Stitch specifications:
/// asymmetric rounded corners, theme-adaptive surfaces, and reaction pills.
class AppChatBubble extends StatelessWidget {
  const AppChatBubble({
    super.key,
    required this.message,
    required this.isOutgoing,
    this.senderName,
    this.senderAvatarUrl,
    this.timestamp,
    this.isDelivered = false,
    this.isRead = false,
    this.reactions = const <AppReaction>[],
    this.contentWidget,
  });

  /// Text content of the bubble.
  final String message;

  /// Whether the message is sent by the current user.
  final bool isOutgoing;

  /// Name of the sender (shown for incoming group messages).
  final String? senderName;

  /// Avatar URL of the sender (shown for incoming group messages).
  final String? senderAvatarUrl;

  /// Formatted timestamp string (e.g. "8:16 PM").
  final String? timestamp;

  /// True if message was successfully delivered.
  final bool isDelivered;

  /// True if message has been read by recipient (blue ticks).
  final bool isRead;

  /// List of attached emoji reactions.
  final List<AppReaction> reactions;

  /// Optional custom child (e.g., media stack collage or image).
  final Widget? contentWidget;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final bubbleColor = isOutgoing
        ? themeColors.bubbleOutgoing
        : themeColors.bubbleIncoming;
    final textColor = isOutgoing
        ? themeColors.bubbleOutgoingText
        : themeColors.bubbleIncomingText;
    final borderRadius = isOutgoing
        ? AppDimensions.bubbleOutgoingRadius
        : AppDimensions.bubbleIncomingRadius;

    final bubble = Container(
      constraints: BoxConstraints(
        maxWidth:
            MediaQuery.of(context).size.width *
            AppDimensions.chatBubbleMaxWidthFactor,
      ),
      padding: AppDimensions.paddingBubble,
      decoration: BoxDecoration(
        color: bubbleColor,
        borderRadius: borderRadius,
        border: Border.all(color: themeColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4.0,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: isOutgoing
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          if (!isOutgoing && senderName != null) ...[
            Text(
              senderName!,
              style: AppTypography.caption.copyWith(
                color: themeColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceXs),
          ],
          if (contentWidget != null) ...[
            contentWidget!,
            if (message.isNotEmpty)
              const SizedBox(height: AppDimensions.spaceXs),
          ],
          if (message.isNotEmpty)
            Text(
              message,
              style: AppTypography.bodyMedium.copyWith(color: textColor),
            ),
        ],
      ),
    );

    // Reactions row
    Widget? reactionsWidget;
    if (reactions.isNotEmpty) {
      reactionsWidget = Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: reactions.map((reaction) {
            return Container(
              margin: const EdgeInsets.only(right: 6.0),
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 3.0,
              ),
              decoration: BoxDecoration(
                color: themeColors.reactionBackground,
                borderRadius: AppDimensions.borderRadiusPill,
                border: Border.all(color: themeColors.borderGlass),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(reaction.emoji, style: const TextStyle(fontSize: 12.0)),
                  const SizedBox(width: 4.0),
                  Text(
                    reaction.count.toString(),
                    style: AppTypography.caption.copyWith(
                      color: themeColors.textSand,
                      fontSize: 11.0,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      );
    }

    // Timestamp & delivery ticks
    Widget? metaWidget;
    if (timestamp != null) {
      metaWidget = Padding(
        padding: const EdgeInsets.only(top: 2.0, left: 4.0, right: 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              timestamp!,
              style: AppTypography.caption.copyWith(
                fontSize: 10.5,
                color: themeColors.textTertiary,
              ),
            ),
            if (isOutgoing && (isDelivered || isRead)) ...[
              const SizedBox(width: 4.0),
              Icon(
                Icons.done_all_rounded,
                size: 14.0,
                color: isRead
                    ? themeColors.checkBlue
                    : themeColors.textTertiary,
              ),
            ],
          ],
        ),
      );
    }

    final messageColumn = Column(
      crossAxisAlignment: isOutgoing
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [bubble, ?reactionsWidget, ?metaWidget],
    );

    if (!isOutgoing && senderAvatarUrl != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAvatar(imageUrl: senderAvatarUrl, size: AppDimensions.avatarXs),
            const SizedBox(width: AppDimensions.spaceSm),
            Flexible(child: messageColumn),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Align(
        alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
        child: messageColumn,
      ),
    );
  }
}
