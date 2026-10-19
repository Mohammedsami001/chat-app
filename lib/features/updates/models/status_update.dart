import 'package:flutter/foundation.dart';

/// Strongly-typed status update model derived from the Google Stitch Updates design.
@immutable
class StatusUpdate {
  const StatusUpdate({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.timestamp,
    this.isViewed = false,
    this.statusCount = 1,
  });

  /// Unique identifier for this status update.
  final String id;

  /// Name of the contact or user.
  final String name;

  /// Remote image URL for the contact avatar.
  final String? avatarUrl;

  /// Timestamp formatted for display (e.g. '12 minutes ago', 'Yesterday, 9:20 PM').
  final String timestamp;

  /// Whether this update has already been viewed.
  final bool isViewed;

  /// Number of active story segments for this contact.
  final int statusCount;

  /// Creates a copy of this status update with the given fields replaced.
  StatusUpdate copyWith({
    String? id,
    String? name,
    String? avatarUrl,
    String? timestamp,
    bool? isViewed,
    int? statusCount,
  }) {
    return StatusUpdate(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      timestamp: timestamp ?? this.timestamp,
      isViewed: isViewed ?? this.isViewed,
      statusCount: statusCount ?? this.statusCount,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StatusUpdate &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

/// Strongly-typed channel model for the Discover Updates section.
@immutable
class UpdateChannel {
  const UpdateChannel({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.followerCount,
    this.isFollowing = false,
  });

  /// Unique channel identifier.
  final String id;

  /// Name of the channel or creator.
  final String name;

  /// Channel icon or avatar image URL.
  final String? avatarUrl;

  /// Follower count string (e.g. '142K followers').
  final String followerCount;

  /// Whether the current user is following this channel.
  final bool isFollowing;

  /// Creates a copy of this channel with the given fields replaced.
  UpdateChannel copyWith({
    String? id,
    String? name,
    String? avatarUrl,
    String? followerCount,
    bool? isFollowing,
  }) {
    return UpdateChannel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      followerCount: followerCount ?? this.followerCount,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UpdateChannel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
