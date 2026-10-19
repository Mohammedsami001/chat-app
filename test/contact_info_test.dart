import 'package:chat_app/app.dart';
import 'package:chat_app/features/chats/screens/contact_info_screen.dart';
import 'package:chat_app/features/chats/screens/individual_chat_screen.dart';
import 'package:chat_app/features/chats/widgets/individual_chat_header.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  void setViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  group('Contact Information Screen - Rendering & Elements', () {
    testWidgets(
      'Renders Contact Information for Khadija Dubois with all sections',
      (WidgetTester tester) async {
        setViewport(tester);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Open Individual Chat from Chats list
        await tester.tap(find.text('Khadija Dubois'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);

        // Tap header to open Contact Info
        await tester.tap(find.byType(IndividualChatHeader));
        await tester.pumpAndSettle();

        // Header title & Back button
        expect(find.byType(ContactInfoScreen), findsOneWidget);
        expect(find.text('Contact Information'), findsOneWidget);
        expect(find.byTooltip('Back'), findsOneWidget);
        expect(find.byTooltip('Options'), findsOneWidget);

        // Bottom floating nav bar should NOT be shown on secondary screen
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Profile details
        expect(find.text('Khadija Dubois'), findsWidgets);
        expect(find.text('+12-6541-1234'), findsOneWidget);

        // Statistics Row
        expect(find.text('Messages'), findsOneWidget);
        expect(find.text('12,145'), findsOneWidget);
        expect(find.text('Groups'), findsOneWidget);
        expect(find.text('94'), findsOneWidget);
        expect(find.text('Spaces'), findsOneWidget);
        expect(find.text('48'), findsOneWidget);

        // Media and Photos Preview
        expect(find.text('Media and photos'), findsOneWidget);
        expect(find.text('Open Media Viewer'), findsOneWidget);
        expect(find.text('+42'), findsOneWidget);

        // Primary Settings
        expect(find.text('Notification'), findsOneWidget);
        expect(find.text('Media visibility'), findsOneWidget);
        expect(find.text('Bookmarked'), findsOneWidget);
        expect(find.text('Lock Chat'), findsOneWidget);
        expect(find.byType(Switch), findsOneWidget);

        // Secondary Settings
        expect(find.text('Encryption'), findsOneWidget);
        expect(find.text('Messages are end-to-end encrypted'), findsOneWidget);
        expect(find.text('Disappearing messages'), findsOneWidget);
        expect(find.text('Off'), findsOneWidget);

        // Danger Zone
        expect(find.text('Block Khadija Dubois'), findsOneWidget);
      },
    );

    testWidgets(
      'Renders Group Contact Information for Visit Denpasar with members',
      (WidgetTester tester) async {
        setViewport(tester);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Open Visit Denpasar chat
        await tester.tap(find.text('Visit Denpasar'));
        await tester.pumpAndSettle();

        // Tap header title
        await tester.tap(find.text('Visit Denpasar'));
        await tester.pumpAndSettle();

        expect(find.text('Contact Information'), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsOneWidget);

        // Group members list
        expect(find.text('6 participants'), findsOneWidget);
        expect(find.text('Khadija Dubois'), findsWidgets);
        expect(find.text('Group Admin'), findsOneWidget);
        expect(find.text('Akbar Lazuardi'), findsOneWidget);
        expect(find.text('Kira Lindegaard'), findsOneWidget);

        // Group destructive action
        expect(find.text('Exit Visit Denpasar'), findsOneWidget);
      },
    );
  });

  group('Contact Information Screen - Interactive Settings', () {
    testWidgets('Toggling Lock Chat switch updates state and shows SnackBar', (
      WidgetTester tester,
    ) async {
      setViewport(tester);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Khadija Dubois'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(IndividualChatHeader));
      await tester.pumpAndSettle();

      final switchFinder = find.byType(Switch);
      expect(switchFinder, findsOneWidget);

      Switch switchWidget = tester.widget<Switch>(switchFinder);
      expect(switchWidget.value, isFalse);

      // Tap the switch
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();

      switchWidget = tester.widget<Switch>(switchFinder);
      expect(switchWidget.value, isTrue);
      expect(find.text('Chat locked with device security'), findsOneWidget);
    });

    testWidgets('Tapping Disappearing messages cycles duration', (
      WidgetTester tester,
    ) async {
      setViewport(tester);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Khadija Dubois'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(IndividualChatHeader));
      await tester.pumpAndSettle();

      expect(find.text('Off'), findsOneWidget);

      // Tap Disappearing messages row
      await tester.tap(find.text('Disappearing messages'));
      await tester.pumpAndSettle();

      // Now should be 24 hours
      expect(find.text('24 hours'), findsOneWidget);
      expect(
        find.text('Disappearing messages set to 24 hours'),
        findsOneWidget,
      );
    });

    testWidgets('Tapping Encryption shows information dialog and dismisses', (
      WidgetTester tester,
    ) async {
      setViewport(tester);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Khadija Dubois'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(IndividualChatHeader));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Encryption'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(
        find.textContaining('Messages and calls are end-to-end encrypted'),
        findsOneWidget,
      );

      // Tap OK
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets(
      'Tapping Block shows confirmation dialog with Cancel and Block',
      (WidgetTester tester) async {
        setViewport(tester);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Khadija Dubois'));
        await tester.pumpAndSettle();

        await tester.tap(find.byType(IndividualChatHeader));
        await tester.pumpAndSettle();

        // Tap Block row
        await tester.tap(find.text('Block Khadija Dubois'));
        await tester.pumpAndSettle();

        // Confirmation dialog is shown
        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.text('Block Khadija Dubois?'), findsOneWidget);
        expect(
          find.text(
            'Blocked contacts will no longer be able to call you or send you messages.',
          ),
          findsOneWidget,
        );

        // Tap Cancel
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsNothing);
        expect(find.text('Block Khadija Dubois'), findsOneWidget);

        // Tap Block again and confirm
        await tester.tap(find.text('Block Khadija Dubois'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Block'));
        await tester.pumpAndSettle();

        expect(find.byType(AlertDialog), findsNothing);
        expect(find.text('Blocked'), findsOneWidget);
        expect(find.text('Khadija Dubois has been blocked'), findsOneWidget);
      },
    );
  });

  group('Contact Information Screen - Navigation & Media', () {
    testWidgets('Back button navigates back to Individual Chat', (
      WidgetTester tester,
    ) async {
      setViewport(tester);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Visit Denpasar'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Visit Denpasar'));
      await tester.pumpAndSettle();

      expect(find.text('Contact Information'), findsOneWidget);

      // Tap Back button
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      // Should be back on Visit Denpasar chat
      expect(find.text('Contact Information'), findsNothing);
      expect(find.text('Visit Denpasar'), findsOneWidget);
      expect(find.text('Do we need to prepare a van?'), findsOneWidget);
    });

    testWidgets('Tapping Open Media Viewer navigates to Media Viewer screen', (
      WidgetTester tester,
    ) async {
      setViewport(tester);

      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Khadija Dubois'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(IndividualChatHeader));
      await tester.pumpAndSettle();

      // Tap Open Media Viewer
      await tester.tap(find.text('Open Media Viewer'));
      await tester.pumpAndSettle();

      expect(find.text('Media Viewer'), findsOneWidget);

      // Back from Media Viewer -> Contact Info
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.text('Contact Information'), findsOneWidget);
    });
  });
}
