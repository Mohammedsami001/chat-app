import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chat_app/app.dart';
import 'package:chat_app/core/theme/theme.dart';
import 'package:chat_app/features/calls/calls.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/app_routes.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  Widget buildTestableCallsScreen() {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          surface: AppColors.surface,
          primary: AppColors.primary,
        ),
      ),
      home: const CallsScreen(),
    );
  }

  group('CallsScreen Rendering and Layout', () {
    testWidgets('Renders header with title, search button, and more options', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      // Top title
      expect(find.text('Calls'), findsOneWidget);

      // Search button with tooltip
      expect(find.byTooltip('Search calls'), findsOneWidget);

      // More options button with tooltip
      expect(find.byTooltip('More options'), findsOneWidget);
    });

    testWidgets('Displays Stay Connected quick-action section', (tester) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      expect(find.text('STAY CONNECTED'), findsOneWidget);
      expect(find.text('Reach your people anytime.'), findsOneWidget);
      expect(find.text('Start voice'), findsOneWidget);
      expect(find.text('Audio call'), findsOneWidget);
      expect(find.text('Start video'), findsOneWidget);
      expect(find.text('Face to face'), findsOneWidget);
    });

    testWidgets('Displays all 4 category filter chips', (tester) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      expect(find.text('All'), findsOneWidget);
      expect(find.text('Missed'), findsOneWidget);
      expect(find.text('Incoming'), findsOneWidget);
      expect(find.text('Outgoing'), findsOneWidget);
    });

    testWidgets('Displays initial call history with date groups and records', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      expect(find.text('RECENT'), findsOneWidget);
      expect(find.text('TODAY'), findsOneWidget);

      // Records in Today group
      expect(find.text('Kira Lindegaard'), findsOneWidget);
      expect(find.text('Visit Denpasar'), findsOneWidget);
      expect(find.text('Khadija Dubois'), findsOneWidget);
      expect(find.text('Ayana Izquierdo'), findsOneWidget);

      // Scroll to reveal Yesterday group
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();

      expect(find.text('YESTERDAY'), findsOneWidget);
      expect(find.text('Akbar Lazwardi'), findsOneWidget);
      expect(find.text('Kaja Kumar'), findsOneWidget);
      expect(find.text('Stella Martin'), findsOneWidget);
      expect(find.text('Zoya Ziegler'), findsOneWidget);
    });
  });

  group('Call Filtering Logic', () {
    testWidgets('Filters for Missed calls displays only missed records', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      // Tap 'Missed' chip
      await tester.tap(find.text('Missed'));
      await tester.pumpAndSettle();

      // Missed records (Khadija Dubois, Kaja Kumar)
      expect(find.text('Khadija Dubois'), findsOneWidget);
      expect(find.text('Kaja Kumar'), findsOneWidget);

      // Non-missed records should NOT be present
      expect(find.text('Kira Lindegaard'), findsNothing);
      expect(find.text('Visit Denpasar'), findsNothing);
      expect(find.text('Ayana Izquierdo'), findsNothing);
      expect(find.text('Akbar Lazwardi'), findsNothing);
      expect(find.text('Stella Martin'), findsNothing);
      expect(find.text('Zoya Ziegler'), findsNothing);
    });

    testWidgets(
      'Filters for Incoming calls displays only non-missed incoming',
      (tester) async {
        await tester.pumpWidget(buildTestableCallsScreen());
        await tester.pumpAndSettle();

        // Tap 'Incoming' chip
        await tester.tap(find.text('Incoming'));
        await tester.pumpAndSettle();

        // Incoming records (Kira Lindegaard, Ayana Izquierdo, Stella Martin)
        expect(find.text('Kira Lindegaard'), findsOneWidget);
        expect(find.text('Ayana Izquierdo'), findsOneWidget);
        expect(find.text('Stella Martin'), findsOneWidget);

        // Outgoing & Missed should not be present
        expect(find.text('Visit Denpasar'), findsNothing);
        expect(find.text('Khadija Dubois'), findsNothing);
        expect(find.text('Akbar Lazwardi'), findsNothing);
        expect(find.text('Kaja Kumar'), findsNothing);
        expect(find.text('Zoya Ziegler'), findsNothing);
      },
    );

    testWidgets('Filters for Outgoing calls displays only outgoing records', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      // Tap 'Outgoing' chip
      await tester.tap(find.text('Outgoing'));
      await tester.pumpAndSettle();

      // Outgoing records (Visit Denpasar, Akbar Lazwardi, Zoya Ziegler)
      expect(find.text('Visit Denpasar'), findsOneWidget);
      expect(find.text('Akbar Lazwardi'), findsOneWidget);
      expect(find.text('Zoya Ziegler'), findsOneWidget);

      // Incoming & Missed should not be present
      expect(find.text('Kira Lindegaard'), findsNothing);
      expect(find.text('Khadija Dubois'), findsNothing);
      expect(find.text('Ayana Izquierdo'), findsNothing);
      expect(find.text('Kaja Kumar'), findsNothing);
      expect(find.text('Stella Martin'), findsNothing);
    });

    testWidgets('Switching back to All restores all call records', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      // Tap 'Missed'
      await tester.tap(find.text('Missed'));
      await tester.pumpAndSettle();
      expect(find.text('Kira Lindegaard'), findsNothing);

      // Tap 'All'
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();
      expect(find.text('Kira Lindegaard'), findsOneWidget);
      expect(find.text('Visit Denpasar'), findsOneWidget);
    });
  });

  group('Simulated Call Actions & Local Feedback', () {
    testWidgets(
      'Tapping Start voice shows simulation notice without real call',
      (tester) async {
        await tester.pumpWidget(buildTestableCallsScreen());
        await tester.pumpAndSettle();

        await tester.tap(find.text('Start voice'));
        await tester.pumpAndSettle();

        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.textContaining('Voice Call simulation'), findsOneWidget);
      },
    );

    testWidgets(
      'Tapping Start video shows simulation notice without real call',
      (tester) async {
        await tester.pumpWidget(buildTestableCallsScreen());
        await tester.pumpAndSettle();

        await tester.tap(find.text('Start video'));
        await tester.pumpAndSettle();

        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.textContaining('Video Call simulation'), findsOneWidget);
      },
    );

    testWidgets('Tapping call action button on row shows simulation notice', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableCallsScreen());
      await tester.pumpAndSettle();

      // Tap call action for Kira Lindegaard
      await tester.tap(find.byTooltip('Call Kira Lindegaard'));
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(
        find.textContaining(
          'Voice call simulation: Calling Kira Lindegaard...',
        ),
        findsOneWidget,
      );
    });
  });

  group('Navigation & Shared Bottom Navigation Shell', () {
    testWidgets('Calls tab is selectable in shared navigation shell', (
      tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Bottom nav is visible
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);

      // Switch to Calls
      await tester.tap(find.text('Calls'));
      await tester.pumpAndSettle();

      // Calls screen title and quick actions should be visible
      expect(find.text('Calls'), findsWidgets);
      expect(find.text('STAY CONNECTED'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping search button navigates to Search screen', (
      tester,
    ) async {
      final router = createAppRouter(initialLocation: AppRoutes.calls);
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Search calls icon button
      await tester.tap(find.byTooltip('Search calls'));
      await tester.pumpAndSettle();

      // Search screen should be displayed
      expect(find.text('Search messages or people'), findsOneWidget);

      // Back navigation restores Calls screen
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.text('STAY CONNECTED'), findsOneWidget);
    });

    testWidgets('Tapping a call record row opens Call Details screen', (
      tester,
    ) async {
      final router = createAppRouter(initialLocation: AppRoutes.calls);
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Tap Kira Lindegaard call row
      await tester.tap(find.text('Kira Lindegaard'));
      await tester.pumpAndSettle();

      // Call details screen opened above shell
      expect(find.text('Call Details'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Back button restores Calls screen
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();

      expect(find.text('STAY CONNECTED'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });
  });
}
