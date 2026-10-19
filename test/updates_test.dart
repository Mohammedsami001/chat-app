import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chat_app/app.dart';
import 'package:chat_app/core/theme/theme.dart';
import 'package:chat_app/features/updates/updates.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/app_routes.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  Widget buildTestableUpdatesScreen() {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          surface: AppColors.surface,
          primary: AppColors.primary,
        ),
      ),
      home: const UpdatesScreen(),
    );
  }

  group('UpdatesScreen Rendering & Elements', () {
    testWidgets(
      'Renders header with title, Camera button, and Text status button',
      (tester) async {
        await tester.pumpWidget(buildTestableUpdatesScreen());
        await tester.pumpAndSettle();

        expect(find.text('Updates'), findsOneWidget);
        expect(find.byTooltip('Camera'), findsOneWidget);
        expect(find.byTooltip('Text status'), findsOneWidget);
      },
    );

    testWidgets('Renders My Status section with avatar and add affordance', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableUpdatesScreen());
      await tester.pumpAndSettle();

      expect(find.text('STATUS'), findsOneWidget);
      expect(find.text('My status'), findsOneWidget);
      expect(find.text('Tap to add a status update'), findsOneWidget);
      expect(find.byIcon(Icons.add_rounded), findsOneWidget);
      expect(find.byTooltip('Status settings'), findsOneWidget);
    });

    testWidgets('Renders Recent Updates with 4 unviewed contacts', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableUpdatesScreen());
      await tester.pumpAndSettle();

      expect(find.text('RECENT UPDATES'), findsOneWidget);
      expect(find.text('4 new'), findsOneWidget);

      expect(find.text('Kira Lindegaard'), findsOneWidget);
      expect(find.text('12 minutes ago'), findsOneWidget);

      expect(find.text('Khadija Dubois'), findsOneWidget);
      expect(find.text('28 minutes ago'), findsOneWidget);

      expect(find.text('Ayana Izquierdo'), findsOneWidget);
      expect(find.text('1 hour ago'), findsOneWidget);

      expect(find.text('Stella Martin'), findsOneWidget);
      expect(find.text('2 hours ago'), findsOneWidget);
    });

    testWidgets('Renders Viewed Updates with previously viewed contacts', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildTestableUpdatesScreen());
      await tester.pumpAndSettle();

      expect(find.text('VIEWED UPDATES'), findsOneWidget);
      expect(find.text('Kaja Kumar'), findsOneWidget);
      expect(find.text('Yesterday, 9:20 PM'), findsOneWidget);

      expect(find.text('Zoya Ziegler'), findsOneWidget);
      expect(find.text('Yesterday, 4:15 PM'), findsOneWidget);

      expect(find.text('Iman Rahman'), findsOneWidget);
      expect(find.text('Yesterday, 11:05 AM'), findsOneWidget);
    });

    testWidgets(
      'Renders Discover Updates with channel discovery and Follow button',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestableUpdatesScreen());
        await tester.pumpAndSettle();

        expect(find.text('DISCOVER UPDATES'), findsOneWidget);
        expect(
          find.text('Find updates from channels and creators you follow.'),
          findsOneWidget,
        );
        expect(find.text('Design Digest'), findsOneWidget);
        expect(find.text('142K followers'), findsOneWidget);
        expect(find.text('Follow'), findsOneWidget);
      },
    );
  });

  group('UpdatesScreen Interactions & State', () {
    testWidgets(
      'Tapping Follow button toggles to Following and shows feedback',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestableUpdatesScreen());
        await tester.pumpAndSettle();

        // Tap Follow
        await tester.tap(find.text('Follow'));
        await tester.pumpAndSettle();

        expect(find.text('Following'), findsOneWidget);
        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('Following Design Digest'), findsOneWidget);

        // Tap again to unfollow
        await tester.tap(find.text('Following'));
        await tester.pumpAndSettle();

        expect(find.text('Follow'), findsOneWidget);
        expect(find.text('Unfollowed Design Digest'), findsOneWidget);
      },
    );

    testWidgets('Tapping status settings icon shows privacy notice', (
      tester,
    ) async {
      await tester.pumpWidget(buildTestableUpdatesScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Status settings'));
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Status privacy: My contacts'), findsOneWidget);
    });
  });

  group('Navigation & Shared Bottom Navigation Shell', () {
    testWidgets('Updates tab is selectable in shared navigation shell', (
      tester,
    ) async {
      final router = createAppRouter();
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      // Switch to Updates
      await tester.tap(find.text('Updates'));
      await tester.pumpAndSettle();

      expect(find.text('Updates'), findsWidgets);
      expect(find.text('STATUS'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping My status opens CreateStatusScreen above shell', (
      tester,
    ) async {
      final router = createAppRouter(initialLocation: AppRoutes.updates);
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('My status'));
      await tester.pumpAndSettle();

      expect(find.byType(CreateStatusScreen), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsNothing);

      // Back navigation restores Updates screen with shell
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      expect(find.text('STATUS'), findsOneWidget);
      expect(find.byType(FloatingBottomNavBar), findsOneWidget);
    });

    testWidgets('Tapping Camera icon button opens CreateStatusScreen', (
      tester,
    ) async {
      final router = createAppRouter(initialLocation: AppRoutes.updates);
      await tester.pumpWidget(ChatApp(router: router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Camera'));
      await tester.pumpAndSettle();

      expect(find.byType(CreateStatusScreen), findsOneWidget);

      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      expect(find.text('STATUS'), findsOneWidget);
    });

    testWidgets(
      'Tapping a contact status opens StatusViewerScreen above shell',
      (tester) async {
        final router = createAppRouter(initialLocation: AppRoutes.updates);
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Tap Kira Lindegaard update
        await tester.tap(find.text('Kira Lindegaard'));
        await tester.pumpAndSettle();

        expect(find.byType(StatusViewerScreen), findsOneWidget);
        expect(find.text('Status Story View'), findsOneWidget);
        expect(find.textContaining('Kira Lindegaard'), findsWidgets);
        expect(find.byType(FloatingBottomNavBar), findsNothing);

        // Back navigation restores Updates screen
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.text('STATUS'), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      },
    );
  });
}
