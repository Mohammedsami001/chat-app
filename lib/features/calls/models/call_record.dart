import 'package:flutter/foundation.dart';

/// The direction of a phone or video call.
enum CallDirection {
  /// Incoming call to the user.
  incoming,

  /// Outgoing call made by the user.
  outgoing,
}

/// The medium of communication for a call.
enum CallType {
  /// Voice audio call.
  voice,

  /// Video call.
  video,
}

/// Filter options for call history matching the Google Stitch reference.
enum CallFilter {
  /// All calls.
  all,

  /// Missed calls only.
  missed,

  /// Incoming calls only (answered incoming).
  incoming,

  /// Outgoing calls only.
  outgoing,
}

/// Strongly-typed call history record model derived from the Google Stitch design.
@immutable
class CallRecord {
  const CallRecord({
    required this.id,
    required this.contactId,
    required this.name,
    this.avatarUrl,
    required this.direction,
    required this.type,
    this.isMissed = false,
    required this.timestamp,
    required this.dateGroup,
    this.durationText,
    this.phoneNumber,
  });

  /// Unique identifier for this call record.
  final String id;

  /// Identifier of the associated contact or conversation.
  final String contactId;

  /// Display name of the contact or group.
  final String name;

  /// Profile or group avatar image URL.
  final String? avatarUrl;

  /// Incoming or outgoing.
  final CallDirection direction;

  /// Voice or video.
  final CallType type;

  /// Whether the call was missed.
  final bool isMissed;

  /// Timestamp formatted for display (e.g. '8:42 PM').
  final String timestamp;

  /// Date group label for sectioning (e.g. 'Today', 'Yesterday').
  final String dateGroup;

  /// Optional duration description (e.g. '14 mins 28 secs').
  final String? durationText;

  /// Contact phone number if available.
  final String? phoneNumber;

  /// Full descriptive subtitle formatted like Stitch:
  /// e.g. "Incoming voice call · 8:42 PM", "Missed voice call · 6:51 PM".
  String get subtitle {
    final statusPrefix = isMissed
        ? 'Missed'
        : (direction == CallDirection.incoming ? 'Incoming' : 'Outgoing');
    final medium = type == CallType.voice ? 'voice call' : 'video call';
    return '$statusPrefix $medium · $timestamp';
  }

  /// Whether this call record matches the given [filter].
  bool matchesFilter(CallFilter filter) {
    switch (filter) {
      case CallFilter.all:
        return true;
      case CallFilter.missed:
        return isMissed;
      case CallFilter.incoming:
        return direction == CallDirection.incoming && !isMissed;
      case CallFilter.outgoing:
        return direction == CallDirection.outgoing;
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CallRecord && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
