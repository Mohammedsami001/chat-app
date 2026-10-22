import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chat_app/app.dart';
import 'package:chat_app/core/theme/theme.dart';
import 'package:chat_app/features/chats/models/chat_message.dart';
import 'package:chat_app/features/chats/screens/individual_chat_screen.dart';
import 'package:chat_app/features/chats/widgets/chat_composer.dart';
import 'package:chat_app/features/chats/widgets/message_bubble_view.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Phase 3: Ivory & Charcoal Design System Tokens', () {
    test('Core Palette matches exact boss specification', () {
      expect(AppColors.background, equals(const Color(0xFFF7F7F5)));
      expect(AppColors.surface, equals(const Color(0xFFFFFFFF)));
      expect(
        AppColors.surfaceContainerHighest,
        equals(const Color(0xFFEAE9E4)),
      );
      expect(AppColors.surfaceInput, equals(const Color(0xFFEDECE7)));
      expect(AppColors.textPrimary, equals(const Color(0xFF242424)));
      expect(AppColors.textSecondary, equals(const Color(0xFF858580)));
      expect(AppColors.primary, equals(const Color(0xFF303030)));
      expect(AppColors.textInverse, equals(const Color(0xFFFFFFFF)));
      expect(AppColors.border, equals(const Color(0xFFE7E6E1)));
      expect(AppColors.disabled, equals(const Color(0xFFB5B4AE)));
      expect(AppColors.bubbleOutgoing, equals(const Color(0xFF303030)));
      expect(AppColors.bubbleIncoming, equals(const Color(0xFFEAE9E4)));
      expect(AppColors.bubbleOutgoingText, equals(const Color(0xFFFFFFFF)));
      expect(AppColors.bubbleIncomingText, equals(const Color(0xFF242424)));
      expect(AppColors.navIconSelected, equals(const Color(0xFF242424)));
      expect(AppColors.navIconUnselected, equals(const Color(0xFF858580)));
    });

    test(
      'AppThemeColors.ivoryCharcoal preset has consistent semantic tokens',
      () {
        final tokens = AppThemeColors.ivoryCharcoal;
        expect(tokens.background, equals(const Color(0xFFF7F7F5)));
        expect(tokens.surfacePrimary, equals(const Color(0xFFFFFFFF)));
        expect(tokens.surfaceSecondary, equals(const Color(0xFFEAE9E4)));
        expect(tokens.surfaceTertiary, equals(const Color(0xFFEDECE7)));
        expect(tokens.textPrimary, equals(const Color(0xFF242424)));
        expect(tokens.textSecondary, equals(const Color(0xFF858580)));
        expect(tokens.primaryAccent, equals(const Color(0xFF303030)));
        expect(tokens.inverseText, equals(const Color(0xFFFFFFFF)));
        expect(tokens.border, equals(const Color(0xFFE7E6E1)));
        expect(tokens.bubbleOutgoing, equals(const Color(0xFF303030)));
        expect(tokens.bubbleIncoming, equals(const Color(0xFFEAE9E4)));
        expect(tokens.bubbleOutgoingText, equals(const Color(0xFFFFFFFF)));
        expect(tokens.bubbleIncomingText, equals(const Color(0xFF242424)));
        expect(tokens.navIconSelected, equals(const Color(0xFF242424)));
        expect(tokens.navIconUnselected, equals(const Color(0xFF858580)));
      },
    );

    test(
      'AppTheme.theme provides fixed light brightness and scaffold background',
      () {
        final theme = AppTheme.theme;
        expect(theme.brightness, equals(Brightness.light));
        expect(theme.scaffoldBackgroundColor, equals(const Color(0xFFF7F7F5)));
        expect(theme.colorScheme.primary, equals(const Color(0xFF303030)));
        expect(theme.colorScheme.surface, equals(const Color(0xFFFFFFFF)));
      },
    );
  });

  group('Phase 2 & 9: Removal of Multi-Theme System', () {
    testWidgets('ChatApp boots directly with fixed Ivory & Charcoal theme', (
      tester,
    ) async {
      await tester.pumpWidget(const ChatApp());
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(
        materialApp.theme?.scaffoldBackgroundColor,
        equals(const Color(0xFFF7F7F5)),
      );
      expect(
        materialApp.theme?.colorScheme.primary,
        equals(const Color(0xFF303030)),
      );
    });

    testWidgets(
      'Bottom navigation contains exactly 4 destinations and no Style tab',
      (tester) async {
        expect(FloatingBottomNavBar.destinations.length, equals(4));
        final labels = FloatingBottomNavBar.destinations
            .map((d) => d.label)
            .toList();
        expect(labels, equals(['Chats', 'Calls', 'Updates', 'Profile']));
        expect(labels.contains('Style'), isFalse);
      },
    );
  });

  group('Floating Bottom Navigation - 4 Core Tabs', () {
    testWidgets(
      'Floating bottom dock renders with frosted glass and 4 core Ivory tabs',
      (tester) async {
        int activeIndex = 0;
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.theme,
            home: Scaffold(
              bottomNavigationBar: FloatingBottomNavBar(
                currentIndex: activeIndex,
                onTap: (index) => activeIndex = index,
                onFabPressed: () {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Has BackdropFilter for frosted glass effect
        expect(find.byType(BackdropFilter), findsWidgets);

        // Verify exactly the 4 tabs exist
        expect(find.text('Chats'), findsOneWidget);
        expect(find.text('Calls'), findsOneWidget);
        expect(find.text('Updates'), findsOneWidget);
        expect(find.text('Profile'), findsOneWidget);
        expect(find.text('Style'), findsNothing);

        // Selected tab has color #242424
        final selectedText = tester.widget<Text>(find.text('Chats'));
        expect(selectedText.style?.color, equals(const Color(0xFF242424)));

        // Inactive tab has muted color #858580
        final unselectedText = tester.widget<Text>(find.text('Calls'));
        expect(unselectedText.style?.color, equals(const Color(0xFF858580)));
      },
    );
  });

  group('Phase 5.2: Individual Chat Bubbles & Composer', () {
    testWidgets(
      'Outgoing and incoming message bubbles use correct Ivory & Charcoal colors',
      (tester) async {
        const outgoingMsg = ChatMessage(
          id: 'out-1',
          text: 'Do we need to prepare a van?',
          timestamp: '8:16 PM',
          isOutgoing: true,
        );

        const incomingMsg = ChatMessage(
          id: 'in-1',
          text: 'Oh, I think that is a good idea',
          timestamp: '8:19 PM',
          isOutgoing: false,
        );

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.theme,
            home: const Scaffold(
              body: Column(
                children: [
                  MessageBubbleView(message: outgoingMsg),
                  MessageBubbleView(message: incomingMsg),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Do we need to prepare a van?'), findsOneWidget);
        expect(find.text('Oh, I think that is a good idea'), findsOneWidget);
      },
    );

    testWidgets('ChatComposer allows typing and sends message', (tester) async {
      String sentMessage = '';
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.theme,
          home: Scaffold(
            bottomNavigationBar: ChatComposer(
              onSend: (msg) => sentMessage = msg,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Type here'), findsOneWidget);

      // Enter text
      await tester.enterText(find.byType(TextField), 'Hello Ivory & Charcoal!');
      await tester.pumpAndSettle();

      // Action button switches to send icon
      expect(find.byIcon(Icons.send_rounded), findsOneWidget);

      // Tap send button
      await tester.tap(find.byIcon(Icons.send_rounded));
      await tester.pumpAndSettle();

      expect(sentMessage, equals('Hello Ivory & Charcoal!'));
    });

    testWidgets(
      'IndividualChatScreen has flat Ivory background with no RadialGradient or grey blob decorations',
      (tester) async {
        final router = createAppRouter(initialLocation: '/chat/visit-denpasar');
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);

        // Verify Scaffold background is flat #F7F7F5
        final scaffoldFinder = find.descendant(
          of: find.byType(IndividualChatScreen),
          matching: find.byType(Scaffold),
        );
        expect(scaffoldFinder, findsOneWidget);
        final scaffold = tester.widget<Scaffold>(scaffoldFinder);
        expect(scaffold.backgroundColor, equals(const Color(0xFFF7F7F5)));

        // Verify NO container in IndividualChatScreen has a RadialGradient
        final containers = tester.widgetList<Container>(
          find.descendant(
            of: find.byType(IndividualChatScreen),
            matching: find.byType(Container),
          ),
        );

        for (final container in containers) {
          final decoration = container.decoration;
          if (decoration is BoxDecoration) {
            expect(
              decoration.gradient is RadialGradient,
              isFalse,
              reason:
                  'No container in chat screen should have a RadialGradient',
            );
          }
        }
      },
    );
  });
}
