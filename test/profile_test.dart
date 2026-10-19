import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chat_app/app.dart';
import 'package:chat_app/core/theme/theme.dart';
import 'package:chat_app/features/profile/profile.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/app_routes.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  Widget buildTestableProfileScreen() {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          surface: AppColors.surface,
          primary: AppColors.primary,
        ),
      ),
      home: const ProfileScreen(),
    );
  }

  group('ProfileScreen Rendering & Layout', () {
    testWidgets('Renders header with title and more options action', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableProfileScreen());
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsOneWidget);
      expect(find.byTooltip('More options'), findsOneWidget);
    });

    testWidgets('Renders profile identity with name, phone, and availability', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableProfileScreen());
      await tester.pumpAndSettle();

      // Top identity section
      expect(find.text('Mohammed Sami'), findsWidgets);
      expect(find.text('+91 XXXXX XXXXX'), findsWidgets);
      expect(find.text('Available to chat'), findsWidgets);
    });

    testWidgets(
      'Renders profile information card with Name, About, and Phone',
      (tester) async {
        await tester.pumpWidget(buildTestableProfileScreen());
        await tester.pumpAndSettle();

        expect(find.byType(ProfileInfoCard), findsOneWidget);
        expect(find.text('NAME'), findsOneWidget);
        expect(find.text('ABOUT'), findsOneWidget);
        expect(find.text('PHONE'), findsOneWidget);
      },
    );

    testWidgets('Renders all 6 Stitch settings items', (tester) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildTestableProfileScreen());
      await tester.pumpAndSettle();

      expect(find.text('SETTINGS'), findsOneWidget);
      expect(find.text('Preferences & Settings'), findsOneWidget);

      // 1. Account
      expect(find.text('Account'), findsOneWidget);
      expect(
        find.text('Security notifications and account details'),
        findsOneWidget,
      );

      // 2. Privacy
      expect(find.text('Privacy'), findsOneWidget);
      expect(find.text('Control who can see your information'), findsOneWidget);

      // 3. Chats
      expect(find.textContaining('Chats'), findsWidgets);
      expect(
        find.text('Theme, wallpaper and chat preferences'),
        findsOneWidget,
      );

      // 4. Notifications
      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('Message and call alerts'), findsOneWidget);

      // 5. Storage and data
      expect(find.text('Storage and data'), findsOneWidget);
      expect(find.text('Network usage and storage'), findsOneWidget);

      // 6. Help
      expect(find.text('Help'), findsOneWidget);
      expect(find.text('Help center and contact support'), findsOneWidget);
    });

    testWidgets('Renders app version footer label at bottom', (tester) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildTestableProfileScreen());
      await tester.pumpAndSettle();

      expect(find.text('Chat App · Version 1.0.0'), findsOneWidget);
    });
  });

  group('ProfileScreen Interactions & Local State', () {
    testWidgets('Tapping phone row displays read-only SIM notice', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableProfileScreen());
      await tester.pumpAndSettle();

      // Tap phone details
      await tester.tap(find.byTooltip('Phone details'));
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(
        find.textContaining('Phone number is linked to your SIM / device'),
        findsOneWidget,
      );
    });

    testWidgets('Tapping a settings row navigates to Settings screen', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter(initialLocation: AppRoutes.profile);
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Account settings row
      await tester.tap(find.text('Account'));
      await tester.pumpAndSettle();

      expect(find.byType(SettingsScreen), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Back navigation restores Profile screen
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.text('Mohammed Sami'), findsWidgets);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping edit name opens EditProfileScreen and saves update', (
      tester,
    ) async {
      final router = createAppRouter(initialLocation: AppRoutes.profile);
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap edit name button
      await tester.tap(find.byTooltip('Edit name'));
      await tester.pumpAndSettle();

      expect(find.byType(EditProfileScreen), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Enter new name
      await tester.enterText(
        find.widgetWithText(TextField, 'Mohammed Sami'),
        'Mohammed Sami Al-Fassi',
      );
      await tester.pumpAndSettle();

      // Tap Save
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      // Restored to ProfileScreen with updated name
      expect(find.text('Mohammed Sami Al-Fassi'), findsWidgets);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });
  });

  group('Navigation & Shared Bottom Navigation Shell', () {
    testWidgets('Profile tab is selectable in shared navigation shell', (
      tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Bottom nav is visible
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);

      // Switch to Profile tab
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsWidgets);
      expect(find.text('Mohammed Sami'), findsWidgets);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping FAB on Profile tab opens Edit Profile above shell', (
      tester,
    ) async {
      final router = createAppRouter(initialLocation: AppRoutes.profile);
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap FAB (edit profile on profile tab)
      await tester.tap(find.byTooltip('Edit Profile'));
      await tester.pumpAndSettle();

      expect(find.byType(EditProfileScreen), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);
    });
  });
}
