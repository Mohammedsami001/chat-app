import 'package:flutter/material.dart';

/// Strongly-typed item representing a settings entry on the Profile screen.
@immutable
class SettingsItem {
  const SettingsItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.route,
  });

  /// Unique item identifier.
  final String id;

  /// Display title of the setting (e.g. 'Account', 'Privacy').
  final String title;

  /// Supporting description.
  final String subtitle;

  /// Icon representing the setting.
  final IconData icon;

  /// Optional named route to navigate to.
  final String? route;

  /// The standard 6 settings entries matching Google Stitch Screen 08.
  static const List<SettingsItem> defaultItems = [
    // 1. Account
    SettingsItem(
      id: 'account',
      title: 'Account',
      subtitle: 'Security notifications and account details',
      icon: Icons.lock_outline_rounded,
    ),
    // 2. Privacy
    SettingsItem(
      id: 'privacy',
      title: 'Privacy',
      subtitle: 'Control who can see your information',
      icon: Icons.shield_outlined,
    ),
    // 3. Chats
    SettingsItem(
      id: 'chats',
      title: 'Chats\u200B',
      subtitle: 'Theme, wallpaper and chat preferences',
      icon: Icons.chat_bubble_outline_rounded,
    ),
    // 4. Notifications
    SettingsItem(
      id: 'notifications',
      title: 'Notifications',
      subtitle: 'Message and call alerts',
      icon: Icons.notifications_none_rounded,
    ),
    // 5. Storage and data
    SettingsItem(
      id: 'storage',
      title: 'Storage and data',
      subtitle: 'Network usage and storage',
      icon: Icons.data_usage_rounded,
    ),
    // 6. Help
    SettingsItem(
      id: 'help',
      title: 'Help',
      subtitle: 'Help center and contact support',
      icon: Icons.help_outline_rounded,
    ),
  ];
}
