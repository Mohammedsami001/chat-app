import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/calls/models/call_record.dart';
import '../features/calls/screens/call_details_screen.dart';
import '../features/calls/screens/calls_screen.dart';
import '../features/chats/models/chat_conversation.dart';
import '../features/chats/screens/chats_screen.dart';
import '../features/chats/screens/contact_info_screen.dart';
import '../features/chats/screens/individual_chat_screen.dart';
import '../features/chats/screens/media_viewer_screen.dart';
import '../features/chats/screens/new_chat_screen.dart';
import '../features/chats/screens/new_contact_screen.dart';
import '../features/chats/screens/search_screen.dart';
import '../features/profile/models/user_profile.dart';
import '../features/profile/screens/edit_profile_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/profile/screens/settings_screen.dart';
import '../features/style/screens/style_screen.dart';
import '../features/updates/models/status_update.dart';
import '../features/updates/screens/create_status_screen.dart';
import '../features/updates/screens/status_viewer_screen.dart';
import '../features/updates/screens/updates_screen.dart';
import 'app_routes.dart';
import 'widgets/scaffold_with_nav_bar.dart';

/// Global root navigator key to allow pushing detail screens above the bottom navigation shell.
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// Creates a GoRouter configuration with a dedicated root navigator key and initial route.
///
/// Uses [StatefulShellRoute.indexedStack] to maintain persistent bottom navigation
/// and state preservation across the four primary tabs:
/// Chats, Calls, Updates, and Profile.
///
/// Secondary/detail screens are registered at the root navigator level so that
/// they push above the bottom navigation shell.
GoRouter createAppRouter({
  String initialLocation = AppRoutes.chats,
  GlobalKey<NavigatorState>? navigatorKey,
}) {
  final rootKey = navigatorKey ?? GlobalKey<NavigatorState>(debugLabel: 'root');

  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: initialLocation,
    redirect: (BuildContext context, GoRouterState state) {
      if (state.uri.path == '/') {
        return AppRoutes.chats;
      }
      return null;
    },
    routes: <RouteBase>[
      // -----------------------------------------------------------------------
      // Main Tab Shell (Stateful IndexedStack)
      // -----------------------------------------------------------------------
      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) {
              return ScaffoldWithNavBar(navigationShell: navigationShell);
            },
        branches: <StatefulShellBranch>[
          // Branch 0: Chats (Initial tab)
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.chats,
                name: AppRouteNames.chats,
                builder: (BuildContext context, GoRouterState state) {
                  return const ChatsScreen();
                },
              ),
            ],
          ),

          // Branch 1: Calls
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.calls,
                name: AppRouteNames.calls,
                builder: (BuildContext context, GoRouterState state) {
                  return const CallsScreen();
                },
              ),
            ],
          ),

          // Branch 2: Updates
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.updates,
                name: AppRouteNames.updates,
                builder: (BuildContext context, GoRouterState state) {
                  return const UpdatesScreen();
                },
              ),
            ],
          ),

          // Branch 3: Style
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.style,
                name: AppRouteNames.style,
                builder: (BuildContext context, GoRouterState state) {
                  return const StyleScreen();
                },
              ),
            ],
          ),

          // Branch 4: Profile
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.profile,
                name: AppRouteNames.profile,
                builder: (BuildContext context, GoRouterState state) {
                  return const ProfileScreen();
                },
              ),
            ],
          ),
        ],
      ),

      // -----------------------------------------------------------------------
      // Secondary / Detail Screens (Pushed above bottom navigation shell)
      // -----------------------------------------------------------------------
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.individualChat,
        name: AppRouteNames.individualChat,
        builder: (BuildContext context, GoRouterState state) {
          final chatId = state.pathParameters['id'] ?? 'unknown';
          return IndividualChatScreen(chatId: chatId);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.contactInfo,
        name: AppRouteNames.contactInfo,
        builder: (BuildContext context, GoRouterState state) {
          final conversation = state.extra is ChatConversation
              ? state.extra as ChatConversation
              : null;
          final chatId = state.uri.queryParameters['id'] ?? conversation?.id;
          return ContactInfoScreen(conversation: conversation, chatId: chatId);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.newChat,
        name: AppRouteNames.newChat,
        builder: (BuildContext context, GoRouterState state) {
          return const NewChatScreen();
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.newContact,
        name: AppRouteNames.newContact,
        builder: (BuildContext context, GoRouterState state) {
          return const NewContactScreen();
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.search,
        name: AppRouteNames.search,
        builder: (BuildContext context, GoRouterState state) {
          return const SearchScreen();
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.mediaViewer,
        name: AppRouteNames.mediaViewer,
        builder: (BuildContext context, GoRouterState state) {
          return const MediaViewerScreen();
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.callDetails,
        name: AppRouteNames.callDetails,
        builder: (BuildContext context, GoRouterState state) {
          final record = state.extra is CallRecord
              ? state.extra as CallRecord
              : null;
          return CallDetailsScreen(record: record);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.statusViewer,
        name: AppRouteNames.statusViewer,
        builder: (BuildContext context, GoRouterState state) {
          final status = state.extra is StatusUpdate
              ? state.extra as StatusUpdate
              : null;
          return StatusViewerScreen(status: status);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.createStatus,
        name: AppRouteNames.createStatus,
        builder: (BuildContext context, GoRouterState state) {
          return const CreateStatusScreen();
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.editProfile,
        name: AppRouteNames.editProfile,
        builder: (BuildContext context, GoRouterState state) {
          final profile = state.extra is UserProfile
              ? state.extra as UserProfile
              : null;
          return EditProfileScreen(profile: profile);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootKey,
        path: AppRoutes.settings,
        name: AppRouteNames.settings,
        builder: (BuildContext context, GoRouterState state) {
          return const SettingsScreen();
        },
      ),
    ],
  );
}

/// Central default GoRouter navigation configuration.
final GoRouter appRouter = createAppRouter(navigatorKey: rootNavigatorKey);
