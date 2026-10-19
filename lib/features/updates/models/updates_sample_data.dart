import 'status_update.dart';

/// Sample data derived directly from the Google Stitch Updates design export.
abstract final class UpdatesSampleData {
  UpdatesSampleData._();

  /// Current user status information.
  static const StatusUpdate myStatus = StatusUpdate(
    id: 'my-status',
    name: 'My status',
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=256&h=256&q=80',
    timestamp: 'Tap to add a status update',
    isViewed: false,
  );

  /// Recent (unviewed) status updates from contacts.
  static const List<StatusUpdate> recentUpdates = [
    // 1. Kira Lindegaard
    StatusUpdate(
      id: 'update-kira',
      name: 'Kira Lindegaard',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=256&h=256&q=80',
      timestamp: '12 minutes ago',
      isViewed: false,
      statusCount: 2,
    ),
    // 2. Khadija Dubois
    StatusUpdate(
      id: 'update-khadija',
      name: 'Khadija Dubois',
      avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=256&h=256&q=80',
      timestamp: '28 minutes ago',
      isViewed: false,
      statusCount: 1,
    ),
    // 3. Ayana Izquierdo
    StatusUpdate(
      id: 'update-ayana',
      name: 'Ayana Izquierdo',
      avatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=256&h=256&q=80',
      timestamp: '1 hour ago',
      isViewed: false,
      statusCount: 3,
    ),
    // 4. Stella Martin
    StatusUpdate(
      id: 'update-stella',
      name: 'Stella Martin',
      avatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=256&h=256&q=80',
      timestamp: '2 hours ago',
      isViewed: false,
      statusCount: 1,
    ),
  ];

  /// Viewed status updates from contacts.
  static const List<StatusUpdate> viewedUpdates = [
    // 1. Kaja Kumar
    StatusUpdate(
      id: 'update-kaja',
      name: 'Kaja Kumar',
      avatarUrl: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=256&h=256&q=80',
      timestamp: 'Yesterday, 9:20 PM',
      isViewed: true,
      statusCount: 1,
    ),
    // 2. Zoya Ziegler
    StatusUpdate(
      id: 'update-zoya',
      name: 'Zoya Ziegler',
      avatarUrl: 'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&w=256&h=256&q=80',
      timestamp: 'Yesterday, 4:15 PM',
      isViewed: true,
      statusCount: 2,
    ),
    // 3. Iman Rahman
    StatusUpdate(
      id: 'update-iman',
      name: 'Iman Rahman',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=256&h=256&q=80',
      timestamp: 'Yesterday, 11:05 AM',
      isViewed: true,
      statusCount: 1,
    ),
  ];

  /// Suggested channel for Discover Updates.
  static const UpdateChannel defaultChannel = UpdateChannel(
    id: 'channel-design-digest',
    name: 'Design Digest',
    avatarUrl: 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?auto=format&fit=crop&w=256&h=256&q=80',
    followerCount: '142K followers',
    isFollowing: false,
  );
}
