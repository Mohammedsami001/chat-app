import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chat_app/app.dart';
import 'package:chat_app/core/widgets/app_media_stack.dart';
import 'package:chat_app/features/chats/screens/chats_screen.dart';
import 'package:chat_app/features/chats/screens/individual_chat_screen.dart';
import 'package:chat_app/features/chats/widgets/chat_composer.dart';
import 'package:chat_app/features/chats/widgets/individual_chat_header.dart';
import 'package:chat_app/features/chats/widgets/message_bubble_view.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  group('Individual Chat Screen - Rendering & Elements', () {
    testWidgets('Renders complete Individual Chat screen for Visit Denpasar', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter(initialLocation: '/chat/visit-denpasar');
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Screen & Header
      expect(find.byType(IndividualChatScreen), findsOneWidget);
      expect(find.byType(IndividualChatHeader), findsOneWidget);
      expect(find.text('Visit Denpasar'), findsOneWidget);
      expect(find.textContaining('Akbar, Fawsy, Khai, Kira'), findsOneWidget);
      expect(find.byTooltip('Back'), findsOneWidget);
      expect(find.byTooltip('Video call'), findsOneWidget);
      expect(find.byTooltip('Voice call'), findsOneWidget);
      expect(find.byTooltip('Chat details'), findsOneWidget);

      // Bottom floating navigation bar should NOT be shown
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Timeline & Message Bubbles
      expect(find.byType(MessageBubbleView), findsWidgets);
      expect(find.text('Do we need to prepare a van?'), findsOneWidget);
      expect(find.text("Oh, I think that's a good idea"), findsOneWidget);
      expect(find.text('Now how we get that? 🤔'), findsOneWidget);
      expect(find.text('We can use my dad van'), findsOneWidget);
      expect(find.text("Oh that's nice Akbar"), findsOneWidget);
      expect(find.textContaining('@Rohmad'), findsOneWidget);

      // Timestamps and time dividers
      expect(find.text('8:16 PM'), findsWidgets);
      expect(find.text('8:19 PM'), findsWidgets);
      expect(find.text('8:21 PM'), findsWidgets);
      expect(find.text('8:22 PM'), findsWidgets);

      // Senders
      expect(find.text('Kira Lindegaard'), findsOneWidget);
      expect(find.text('Akbar Lazuardi'), findsOneWidget);
      expect(find.text('Khai Azzahra'), findsOneWidget);

      // Three-Card Media Collage Stack
      expect(find.byType(AppMediaStack), findsOneWidget);
      expect(find.text('+2 photos'), findsOneWidget);

      // Reaction pills
      expect(find.text('🔥'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('❤️'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);

      // Composer dock
      expect(find.byType(ChatComposer), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Type here'), findsOneWidget);
      expect(find.byTooltip('Add attachment'), findsOneWidget);
      expect(find.byTooltip('Open camera'), findsOneWidget);
    });
  });

  group('Individual Chat Screen - Composer & Messaging', () {
    testWidgets(
      'Typing text and tapping send appends message and clears input',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter(initialLocation: '/chat/visit-denpasar');
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        const testMessage = 'Count me in for the road trip!';

        // Enter text into composer
        await tester.enterText(find.byType(TextField), testMessage);
        await tester.pumpAndSettle();

        // Submit message
        await tester.testTextInput.receiveAction(TextInputAction.send);
        await tester.pumpAndSettle();

        // Verify message appears in timeline
        expect(find.text(testMessage), findsOneWidget);

        // Verify text field is cleared
        final textField = tester.widget<TextField>(find.byType(TextField));
        expect(textField.controller?.text, isEmpty);
      },
    );

    testWidgets('Tapping Send button icon also sends message', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter(initialLocation: '/chat/visit-denpasar');
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      const testMessage = 'I will bring the snacks!';

      await tester.enterText(find.byType(TextField), testMessage);
      await tester.pumpAndSettle();

      // Tap send icon button
      await tester.tap(find.byIcon(Icons.send_rounded));
      await tester.pumpAndSettle();

      expect(find.text(testMessage), findsOneWidget);
      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.controller?.text, isEmpty);
    });
  });

  group('Individual Chat Screen - Navigation', () {
    testWidgets('Back button pops back to Chats Home with bottom nav intact', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap on Visit Denpasar conversation
      await tester.tap(find.text('Visit Denpasar'));
      await tester.pumpAndSettle();

      expect(find.byType(IndividualChatScreen), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Tap Back button
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.byType(ChatsScreen), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping header title navigates to Contact Info screen', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter(initialLocation: '/chat/visit-denpasar');
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Visit Denpasar'));
      await tester.pumpAndSettle();

      expect(find.text('Contact Information'), findsOneWidget);
    });

    testWidgets('Tapping media collage navigates to Media Viewer screen', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final router = createAppRouter(initialLocation: '/chat/visit-denpasar');
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(AppMediaStack));
      await tester.pumpAndSettle();

      expect(find.text('Media'), findsWidgets);
      expect(find.text('Media Viewer'), findsOneWidget);
    });
  });
}
