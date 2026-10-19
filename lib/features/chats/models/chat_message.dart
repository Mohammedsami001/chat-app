import '../../../core/widgets/app_chat_bubble.dart';
import 'chat_conversation.dart';

/// Specification for an attached multi-image collage stack.
class ChatMediaCollage {
  const ChatMediaCollage({
    required this.centerImageUrl,
    this.leftImageUrl,
    this.rightImageUrl,
    this.additionalCount = 2,
  });

  /// The center hero image in the collage.
  final String centerImageUrl;

  /// The left rotated card image.
  final String? leftImageUrl;

  /// The right rotated card image.
  final String? rightImageUrl;

  /// Number of extra photos (e.g. 2 for "+2 photos").
  final int additionalCount;
}

/// Strongly typed model representing a message in an individual or group chat timeline.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.timestamp,
    required this.isOutgoing,
    this.senderId,
    this.senderName,
    this.senderAvatarUrl,
    this.deliveryStatus = MessageDeliveryStatus.none,
    this.reactions = const <AppReaction>[],
    this.mediaCollage,
    this.highlightedMention,
    this.showSender = true,
    this.timeDividerText,
  });

  /// Stable message identifier.
  final String id;

  /// Plain text message body.
  final String text;

  /// Formatted timestamp string (e.g. "8:16 PM").
  final String timestamp;

  /// True if sent by the current user; false if incoming.
  final bool isOutgoing;

  /// Optional identifier of the sender.
  final String? senderId;

  /// Display name of the sender (shown for incoming group messages).
  final String? senderName;

  /// Avatar URL of the sender (shown for incoming group messages).
  final String? senderAvatarUrl;

  /// Outgoing delivery / read status.
  final MessageDeliveryStatus deliveryStatus;

  /// Emoji reactions attached to this message.
  final List<AppReaction> reactions;

  /// Optional 3-card media collage attached to this message.
  final ChatMediaCollage? mediaCollage;

  /// Mention to highlight in warm amber (e.g. "@Rohmad").
  final String? highlightedMention;

  /// Whether to display sender name and avatar (false for consecutive group messages).
  final bool showSender;

  /// Optional time divider text preceding this message (e.g. "8:16 PM").
  final String? timeDividerText;

  ChatMessage copyWith({
    String? id,
    String? text,
    String? timestamp,
    bool? isOutgoing,
    String? senderId,
    String? senderName,
    String? senderAvatarUrl,
    MessageDeliveryStatus? deliveryStatus,
    List<AppReaction>? reactions,
    ChatMediaCollage? mediaCollage,
    String? highlightedMention,
    bool? showSender,
    String? timeDividerText,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      timestamp: timestamp ?? this.timestamp,
      isOutgoing: isOutgoing ?? this.isOutgoing,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderAvatarUrl: senderAvatarUrl ?? this.senderAvatarUrl,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      reactions: reactions ?? this.reactions,
      mediaCollage: mediaCollage ?? this.mediaCollage,
      highlightedMention: highlightedMention ?? this.highlightedMention,
      showSender: showSender ?? this.showSender,
      timeDividerText: timeDividerText ?? this.timeDividerText,
    );
  }
}
