import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chat_app/app.dart';
import 'package:chat_app/features/chats/screens/new_chat_screen.dart';
import 'package:chat_app/features/chats/screens/individual_chat_screen.dart';
import 'package:chat_app/features/chats/widgets/contact_list_tile.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  group('New Chat Screen - Rendering & Elements', () {
    testWidgets(
      'Renders complete New Chat screen with header, search field, quick actions, and contact list',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Tap the FAB on Chats home to navigate to New Chat
        final fabFinder = find.byTooltip('New Chat');
        expect(fabFinder, findsOneWidget);
        await tester.tap(fabFinder);
        await tester.pumpAndSettle();

        expect(find.byType(NewChatScreen), findsOneWidget);

        // Header
        expect(find.text('New chat'), findsOneWidget);
        expect(find.byTooltip('Back'), findsOneWidget);
        expect(find.byTooltip('Create group'), findsOneWidget);

        // Search field
        expect(find.byType(TextField), findsOneWidget);
        expect(find.text('Search name or number'), findsOneWidget);

        // Quick Actions
        expect(find.text('New group'), findsOneWidget);
        expect(find.text('Create a group conversation'), findsOneWidget);
        expect(find.text('New contact'), findsOneWidget);
        expect(find.text('Add someone to your contacts'), findsOneWidget);

        // Directory counter
        expect(find.text('8 contacts'), findsOneWidget);

        // Verify contact rows
        expect(find.byType(ContactListTile), findsNWidgets(8));
        expect(find.text('Akbar Lazwardi'), findsOneWidget);
        expect(find.text('Ayana Izquierdo'), findsOneWidget);
        expect(find.text('Iman Rahman'), findsOneWidget);
        expect(find.text('Kaja Kumar'), findsOneWidget);
        expect(find.text('Khadija Dubois'), findsOneWidget);
        expect(find.text('Kira Lindegaard'), findsOneWidget);
        expect(find.text('Stella Martin'), findsOneWidget);
        expect(find.text('Zoya Ziegler'), findsOneWidget);
      },
    );
  });

  group('New Chat Screen - Search & Filtering', () {
    testWidgets('Filters contacts by name in real time', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New Chat'));
      await tester.pumpAndSettle();

      // Enter search query "Khadija"
      await tester.enterText(find.byType(TextField), 'Khadija');
      await tester.pumpAndSettle();

      expect(find.text('1 contact'), findsOneWidget);
      expect(find.byType(ContactListTile), findsOneWidget);
      expect(find.text('Khadija Dubois'), findsOneWidget);
      expect(find.text('Akbar Lazwardi'), findsNothing);

      // Clear search via close icon in search field
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();

      expect(find.text('8 contacts'), findsOneWidget);
      expect(find.byType(ContactListTile), findsNWidgets(8));
    });

    testWidgets(
      'Filters contacts by secondary fields (status or phone digits)',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('New Chat'));
        await tester.pumpAndSettle();

        // Search by status phrase "product launch"
        await tester.enterText(find.byType(TextField), 'product launch');
        await tester.pumpAndSettle();

        expect(find.byType(ContactListTile), findsOneWidget);
        expect(find.text('Iman Rahman'), findsOneWidget);

        // Search by phone digits "6541"
        await tester.enterText(find.byType(TextField), '6541');
        await tester.pumpAndSettle();

        expect(find.byType(ContactListTile), findsOneWidget);
        expect(find.text('Khadija Dubois'), findsOneWidget);
      },
    );

    testWidgets('Displays empty search state and allows clearing query', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New Chat'));
      await tester.pumpAndSettle();

      // Enter query with no matches
      await tester.enterText(find.byType(TextField), 'NonexistentContact');
      await tester.pumpAndSettle();

      expect(find.byType(ContactListTile), findsNothing);
      expect(find.text('No contacts found'), findsOneWidget);
      expect(
        find.text('Check the spelling or try searching a number'),
        findsOneWidget,
      );
      expect(find.text('Clear search'), findsOneWidget);

      // Tap clear search button
      await tester.tap(find.text('Clear search'));
      await tester.pumpAndSettle();

      expect(find.text('8 contacts'), findsOneWidget);
      expect(find.byType(ContactListTile), findsNWidgets(8));
    });
  });

  group('New Chat Screen - Quick Actions & Navigation', () {
    testWidgets('Tapping New Group opens interactive group creation sheet', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New Chat'));
      await tester.pumpAndSettle();

      // Tap "New group" row in Quick Actions
      await tester.tap(find.text('Create a group conversation'));
      await tester.pumpAndSettle();

      expect(find.text('New Group'), findsOneWidget);
      expect(find.text('0 selected'), findsOneWidget);

      // Toggle first contact (Akbar Lazwardi)
      await tester.tap(find.text('Akbar Lazwardi').last);
      await tester.pumpAndSettle();

      expect(find.text('1 selected'), findsOneWidget);

      // Dismiss modal sheet by tapping outside (top of screen)
      await tester.tapAt(const Offset(20, 50));
      await tester.pumpAndSettle();

      expect(find.byType(NewChatScreen), findsOneWidget);
    });

    testWidgets('Tapping New Contact navigates to New Contact placeholder', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New Chat'));
      await tester.pumpAndSettle();

      // Tap New contact
      await tester.tap(find.text('New contact'));
      await tester.pumpAndSettle();

      expect(find.text('New Contact Form Placeholder'), findsOneWidget);

      // Back returns to New Chat
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.byType(NewChatScreen), findsOneWidget);
    });

    testWidgets('Back button returns to Chats Home screen with bottom nav', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New Chat'));
      await tester.pumpAndSettle();

      expect(find.byType(NewChatScreen), findsOneWidget);

      // Tap Back in New Chat header
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.byType(NewChatScreen), findsNothing);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      expect(find.text('Visit Denpasar'), findsOneWidget);
    });
  });

  group('New Chat Screen - Contact Selection & Individual Chat', () {
    testWidgets(
      'Selecting contact with existing conversation opens that conversation',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('New Chat'));
        await tester.pumpAndSettle();

        // Select Khadija Dubois (existing conversation 'khadija-dubois')
        await tester.tap(find.text('Khadija Dubois'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);
        expect(find.text('Khadija Dubois'), findsWidgets);
        // Should render Khadija's existing conversation message
        expect(
          find.text('No, I think we can start at 8pm, wdyt?'),
          findsOneWidget,
        );

        // Back returns to New Chat
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(NewChatScreen), findsOneWidget);
      },
    );

    testWidgets(
      'Selecting contact without pre-existing conversation dynamically opens Individual Chat',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('New Chat'));
        await tester.pumpAndSettle();

        // Select Iman Rahman (dynamic contact conversion)
        await tester.tap(find.text('Iman Rahman'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);
        expect(find.text('Iman Rahman'), findsWidgets);
        expect(find.text('Busy with product launch'), findsWidgets);

        // Back returns to New Chat
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(NewChatScreen), findsOneWidget);
      },
    );
  });
}
