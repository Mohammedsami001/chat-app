import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/app_media_stack.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_conversation.dart';
import '../models/chat_message.dart';

/// Individual message view rendering bubbles, media collages, reactions,
/// sender avatars, and time dividers matching the Google Stitch reference
/// and reacting smoothly to the active AppTheme.
class MessageBubbleView extends StatelessWidget {
  const MessageBubbleView({super.key, required this.message, this.onMediaTap});

  /// The chat message to render.
  final ChatMessage message;

  /// Optional tap callback for the media collage.
  final VoidCallback? onMediaTap;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Optional time separator
        if (message.timeDividerText != null)
          _buildTimeDivider(message.timeDividerText!, themeColors),

        // Message bubble row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 3.0),
          child: message.isOutgoing
              ? _buildOutgoingMessage(context, themeColors)
              : _buildIncomingMessage(context, themeColors),
        ),
      ],
    );
  }

  Widget _buildTimeDivider(String timeText, AppThemeColors themeColors) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Center(
        child: Text(
          timeText,
          style: TextStyle(
            fontSize: 11.0,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.2,
            color: themeColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildOutgoingMessage(
    BuildContext context,
    AppThemeColors themeColors,
  ) {
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14.0,
                vertical: 9.0,
              ),
              decoration: BoxDecoration(
                color: themeColors.bubbleOutgoing,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(4.0), // asymmetric corner
                  bottomLeft: Radius.circular(16.0),
                  bottomRight: Radius.circular(16.0),
                ),
                border: Border.all(color: themeColors.borderSubtle, width: 1.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 6.0,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: _buildMessageText(
                message.text,
                isOutgoing: true,
                themeColors: themeColors,
                highlightedMention: message.highlightedMention,
              ),
            ),
            if (message.timestamp.isNotEmpty) ...[
              const SizedBox(height: 3.0),
              Padding(
                padding: const EdgeInsets.only(right: 4.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message.timestamp,
                      style: TextStyle(
                        fontSize: 10.0,
                        fontWeight: FontWeight.w400,
                        color: themeColors.textTertiary,
                      ),
                    ),
                    if (message.deliveryStatus ==
                        MessageDeliveryStatus.read) ...[
                      const SizedBox(width: 4.0),
                      Icon(
                        Icons.done_all_rounded,
                        size: 13.0,
                        color: themeColors.checkBlue,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildIncomingMessage(
    BuildContext context,
    AppThemeColors themeColors,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sender 24x24 avatar
        if (message.showSender && message.senderAvatarUrl != null)
          Padding(
            padding: const EdgeInsets.only(top: 2.0, right: 8.0),
            child: ClipOval(
              child: Image.network(
                message.senderAvatarUrl!,
                width: 24.0,
                height: 24.0,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 24.0,
                  height: 24.0,
                  color: themeColors.surfaceContainerHigh,
                  child: Center(
                    child: Text(
                      (message.senderName != null &&
                              message.senderName!.isNotEmpty)
                          ? message.senderName![0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        fontSize: 11.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        else
          const SizedBox(
            width: 32.0,
          ), // Indent consecutive messages without avatar
        // Content Column
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sender Name
              if (message.showSender && message.senderName != null) ...[
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
                  child: Text(
                    message.senderName!,
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500,
                      color: themeColors.textSand,
                    ),
                  ),
                ),
              ],

              // Message Bubble
              if (message.text.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14.0,
                    vertical: 9.0,
                  ),
                  decoration: BoxDecoration(
                    color: themeColors.bubbleIncoming,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(4.0), // asymmetric corner
                      topRight: Radius.circular(16.0),
                      bottomLeft: Radius.circular(16.0),
                      bottomRight: Radius.circular(16.0),
                    ),
                    border: Border.all(
                      color: themeColors.borderSubtle,
                      width: 1.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 4.0,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: _buildMessageText(
                    message.text,
                    isOutgoing: false,
                    themeColors: themeColors,
                  ),
                ),

              // Attached 3-Card Media Collage Stack
              if (message.mediaCollage != null) ...[
                const SizedBox(height: 6.0),
                AppMediaStack(
                  centerImageUrl: message.mediaCollage!.centerImageUrl,
                  leftImageUrl: message.mediaCollage!.leftImageUrl,
                  rightImageUrl: message.mediaCollage!.rightImageUrl,
                  additionalCount: message.mediaCollage!.additionalCount,
                  onTap:
                      onMediaTap ??
                      () => context.pushNamed(AppRouteNames.mediaViewer),
                ),
              ],

              // Reactions Row
              if (message.reactions.isNotEmpty) ...[
                const SizedBox(height: 4.0),
                Padding(
                  padding: const EdgeInsets.only(left: 4.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: message.reactions.map((reaction) {
                      return Container(
                        margin: const EdgeInsets.only(right: 6.0),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          color: themeColors.reactionBackground,
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(
                            color: themeColors.borderGlass,
                            width: 1.0,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 4.0,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              reaction.emoji,
                              style: const TextStyle(fontSize: 12.0),
                            ),
                            const SizedBox(width: 4.0),
                            Text(
                              reaction.count.toString(),
                              style: TextStyle(
                                fontSize: 11.0,
                                fontWeight: FontWeight.w500,
                                color: themeColors.textSand,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMessageText(
    String text, {
    required bool isOutgoing,
    required AppThemeColors themeColors,
    String? highlightedMention,
  }) {
    final textColor = isOutgoing
        ? themeColors.bubbleOutgoingText
        : themeColors.bubbleIncomingText;

    if (highlightedMention != null && text.contains(highlightedMention)) {
      final parts = text.split(highlightedMention);
      return Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: parts[0],
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w400,
                color: textColor,
              ),
            ),
            TextSpan(
              text: highlightedMention,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: themeColors.primary,
              ),
            ),
            if (parts.length > 1)
              TextSpan(
                text: parts[1],
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                  color: textColor,
                ),
              ),
          ],
        ),
      );
    }

    return Text(
      text,
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        height: 1.35,
        color: textColor,
      ),
    );
  }
}
