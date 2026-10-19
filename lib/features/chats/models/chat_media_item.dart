/// Represents a searchable photo or video media item matching the Stitch specification.
class ChatMediaItem {
  const ChatMediaItem({
    required this.id,
    required this.conversationId,
    required this.conversationName,
    required this.imageUrl,
    required this.title,
    required this.timestamp,
    this.reactionsSummary,
  });

  /// Unique identifier for the media item.
  final String id;

  /// Associated conversation ID (e.g. 'visit-denpasar').
  final String conversationId;

  /// Associated conversation display name.
  final String conversationName;

  /// Direct image asset or remote URL.
  final String imageUrl;

  /// Descriptive title or caption for the media.
  final String title;

  /// Timestamp when the media was shared (e.g. '8:20 PM').
  final String timestamp;

  /// Optional reaction summary string (e.g. '🔥 3  ❤️ 2').
  final String? reactionsSummary;
}
