import 'package:flutter/foundation.dart';

/// Strongly-typed user profile model matching the Google Stitch reference.
@immutable
class UserProfile {
  const UserProfile({
    required this.name,
    this.avatarUrl,
    required this.phoneNumber,
    required this.about,
    this.isAvailable = true,
  });

  /// Full display name of the user.
  final String name;

  /// Remote avatar photo URL.
  final String? avatarUrl;

  /// Masked phone number formatted as displayed in Stitch:
  /// e.g. "+91 XXXXX XXXXX".
  final String phoneNumber;

  /// Availability / bio status text (e.g. "Available to chat").
  final String about;

  /// Whether the user is available to chat online.
  final bool isAvailable;

  /// Default user profile matching the Stitch export.
  static const UserProfile defaultProfile = UserProfile(
    name: 'Mohammed Sami',
    avatarUrl: 'https://lh3.googleusercontent.com/aida/AEtjO1WzVkvP6ISbiv-dGYmXvBnm3QB2pVlb3ZGE7V_4V0RLuXawyouHbgBKzg6QXg1r7-oy4BVMWQOqN2ggu79RqnRlfx8BORhBJvFtIowKkoC-KuKOhrx4F67GB3HprTcCf9a55weFazI7UWojMa8JkQsqlltfZ3im2qdp5aVCn5hj1MKKjruRBPL7HaajI_JOYY1dY0aboYPu7VyVpL3x7qI0EX5Jh4xrJk3NYln_wVTF1RL_6aiuXr3xn9g',
    phoneNumber: '+91 XXXXX XXXXX',
    about: 'Available to chat',
    isAvailable: true,
  );

  /// Creates a copy of this profile with the given fields replaced.
  UserProfile copyWith({
    String? name,
    String? avatarUrl,
    String? phoneNumber,
    String? about,
    bool? isAvailable,
  }) {
    return UserProfile(
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      about: about ?? this.about,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfile &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          phoneNumber == other.phoneNumber &&
          about == other.about;

  @override
  int get hashCode => Object.hash(name, phoneNumber, about);
}
