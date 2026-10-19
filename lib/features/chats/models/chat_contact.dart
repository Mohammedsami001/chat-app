import 'chat_conversation.dart';

/// Strongly-typed contact model representing a contact in the New Chat directory.
class ChatContact {
  const ChatContact({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.phoneNumber,
    this.status = '',
    this.isOnline = false,
  });

  /// Stable unique identifier for the contact (e.g. 'ayana-izquierdo').
  final String id;

  /// Full display name of the contact.
  final String name;

  /// Remote profile photo URL.
  final String? avatarUrl;

  /// Contact phone number (e.g. '+12-4412-7766').
  final String? phoneNumber;

  /// Status line or bio (e.g. 'At the studio 🎨').
  final String status;

  /// Whether the contact is currently active online.
  final bool isOnline;

  /// Converts this contact into a ChatConversation instance for seamless chat navigation.
  ChatConversation toConversation() {
    return ChatConversation(
      id: id,
      name: name,
      avatarUrl: avatarUrl,
      phoneNumber: phoneNumber,
      statusMessage: status,
      isOnline: isOnline,
      timestamp: 'Just now',
      lastMessage: status.isNotEmpty ? status : 'Tap to start conversation',
    );
  }
}
