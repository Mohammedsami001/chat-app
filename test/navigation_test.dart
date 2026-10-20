import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chat_app/app.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  group('Navigation Architecture & Tab Switching', () {
    testWidgets(
      'App opens with Chats as initial destination and bottom nav visible',
      (WidgetTester tester) async {
        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Four tabs should be visible in the bottom nav
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.text('Chats'), findsWidgets);
        expect(find.text('Calls'), findsOneWidget);
        expect(find.text('Updates'), findsOneWidget);
        expect(find.text('Profile'), findsOneWidget);

        // ChatsScreen content
        expect(find.text('Visit Denpasar'), findsOneWidget);
      },
    );

    testWidgets(
      'Tapping bottom nav tabs updates destination and preserves stack',
      (WidgetTester tester) async {
        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Switch to Calls
        await tester.tap(find.text('Calls'));
        await tester.pumpAndSettle();

        expect(find.text('Calls'), findsWidgets);
        expect(find.text('Incoming voice call · 8:42 PM'), findsOneWidget);

        // Switch to Updates
        await tester.tap(find.text('Updates'));
        await tester.pumpAndSettle();

        expect(find.text('Updates'), findsWidgets);
        expect(find.text('12 minutes ago'), findsOneWidget);

        // Switch to Profile
        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        expect(find.text('Profile'), findsWidgets);
        expect(find.text('Mohammed Sami'), findsOneWidget);
        expect(find.text('Preferences & Settings'), findsOneWidget);

        // Switch back to Chats
        await tester.tap(find.text('Chats'));
        await tester.pumpAndSettle();

        expect(find.text('Visit Denpasar'), findsOneWidget);
      },
    );
  });

  group('Secondary Routes & Stack Behavior', () {
    testWidgets(
      'Pushing secondary screen opens above shell and hides bottom nav',
      (WidgetTester tester) async {
        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Tap on a chat item to open individual chat
        await tester.tap(find.text('Visit Denpasar'));
        await tester.pumpAndSettle();

        // IndividualChatScreen should be displayed
        expect(find.text('Individual Chat: visit-denpasar'), findsOneWidget);

        // The floating bottom navigation bar must NOT be visible on detail screen
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Tap back button
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        // Restored back to Chats screen and bottom nav bar is visible again
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsOneWidget);
      },
    );

    testWidgets(
      'Search button opens search screen and back navigation restores chats',
      (WidgetTester tester) async {
        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        expect(find.text('Search messages or people'), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsOneWidget);
      },
    );

    testWidgets('Contact info and Media viewer multi-level navigation works', (
      WidgetTester tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Open individual chat
      await tester.tap(find.text('Visit Denpasar'));
      await tester.pumpAndSettle();

      // Open Contact Info from individual chat
      await tester.tap(find.text('View Contact Information'));
      await tester.pumpAndSettle();

      expect(find.text('Contact Information'), findsOneWidget);
      expect(find.text('Khadija Dubois'), findsWidgets);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Open Media Viewer from Contact Info
      await tester.tap(find.text('Open Media Viewer'));
      await tester.pumpAndSettle();

      expect(find.text('Media Viewer'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Back from Media Viewer -> Contact Info
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Contact Information'), findsOneWidget);

      // Back from Contact Info -> Individual Chat
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Individual Chat: visit-denpasar'), findsOneWidget);

      // Back from Individual Chat -> Chats
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });
  });

  group('Floating Action Button Behavior', () {
    testWidgets('Tapping FAB on Chats tab opens New Chat above shell', (
      WidgetTester tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // FAB has tooltip 'New Chat'
      final fabFinder = find.byTooltip('New Chat');
      expect(fabFinder, findsOneWidget);

      await tester.tap(fabFinder);
      await tester.pumpAndSettle();

      // Should be in NewChatScreen
      expect(find.text('New chat'), findsOneWidget);
      expect(find.text('New contact'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Can navigate further to New Contact
      await tester.tap(find.text('New contact'));
      await tester.pumpAndSettle();

      expect(find.text('New Contact Form Placeholder'), findsOneWidget);

      // Back to New Chat
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('New chat'), findsOneWidget);

      // Back to Chats
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping FAB on Updates tab opens Create Status', (
      WidgetTester tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Switch to Updates
      await tester.tap(find.text('Updates'));
      await tester.pumpAndSettle();

      final fabFinder = find.byTooltip('New Status');
      expect(fabFinder, findsOneWidget);

      await tester.tap(fabFinder);
      await tester.pumpAndSettle();

      expect(find.text('Add Status'), findsOneWidget);
      expect(find.text('Create Status Update'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping FAB on Profile tab opens Edit Profile', (
      WidgetTester tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Switch to Profile
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      final fabFinder = find.byTooltip('Edit Profile');
      expect(fabFinder, findsOneWidget);

      await tester.tap(fabFinder);
      await tester.pumpAndSettle();

      expect(find.text('Edit Profile'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });
  });

  group('Translucent Frosted Glass Bottom Navigation', () {
    testWidgets(
      'FloatingBottomNavBar applies ClipRRect, BackdropFilter, and frosted glass dock styling',
      (WidgetTester tester) async {
        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // 1. Verify FloatingBottomNavBar is present
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);

        // 2. Verify BackdropFilter is used for frosted glass effect inside navbar (capsule & FAB)
        expect(
          find.descendant(
            of: find.byType(FloatingBottomNavBar),
            matching: find.byType(BackdropFilter),
          ),
          findsNWidgets(2),
        );

        // 3. Verify ClipRRect is used around the capsule to constrain blur to pill shape
        expect(
          find.descendant(
            of: find.byType(FloatingBottomNavBar),
            matching: find.byType(ClipRRect),
          ),
          findsOneWidget,
        );

        // 4. Verify ClipOval is used around the circular FAB
        expect(
          find.descendant(
            of: find.byType(FloatingBottomNavBar),
            matching: find.byType(ClipOval),
          ),
          findsOneWidget,
        );

        // 5. Switching tabs preserves translucent glass dock and updates active tab styling
        await tester.tap(find.text('Calls'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.byType(BackdropFilter), findsAtLeastNWidgets(2));

        await tester.tap(find.text('Updates'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      },
    );
  });
}
