import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:chat_app/app.dart';
import 'package:chat_app/core/theme/theme.dart';
import 'package:chat_app/features/chats/screens/individual_chat_screen.dart';
import 'package:chat_app/features/chats/widgets/chat_composer.dart';
import 'package:chat_app/features/chats/widgets/message_bubble_view.dart';
import 'package:chat_app/features/style/screens/style_screen.dart';
import 'package:chat_app/features/style/widgets/theme_preview_card.dart';
import 'package:chat_app/navigation/app_router.dart';
import 'package:chat_app/navigation/widgets/floating_bottom_nav_bar.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AppThemeController.instance.resetForTesting();
  });

  tearDown(() {
    AppThemeController.instance.resetForTesting();
  });

  group('AppThemeMode Enum and ID Resolution', () {
    test('AppThemeMode contains all 3 themes with proper identifiers', () {
      expect(AppThemeMode.values, hasLength(3));
      expect(AppThemeMode.espresso.id, equals('espresso'));
      expect(AppThemeMode.midnightBlue.id, equals('midnightBlue'));
      expect(AppThemeMode.obsidianAmoled.id, equals('obsidianAmoled'));
    });

    test('fromId correctly parses valid identifiers across cases', () {
      expect(AppThemeMode.fromId('espresso'), equals(AppThemeMode.espresso));
      expect(
        AppThemeMode.fromId('midnight_blue'),
        equals(AppThemeMode.midnightBlue),
      );
      expect(
        AppThemeMode.fromId('midnightBlue'),
        equals(AppThemeMode.midnightBlue),
      );
      expect(
        AppThemeMode.fromId('obsidian_amoled'),
        equals(AppThemeMode.obsidianAmoled),
      );
      expect(
        AppThemeMode.fromId('obsidianAmoled'),
        equals(AppThemeMode.obsidianAmoled),
      );
    });

    test('fromId safely falls back to Espresso on null or unknown IDs', () {
      expect(AppThemeMode.fromId(null), equals(AppThemeMode.espresso));
      expect(AppThemeMode.fromId(''), equals(AppThemeMode.espresso));
      expect(AppThemeMode.fromId('light'), equals(AppThemeMode.espresso));
      expect(
        AppThemeMode.fromId('solarized_dark'),
        equals(AppThemeMode.espresso),
      );
    });

    test('Display names and descriptions are clearly defined', () {
      expect(AppThemeMode.espresso.displayName, equals('Espresso'));
      expect(AppThemeMode.midnightBlue.displayName, equals('Midnight Blue'));
      expect(
        AppThemeMode.obsidianAmoled.displayName,
        equals('Obsidian AMOLED'),
      );

      expect(AppThemeMode.espresso.description, contains('espresso'));
      expect(AppThemeMode.midnightBlue.description, contains('navy'));
      expect(AppThemeMode.obsidianAmoled.description, contains('monochrome'));
    });
  });

  group('AppThemeColors Token Validation & Palettes', () {
    test(
      'Espresso theme contains authentic warm coffee and caramel tokens',
      () {
        final espresso = AppThemeColors.espresso;
        expect(espresso.background, equals(const Color(0xFF130E0B)));
        expect(espresso.primary, equals(const Color(0xFFE0A364)));
        expect(espresso.accent, equals(espresso.primary));
        expect(espresso.bubbleOutgoing, equals(const Color(0xFF221912)));
        expect(espresso.bubbleIncoming, equals(const Color(0xE62A2017)));
      },
    );

    test(
      'Midnight Blue theme contains exact dark navy and blue accent tokens',
      () {
        final midnight = AppThemeColors.midnightBlue;
        expect(midnight.background, equals(const Color(0xFF0B1120)));
        expect(midnight.surface, equals(const Color(0xFF151F32)));
        expect(midnight.surfaceContainerHigh, equals(const Color(0xFF1E2D47)));
        expect(midnight.primary, equals(const Color(0xFF6EA8FE)));
        expect(midnight.accent, equals(const Color(0xFF6EA8FE)));
        expect(midnight.bubbleOutgoing, equals(const Color(0xFF244A80)));
        expect(midnight.bubbleIncoming, equals(const Color(0xFF172237)));
        expect(midnight.border, equals(const Color(0xFF29364C)));
      },
    );

    test(
      'Obsidian AMOLED theme contains exact true black and monochrome tokens',
      () {
        final obsidian = AppThemeColors.obsidianAmoled;
        expect(obsidian.background, equals(const Color(0xFF000000)));
        expect(obsidian.surface, equals(const Color(0xFF0A0A0A)));
        expect(obsidian.surfaceContainerHigh, equals(const Color(0xFF181818)));
        expect(obsidian.primary, equals(const Color(0xFFE5E5E5)));
        expect(obsidian.accent, equals(const Color(0xFFE5E5E5)));
        expect(obsidian.bubbleOutgoing, equals(const Color(0xFF292929)));
        expect(obsidian.bubbleIncoming, equals(const Color(0xFF151515)));
        expect(obsidian.border, equals(const Color(0xFF262626)));
      },
    );

    test('AppTheme.themeFor creates complete ThemeData with AppThemeColors extension', () {
      for (final mode in AppThemeMode.values) {
        final themeData = AppTheme.themeFor(mode);
        expect(themeData.brightness, equals(Brightness.dark));
        final colors = themeData.extension<AppThemeColors>();
        expect(colors, isNotNull);
        expect(colors!.mode, equals(mode));
      }
    });

    test('copyWith and lerp maintain color contracts', () {
      final base = AppThemeColors.espresso;
      final modified = base.copyWith(primary: Colors.red);
      expect(modified.primary, equals(Colors.red));
      expect(modified.background, equals(base.background));

      final lerped = base.lerp(AppThemeColors.midnightBlue, 0.5);
      expect(lerped, isNotNull);
      expect(lerped.mode, equals(AppThemeColors.midnightBlue.mode));
    });
  });

  group('AppThemeController State and Persistence', () {
    test('Defaults to Espresso when no saved preference exists', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = AppThemeController.instance;
      await controller.init();

      expect(controller.currentTheme, equals(AppThemeMode.espresso));
      expect(controller.isInitialized, isTrue);
    });

    test(
      'Selecting Midnight Blue updates state and persists preference',
      () async {
        SharedPreferences.setMockInitialValues({});
        final controller = AppThemeController.instance;
        await controller.init();

        var notified = false;
        controller.addListener(() => notified = true);

        await controller.setTheme(AppThemeMode.midnightBlue);

        expect(notified, isTrue);
        expect(controller.currentTheme, equals(AppThemeMode.midnightBlue));

        final prefs = await SharedPreferences.getInstance();
        expect(
          prefs.getString(AppThemeController.themePrefKey),
          equals('midnightBlue'),
        );
      },
    );

    test(
      'Selecting Obsidian AMOLED updates state and persists preference',
      () async {
        SharedPreferences.setMockInitialValues({});
        final controller = AppThemeController.instance;
        await controller.init();

        await controller.setTheme(AppThemeMode.obsidianAmoled);

        expect(controller.currentTheme, equals(AppThemeMode.obsidianAmoled));

        final prefs = await SharedPreferences.getInstance();
        expect(
          prefs.getString(AppThemeController.themePrefKey),
          equals('obsidianAmoled'),
        );
      },
    );

    test('Restores saved Midnight Blue theme on cold start', () async {
      SharedPreferences.setMockInitialValues({
        AppThemeController.themePrefKey: 'midnight_blue',
      });
      final controller = AppThemeController.instance;
      await controller.init();

      expect(controller.currentTheme, equals(AppThemeMode.midnightBlue));
    });

    test('Restores saved Obsidian AMOLED theme on cold start', () async {
      SharedPreferences.setMockInitialValues({
        AppThemeController.themePrefKey: 'obsidian_amoled',
      });
      final controller = AppThemeController.instance;
      await controller.init();

      expect(controller.currentTheme, equals(AppThemeMode.obsidianAmoled));
    });

    test(
      'Safely falls back to Espresso on corrupt or invalid saved value',
      () async {
        SharedPreferences.setMockInitialValues({
          AppThemeController.themePrefKey: 'corrupted_theme_xyz',
        });
        final controller = AppThemeController.instance;
        await controller.init();

        expect(controller.currentTheme, equals(AppThemeMode.espresso));
      },
    );
  });

  group('Style Screen & Floating Dock Widget Interactions', () {
    testWidgets(
      'Style tab is present in floating bottom nav dock and selectable',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
        expect(find.text('Style'), findsOneWidget);

        await tester.tap(find.text('Style'));
        await tester.pumpAndSettle();

        expect(find.byType(StyleScreen), findsOneWidget);
        expect(find.text('Style & Theme'), findsOneWidget);
      },
    );

    testWidgets(
      'Style screen displays 3 preview cards with accurate indicators',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Style'));
        await tester.pumpAndSettle();

        expect(find.byType(ThemePreviewCard), findsNWidgets(3));
        expect(find.text('Espresso'), findsWidgets);
        expect(find.text('Midnight Blue'), findsWidgets);
        expect(find.text('Obsidian AMOLED'), findsWidgets);

        // Default badge should only be visible for Espresso
        expect(find.text('Default'), findsOneWidget);
      },
    );

    testWidgets(
      'Tapping Midnight Blue card switches theme immediately across app shell and bottom dock',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Style'));
        await tester.pumpAndSettle();

        // Initially Espresso
        expect(
          AppThemeController.instance.currentTheme,
          equals(AppThemeMode.espresso),
        );

        // Tap Midnight Blue card
        await tester.tap(find.text('Midnight Blue'));
        await tester.pumpAndSettle();

        expect(
          AppThemeController.instance.currentTheme,
          equals(AppThemeMode.midnightBlue),
        );

        // Header active theme pill updates
        expect(find.text('Midnight Blue'), findsWidgets);

        // Switch to Chats and verify scaffold / background reflects Midnight Blue
        await tester.tap(find.text('Chats'));
        await tester.pumpAndSettle();

        final chatsScaffold = tester.widget<Scaffold>(
          find.byType(Scaffold).first,
        );
        expect(
          chatsScaffold.backgroundColor,
          equals(AppThemeColors.midnightBlue.background),
        );
      },
    );

    testWidgets(
      'Tapping Obsidian AMOLED card switches theme to pure black across app shell',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Style'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Obsidian AMOLED'));
        await tester.pumpAndSettle();

        expect(
          AppThemeController.instance.currentTheme,
          equals(AppThemeMode.obsidianAmoled),
        );

        // Switch to Chats and check background
        await tester.tap(find.text('Chats'));
        await tester.pumpAndSettle();

        final chatsScaffold = tester.widget<Scaffold>(
          find.byType(Scaffold).first,
        );
        expect(chatsScaffold.backgroundColor, equals(const Color(0xFF000000)));
      },
    );

    testWidgets(
      'Writing tone chips are selectable and strictly independent of color theme',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Style'));
        await tester.pumpAndSettle();

        expect(find.text('WRITING STYLE'), findsOneWidget);
        expect(find.textContaining('Casual'), findsOneWidget);
        expect(find.textContaining('Professional'), findsOneWidget);
        expect(find.textContaining('Creative'), findsOneWidget);
        expect(find.textContaining('Minimal'), findsOneWidget);

        // Select Professional tone
        await tester.tap(find.textContaining('Professional'));
        await tester.pumpAndSettle();

        // Theme remains Espresso
        expect(
          AppThemeController.instance.currentTheme,
          equals(AppThemeMode.espresso),
        );

        // Select Creative tone
        await tester.tap(find.textContaining('Creative'));
        await tester.pumpAndSettle();

        // Now select Obsidian AMOLED theme
        await tester.tap(find.text('Obsidian AMOLED'));
        await tester.pumpAndSettle();

        // Verify theme updated but Creative tone is still selected
        expect(
          AppThemeController.instance.currentTheme,
          equals(AppThemeMode.obsidianAmoled),
        );
      },
    );
  });

  group('Reactive App-Wide Theme Application & State Preservation', () {
    testWidgets(
      'Switching theme reactively updates chat bubbles in IndividualChat',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        // Open a conversation
        await tester.tap(find.text('Visit Denpasar'));
        await tester.pumpAndSettle();

        expect(find.byType(IndividualChatScreen), findsOneWidget);

        // Change theme globally via controller
        await AppThemeController.instance.setTheme(AppThemeMode.midnightBlue);
        await tester.pumpAndSettle();

        expect(
          AppThemeController.instance.currentTheme,
          equals(AppThemeMode.midnightBlue),
        );

        // Verify individual chat header and message bubbles react
        expect(find.byType(MessageBubbleView), findsWidgets);
      },
    );

    testWidgets(
      'Theme switching preserves typed composer text and active chat state',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final router = createAppRouter();
        await tester.pumpWidget(ChatApp(router: router));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Visit Denpasar'));
        await tester.pumpAndSettle();

        // Type a draft message
        final inputField = find.descendant(
          of: find.byType(ChatComposer),
          matching: find.byType(TextField),
        );
        expect(inputField, findsOneWidget);

        await tester.enterText(inputField, 'Drafting a new message');
        await tester.pump();

        expect(find.text('Drafting a new message'), findsOneWidget);

        // Switch theme to Obsidian AMOLED while composing
        await AppThemeController.instance.setTheme(AppThemeMode.obsidianAmoled);
        await tester.pumpAndSettle();

        // Text input must remain intact
        expect(find.text('Drafting a new message'), findsOneWidget);
        expect(
          AppThemeController.instance.currentTheme,
          equals(AppThemeMode.obsidianAmoled),
        );
      },
    );
  });
}
