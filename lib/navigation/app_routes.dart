/// Centralized route paths for the application.
abstract final class AppRoutes {
  AppRoutes._();

  // ---------------------------------------------------------------------------
  // Main Bottom Navigation Shell Branches
  // ---------------------------------------------------------------------------
  static const String chats = '/chats';
  static const String calls = '/calls';
  static const String updates = '/updates';
  static const String style = '/style';
  static const String profile = '/profile';

  // ---------------------------------------------------------------------------
  // Secondary / Detail Routes (Pushed above bottom navigation shell)
  // ---------------------------------------------------------------------------
  static const String individualChat = '/chat/:id';
  static const String contactInfo = '/contact-info';
  static const String newChat = '/new-chat';
  static const String newContact = '/new-contact';
  static const String search = '/search';
  static const String mediaViewer = '/media-viewer';
  static const String callDetails = '/call-details';
  static const String statusViewer = '/status-viewer';
  static const String createStatus = '/create-status';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
}

/// Centralized route names for type-safe named navigation.
abstract final class AppRouteNames {
  AppRouteNames._();

  static const String chats = 'chats';
  static const String calls = 'calls';
  static const String updates = 'updates';
  static const String style = 'style';
  static const String profile = 'profile';

  static const String individualChat = 'individualChat';
  static const String contactInfo = 'contactInfo';
  static const String newChat = 'newChat';
  static const String newContact = 'newContact';
  static const String search = 'search';
  static const String mediaViewer = 'mediaViewer';
  static const String callDetails = 'callDetails';
  static const String statusViewer = 'statusViewer';
  static const String createStatus = 'createStatus';
  static const String editProfile = 'editProfile';
  static const String settings = 'settings';
}
