import 'package:flutter/material.dart';

/// Strongly typed model representing a status/story item in the horizontal tray.
class StoryItem {
  const StoryItem({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.isUser = false,
    this.hasUnreadStory = false,
    this.isViewed = false,
    this.unreadCount,
    this.ringColor,
  });

  /// Unique identifier.
  final String id;

  /// Display name below the story bubble (e.g. 'You', 'Kaja', 'Imran').
  final String name;

  /// Remote image URL for the story avatar.
  final String? avatarUrl;

  /// Indicates if this item represents the current user's 'Add Story' tile.
  final bool isUser;

  /// Whether there is an active unread story.
  final bool hasUnreadStory;

  /// Whether all stories have already been viewed (renders dimmed ring).
  final bool isViewed;

  /// Number of unviewed story segments (shown in top-right badge).
  final int? unreadCount;

  /// Specific warm espresso/amber ring color specified in Stitch design.
  final Color? ringColor;
}
