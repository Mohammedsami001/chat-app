import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chat_app/app.dart';
import 'package:chat_app/features/chats/screens/chats_screen.dart';
import 'package:chat_app/features/chats/widgets/chat_category_chips.dart';
import 'package:chat_app/features/chats/widgets/chats_header.dart';
import 'package:chat_app/features/chats/widgets/conversation_tile.dart';
import 'package:chat_app/features/chats/widgets/stories_tray.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  group('Chats Home Screen - Rendering & Elements', () {
    testWidgets(
      'Renders complete Chats screen with header, stories, chips, and list',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Header
        expect(find.byType(ChatsHeader), findsOneWidget);
        expect(
          find.text('Chats'),
          findsWidgets,
        ); // Header title + bottom nav tab
        expect(find.byTooltip('Search'), findsOneWidget);
        expect(find.byTooltip('Camera'), findsOneWidget);
        expect(find.byTooltip('More options'), findsOneWidget);

        // Stories Tray
        expect(find.byType(StoriesTray), findsOneWidget);
        expect(find.text('You'), findsOneWidget);
        expect(find.text('Kaja'), findsOneWidget);
        expect(find.text('Imran'), findsOneWidget);
        expect(find.text('Stella'), findsOneWidget);
        expect(find.text('Dina'), findsOneWidget);
        expect(find.text('Jim'), findsOneWidget);

        // Category filter chips
        expect(find.byType(ChatCategoryChips), findsOneWidget);
        expect(find.text('All'), findsOneWidget);
        expect(find.text('Favorites'), findsOneWidget);
        expect(find.text('Work'), findsOneWidget);
        expect(find.text('Groups'), findsOneWidget);
        expect(find.text('Communities'), findsOneWidget);

        // Conversation Tiles (initial All shows all 7 conversations)
        expect(find.byType(ConversationTile), findsNWidgets(7));
        expect(find.text('Visit Denpasar'), findsOneWidget);
        expect(find.text('Kira Lindegaard'), findsOneWidget);
        expect(find.text('Kaja Kumar'), findsOneWidget);
        expect(find.text('Ayana Izquierdo'), findsOneWidget);
        expect(find.text('Khadija Dubois'), findsOneWidget);
        expect(find.text('Cansaas'), findsOneWidget);
        expect(find.text('Zoya Ziegler'), findsOneWidget);

        // Bottom navigation capsule remains visible
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      },
    );

    testWidgets('Metadata elements display correctly on conversation cards', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Pin indicator & unread badge "4" on Visit Denpasar
      expect(find.byIcon(Icons.push_pin_rounded), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
      expect(find.text('24 mins'), findsOneWidget);
      expect(
        find.textContaining('Are they still open at sunday?'),
        findsOneWidget,
      );

      // Double blue check on Kira Lindegaard
      expect(find.byIcon(Icons.done_all_rounded), findsWidgets);
      expect(find.textContaining('Got it, thanks Kira!'), findsOneWidget);

      // Unread badge "2" on Khadija Dubois
      expect(find.text('2'), findsWidgets);
    });
  });

  group('Chats Home Screen - Filter Categories', () {
    testWidgets('Tapping Favorites filters to favorite conversations', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Favorites
      await tester.tap(find.text('Favorites'));
      await tester.pumpAndSettle();

      // Favorite contacts should be shown
      expect(find.text('Kira Lindegaard'), findsOneWidget);
      expect(find.text('Ayana Izquierdo'), findsOneWidget);
      expect(find.text('Zoya Ziegler'), findsOneWidget);

      // Non-favorites should not be shown
      expect(find.text('Visit Denpasar'), findsNothing);
      expect(find.text('Kaja Kumar'), findsNothing);
      expect(find.text('Cansaas'), findsNothing);
    });

    testWidgets('Tapping Work filters to work conversations', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Work
      await tester.tap(find.text('Work'));
      await tester.pumpAndSettle();

      expect(find.text('Visit Denpasar'), findsOneWidget);
      expect(find.text('Kaja Kumar'), findsOneWidget);
      expect(find.text('Khadija Dubois'), findsOneWidget);
      expect(find.text('Kira Lindegaard'), findsNothing);
    });

    testWidgets('Tapping Groups filters to group conversations', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Groups
      await tester.tap(find.text('Groups'));
      await tester.pumpAndSettle();

      expect(find.text('Visit Denpasar'), findsOneWidget);
      expect(find.text('Cansaas'), findsOneWidget);
      expect(find.text('Kira Lindegaard'), findsNothing);
    });

    testWidgets('Tapping Communities filters to community conversations', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Communities
      await tester.tap(find.text('Communities'));
      await tester.pumpAndSettle();

      expect(find.text('Cansaas'), findsOneWidget);
      expect(find.text('Visit Denpasar'), findsNothing);
      expect(find.text('Kira Lindegaard'), findsNothing);
    });

    testWidgets('Tapping All restores all conversations', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // First filter by Communities
      await tester.tap(find.text('Communities'));
      await tester.pumpAndSettle();
      expect(find.byType(ConversationTile), findsOneWidget);

      // Tap All to restore
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();
      expect(find.byType(ConversationTile), findsNWidgets(7));
    });
  });

  group('Chats Home Screen - Navigation & Interactions', () {
    testWidgets('Tapping conversation navigates to IndividualChatScreen', (
      WidgetTester tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Visit Denpasar conversation
      await tester.tap(find.text('Visit Denpasar'));
      await tester.pumpAndSettle();

      expect(find.text('Individual Chat: visit-denpasar'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Tap back button
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.byType(ChatsScreen), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping Search action navigates to Search screen', (
      WidgetTester tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();

      expect(find.text('Search'), findsWidgets);
      expect(find.byType(FloatingBottomNavBar), findsNothing);
    });

    testWidgets(
      'Tapping You add-story button navigates to Create Status screen',
      (WidgetTester tester) async {
        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('You'));
        await tester.pumpAndSettle();

        expect(find.text('Add Status'), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);
      },
    );

    testWidgets('Tapping a story avatar navigates to Status Viewer screen', (
      WidgetTester tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Kaja'));
      await tester.pumpAndSettle();

      expect(find.text('Status Story View'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);
    });
  });
}
