import 'package:chat_app/app.dart';
import 'package:chat_app/core/widgets/widgets.dart';
import 'package:chat_app/features/calls/screens/call_details_screen.dart';
import 'package:chat_app/features/chats/screens/contact_info_screen.dart';
import 'package:chat_app/features/chats/screens/individual_chat_screen.dart';
import 'package:chat_app/features/chats/screens/new_chat_screen.dart';
import 'package:chat_app/features/chats/screens/search_screen.dart';
import 'package:chat_app/features/profile/screens/edit_profile_screen.dart';
import 'package:chat_app/features/profile/screens/settings_screen.dart';
import 'package:chat_app/features/updates/screens/create_status_screen.dart';
import 'package:chat_app/features/updates/screens/status_viewer_screen.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Phase 5 - Comprehensive End-to-End Integration Journey', () {
    testWidgets(
      'Full Chat flow: Chats -> Individual Chat -> Send Message -> Contact Info -> Back',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // 1. Initial State: Chats tab active
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsOneWidget);

        // 2. Open Individual Chat
        await tester.tap(find.text('Visit Denpasar'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // 3. Send message locally
        await tester.enterText(
          find.byType(TextField),
          'Integration test message',
        );
        await tester.pump();
        await tester.tap(find.byTooltip('Send message'));
        await tester.pumpAndSettle();

        expect(find.text('Integration test message'), findsOneWidget);

        // 4. Navigate to Contact Info
        await tester.tap(find.byTooltip('Chat details'));
        await tester.pumpAndSettle();

        expect(find.byType(ContactInfoScreen), findsOneWidget);
        expect(find.text('Contact Information'), findsOneWidget);

        // 5. Back from Contact Info returns to Individual Chat
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);
        expect(find.text('Integration test message'), findsOneWidget);

        // 6. Back from Individual Chat returns to Chats Home
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.text('Visit Denpasar'), findsOneWidget);
      },
    );

    testWidgets(
      'New Chat flow: FAB -> New Chat -> Search contact -> Select -> Individual Chat',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // 1. Tap FAB on Chats tab
        await tester.tap(find.byTooltip('New Chat'));
        await tester.pumpAndSettle();

        expect(find.byType(NewChatScreen), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // 2. Search for a specific contact
        await tester.enterText(
          find.widgetWithText(TextField, 'Search name or number'),
          'Kira',
        );
        await tester.pumpAndSettle();

        expect(find.text('Kira Lindegaard'), findsOneWidget);

        // 3. Select contact
        await tester.tap(find.text('Kira Lindegaard'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);

        // 4. Back button returns to New Chat or Chats
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        // 5. Pop back to Chats
        if (find.byType(NewChatScreen).evaluate().isNotEmpty) {
          await tester.tap(find.byTooltip('Back'));
          await tester.pumpAndSettle();
        }

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      },
    );

    testWidgets(
      'Search integration flow: Header Search -> Query -> Results -> Navigate',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Tap search in header
        await tester.tap(find.byTooltip('Search'));
        await tester.pumpAndSettle();

        expect(find.byType(SearchScreen), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Search for 'van'
        await tester.enterText(
          find.widgetWithText(TextField, 'Search messages or people'),
          'van',
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('van'), findsWidgets);

        // Tap back to return to Chats
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      },
    );

    testWidgets(
      'Calls flow: Tab switch -> Filters -> Call Details -> Back -> Quick action',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // 1. Switch to Calls
        await tester.tap(find.text('Calls'));
        await tester.pumpAndSettle();

        expect(find.text('Stay Connected'.toUpperCase()), findsOneWidget);

        // 2. Filter tabs
        await tester.tap(find.text('Missed'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('All'));
        await tester.pumpAndSettle();

        // 3. Tap a call record to open Call Details
        await tester.tap(find.text('Incoming voice call · 8:42 PM'));
        await tester.pumpAndSettle();

        expect(find.byType(CallDetailsScreen), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Options button on CallDetailsScreen
        await tester.tap(find.byTooltip('Options'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.textContaining('Call options'), findsOneWidget);

        // 4. Back to Calls
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);

        // 5. Quick action voice call simulation
        await tester.tap(find.text('Start voice'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.textContaining('Voice Call simulation'), findsOneWidget);
      },
    );

    testWidgets(
      'Updates flow: Tab switch -> Status viewer -> Create status -> Channel follow',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // 1. Switch to Updates
        await tester.tap(find.text('Updates'));
        await tester.pumpAndSettle();

        expect(find.text('RECENT UPDATES'), findsOneWidget);

        // 2. Open contact status viewer
        await tester.tap(find.text('Khadija Dubois'));
        await tester.pumpAndSettle();

        expect(find.byType(StatusViewerScreen), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Options button on StatusViewerScreen
        await tester.tap(find.byTooltip('Options'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.textContaining('Status options'), findsOneWidget);

        // Back to Updates
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);

        // 3. Open Create Status
        await tester.tap(find.byTooltip('Text status'));
        await tester.pumpAndSettle();

        expect(find.byType(CreateStatusScreen), findsOneWidget);

        // Tap Text Status button inside CreateStatusScreen
        await tester.tap(find.widgetWithText(AppButton, 'Text Status'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Text status simulation'), findsOneWidget);

        // Close Create Status
        await tester.tap(find.byTooltip('Close'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);

        // 4. Channel follow toggle
        await tester.scrollUntilVisible(
          find.text('Follow'),
          100.0,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(find.text('Follow'), findsOneWidget);
        await tester.tap(find.text('Follow'));
        await tester.pumpAndSettle();

        expect(find.text('Following'), findsOneWidget);
      },
    );

    testWidgets(
      'Profile flow: Tab switch -> Edit name -> Save -> Settings list -> Back',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // 1. Switch to Profile
        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        expect(find.text('Mohammed Sami'), findsOneWidget);

        // 2. Tap edit name
        await tester.tap(find.byTooltip('Edit name'));
        await tester.pumpAndSettle();

        expect(find.byType(EditProfileScreen), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Tap change photo badge
        await tester.tap(find.byTooltip('Change photo'));
        await tester.pump();
        expect(find.textContaining('Photo update simulation'), findsOneWidget);

        // Update name
        await tester.enterText(
          find.widgetWithText(TextField, 'Mohammed Sami'),
          'Mohammed Sami Al-Fassi',
        );
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();

        expect(find.text('Mohammed Sami Al-Fassi'), findsWidgets);

        // 3. Tap Account settings row
        await tester.tap(find.text('Account'));
        await tester.pumpAndSettle();

        expect(find.byType(SettingsScreen), findsOneWidget);

        // Back to Profile
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      },
    );
  });

  group('Phase 5 - Viewport Responsiveness & Layout Stability', () {
    const viewports = <String, Size>{
      'Small Mobile (360x640)': Size(360, 640),
      'Standard Mobile (390x844)': Size(390, 844),
      'Large Mobile (412x915)': Size(412, 915),
      'Tablet / Wide (800x1280)': Size(800, 1280),
    };

    for (final entry in viewports.entries) {
      testWidgets('Renders app cleanly on ${entry.key} without overflow', (
        WidgetTester tester,
      ) async {
        tester.view.physicalSize = entry.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // 1. Chats tab
        expect(find.text('Chats'), findsWidgets);
        expect(tester.takeException(), isNull);

        // 2. Calls tab
        await tester.tap(find.text('Calls'));
        await tester.pumpAndSettle();
        expect(find.text('Calls'), findsWidgets);
        expect(tester.takeException(), isNull);

        // 3. Updates tab
        await tester.tap(find.text('Updates'));
        await tester.pumpAndSettle();
        expect(find.text('Updates'), findsWidgets);
        expect(tester.takeException(), isNull);

        // 4. Profile tab
        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();
        expect(find.text('Profile'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
