import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chat_app/app.dart';
import 'package:chat_app/core/widgets/app_filter_chip.dart';
import 'package:chat_app/features/chats/screens/search_screen.dart';
import 'package:chat_app/features/chats/screens/individual_chat_screen.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  group('Search Screen - Rendering & Initial State', () {
    testWidgets(
      'Renders complete Search screen with header, search field, 5 category chips, recent searches, and recent conversations',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Tap the search button on Chats Home screen
        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        expect(find.byType(SearchScreen), findsOneWidget);

        // Header
        expect(find.byTooltip('Back'), findsOneWidget);
        expect(find.text('Search'), findsWidgets);
        expect(find.byTooltip('Filter options'), findsOneWidget);

        // Search Input
        expect(find.text('Search messages or people'), findsOneWidget);

        // 5 Category Chips
        expect(find.byType(AppFilterChip), findsNWidgets(5));
        expect(find.text('All'), findsOneWidget);
        expect(find.text('Messages'), findsOneWidget);
        expect(find.text('People'), findsOneWidget);
        expect(find.text('Groups'), findsOneWidget);
        expect(find.text('Media'), findsOneWidget);

        // State A: Recent Searches
        expect(find.text('RECENT SEARCHES'), findsOneWidget);
        expect(find.text('Clear all'), findsOneWidget);
        expect(find.text('Kira Lindegaard'), findsWidgets);
        expect(find.text('van'), findsOneWidget);
        expect(find.text('Khadija Dubois'), findsWidgets);

        // State A: Recent Conversations
        expect(find.text('RECENT CONVERSATIONS'), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsOneWidget);
      },
    );

    testWidgets(
      'Tapping a recent search item populates query and displays results',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        // Tap the recent search item "van"
        await tester.tap(find.text('van'));
        await tester.pumpAndSettle();

        // Should be in results view
        expect(find.textContaining('Found'), findsOneWidget);
        expect(find.text('MESSAGES'), findsOneWidget);
        expect(find.text('MEDIA'), findsOneWidget);
        expect(find.text('RELATED PEOPLE'), findsOneWidget);
        expect(find.text('GROUPS'), findsOneWidget);
      },
    );

    testWidgets(
      'Removing recent search item and clearing all recent searches',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        expect(find.text('van'), findsOneWidget);

        // Remove the "van" item via its remove button (the second remove icon)
        final removeButtons = find.byTooltip('Remove');
        expect(removeButtons, findsNWidgets(3));
        await tester.tap(removeButtons.at(1));
        await tester.pumpAndSettle();

        expect(find.text('van'), findsNothing);
        expect(find.byTooltip('Remove'), findsNWidgets(2));

        // Clear all recents
        await tester.tap(find.text('Clear all'));
        await tester.pumpAndSettle();

        expect(find.text('No recent searches'), findsOneWidget);
        expect(find.byTooltip('Remove'), findsNothing);
      },
    );
  });

  group('Search Screen - Live Keystroke & Case-Insensitive Matching', () {
    testWidgets(
      'Typing "van" performs case-insensitive search and matches across all categories',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        // Enter query "VAN" in uppercase
        await tester.enterText(find.byType(TextField), 'VAN');
        await tester.pumpAndSettle();

        // Results header
        expect(find.textContaining('Found'), findsOneWidget);
        expect(find.text('Sorted by relevance'), findsOneWidget);

        // Messages section
        expect(find.text('MESSAGES'), findsOneWidget);
        expect(find.textContaining('dad van'), findsOneWidget);

        // Media section
        expect(find.text('MEDIA'), findsOneWidget);
        expect(find.text('3 photos'), findsOneWidget);

        // People section
        expect(find.text('RELATED PEOPLE'), findsOneWidget);
        expect(find.text('Akbar Lazwardi'), findsOneWidget);
        expect(find.text('Message'), findsOneWidget);

        // Groups section
        expect(find.text('GROUPS'), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsWidgets);
      },
    );

    testWidgets('Empty search results state rendered for unmatched query', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'xyzunmatchedquery');
      await tester.pumpAndSettle();

      expect(
        find.text('No results found for "xyzunmatchedquery"'),
        findsOneWidget,
      );
      expect(
        find.text('Try searching for a different keyword, person, or group'),
        findsOneWidget,
      );
      expect(find.text('Clear search'), findsOneWidget);

      // Tap clear search button
      await tester.tap(find.text('Clear search'));
      await tester.pumpAndSettle();

      // Restored to State A (Recent searches)
      expect(find.text('RECENT SEARCHES'), findsOneWidget);
      expect(find.text('RECENT CONVERSATIONS'), findsOneWidget);
    });
  });

  group('Search Screen - Category Chip Filtering', () {
    testWidgets('Switching between category chips filters results accurately', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'van');
      await tester.pumpAndSettle();

      // In "All", all sections present
      expect(find.text('MESSAGES'), findsOneWidget);
      expect(find.text('MEDIA'), findsOneWidget);
      expect(find.text('RELATED PEOPLE'), findsOneWidget);
      expect(find.text('GROUPS'), findsOneWidget);

      // Tap "Messages" chip
      await tester.tap(find.text('Messages'));
      await tester.pumpAndSettle();

      expect(find.text('MESSAGES'), findsOneWidget);
      expect(find.text('MEDIA'), findsNothing);
      expect(find.text('RELATED PEOPLE'), findsNothing);
      expect(find.text('GROUPS'), findsNothing);

      // Tap "People" chip
      await tester.tap(find.text('People'));
      await tester.pumpAndSettle();

      expect(find.text('MESSAGES'), findsNothing);
      expect(find.text('MEDIA'), findsNothing);
      expect(find.text('RELATED PEOPLE'), findsOneWidget);
      expect(find.text('GROUPS'), findsNothing);

      // Tap "Groups" chip
      await tester.tap(find.text('Groups'));
      await tester.pumpAndSettle();

      expect(find.text('MESSAGES'), findsNothing);
      expect(find.text('MEDIA'), findsNothing);
      expect(find.text('RELATED PEOPLE'), findsNothing);
      expect(find.text('GROUPS'), findsOneWidget);

      // Tap "Media" chip
      await tester.tap(find.text('Media'));
      await tester.pumpAndSettle();

      expect(find.text('MESSAGES'), findsNothing);
      expect(find.text('MEDIA'), findsOneWidget);
      expect(find.text('RELATED PEOPLE'), findsNothing);
      expect(find.text('GROUPS'), findsNothing);

      // Tap "All" to restore
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();

      expect(find.text('MESSAGES'), findsOneWidget);
      expect(find.text('MEDIA'), findsOneWidget);
      expect(find.text('RELATED PEOPLE'), findsOneWidget);
      expect(find.text('GROUPS'), findsOneWidget);
    });
  });

  group('Search Screen - Navigation & Destinations', () {
    testWidgets('Tapping a message result opens Individual Chat screen', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Search'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'van');
      await tester.pumpAndSettle();

      // Tap the message card containing "dad van"
      await tester.tap(find.textContaining('dad van'));
      await tester.pumpAndSettle();

      expect(find.byType(IndividualChatScreen), findsOneWidget);
      expect(find.text('Visit Denpasar'), findsOneWidget);

      // Back returns to Search
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.byType(SearchScreen), findsOneWidget);
    });

    testWidgets(
      'Tapping Message button on person opens Individual Chat screen',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), 'van');
        await tester.pumpAndSettle();

        // Tap the "Message" button for Akbar Lazwardi
        await tester.tap(find.text('Message'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);
        expect(find.text('Akbar Lazwardi'), findsWidgets);

        // Back returns to Search
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(SearchScreen), findsOneWidget);
      },
    );

    testWidgets(
      'Back button on Search returns to Chats Home with bottom nav intact',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        expect(find.byType(SearchScreen), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Back button
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(SearchScreen), findsNothing);
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsOneWidget);
      },
    );
  });
}
