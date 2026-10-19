import 'package:flutter/material.dart';

import 'chat_category.dart';

/// Message delivery state for conversation previews.
enum MessageDeliveryStatus { none, sending, sent, delivered, read }

/// Strongly typed model representing a conversation item in the Chats Home list.
class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.isGroup = false,
    this.groupEmblemColor,
    this.groupEmblemIcon,
    this.isOnline = false,
    required this.timestamp,
    required this.lastMessage,
    this.senderPrefix,
    this.hasPhoto = false,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isOutgoing = false,
    this.deliveryStatus = MessageDeliveryStatus.none,
    this.categories = const [ChatCategory.all],
    this.phoneNumber,
    this.statusMessage,
    this.messageCount = '12,145',
    this.groupCount = '94',
    this.spaceCount = '48',
    this.members = const [],
  });

  /// Unique conversation identifier used for route parameters (e.g. 'visit-denpasar').
  final String id;

  /// Contact or group display name.
  final String name;

  /// URL for remote network avatar.
  final String? avatarUrl;

  /// Indicates if this conversation is a group rather than direct messaging.
  final bool isGroup;

  /// Custom background color for group emblem (e.g. Cansaas emerald).
  final Color? groupEmblemColor;

  /// Custom icon for group emblem.
  final IconData? groupEmblemIcon;

  /// Whether the contact is currently active/online.
  final bool isOnline;

  /// Formatted timestamp string (e.g. '24 mins', '2 mins').
  final String timestamp;

  /// Last message text preview.
  final String lastMessage;

  /// Optional message prefix (e.g. 'Khai :', 'You :').
  final String? senderPrefix;

  /// Whether the last message contains a photo attachment.
  final bool hasPhoto;

  /// Number of unread messages (0 if read).
  final int unreadCount;

  /// Whether this conversation is pinned to the top.
  final bool isPinned;

  /// Whether the last message was sent by the current user.
  final bool isOutgoing;

  /// Delivery receipt status for outgoing messages.
  final MessageDeliveryStatus deliveryStatus;

  /// List of category tags this conversation belongs to.
  final List<ChatCategory> categories;

  /// Contact phone number (e.g. '+12-6541-1234').
  final String? phoneNumber;

  /// Bio or status message (e.g. 'Online' or custom bio).
  final String? statusMessage;

  /// Total messages count for statistics card.
  final String messageCount;

  /// Total groups or members count for statistics card.
  final String groupCount;

  /// Total spaces or media count for statistics card.
  final String spaceCount;

  /// Member names if this conversation represents a group.
  final List<String> members;
}
