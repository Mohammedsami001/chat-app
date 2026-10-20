import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../app_routes.dart';
import 'floating_bottom_nav_bar.dart';

/// The root scaffold containing the StatefulNavigationShell and the persistent
/// shared floating bottom navigation bar with contextual Floating Action Button.
class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTabSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  void _handleFabPressed(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;
    switch (currentIndex) {
      case 0: // Chats tab -> Opens New Chat
        context.pushNamed(AppRouteNames.newChat);
      case 1: // Calls tab -> Opens New Call (contact selection)
        context.pushNamed(AppRouteNames.newChat);
      case 2: // Updates tab -> Opens Create Status
        context.pushNamed(AppRouteNames.createStatus);
      case 3: // Style tab -> Style options notice
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppThemeColors.of(context).surfaceContainerHigh,
            content: Text(
              'Customize appearance and styles below',
              style: TextStyle(color: AppThemeColors.of(context).textPrimary),
            ),
            duration: const Duration(milliseconds: 1500),
          ),
        );
      case 4: // Profile tab -> Opens Edit Profile
        context.pushNamed(AppRouteNames.editProfile);
      default:
        context.pushNamed(AppRouteNames.newChat);
    }
  }

  String _getFabTooltip(int index) {
    switch (index) {
      case 0:
        return 'New Chat';
      case 1:
        return 'New Call';
      case 2:
        return 'New Status';
      case 3:
        return 'Style Options';
      case 4:
        return 'Edit Profile';
      default:
        return 'New Action';
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
      body: Stack(
        children: [
          // Current branch's screen
          navigationShell,

          // Persistent Floating Bottom Navigation Bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
                child: FloatingBottomNavBar(
                  currentIndex: navigationShell.currentIndex,
                  onTap: _onTabSelected,
                  onFabPressed: () => _handleFabPressed(context),
                  fabTooltip: _getFabTooltip(navigationShell.currentIndex),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
