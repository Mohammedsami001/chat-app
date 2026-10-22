import 'package:chat_app/core/theme/theme.dart';
import 'package:chat_app/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrapWithTheme(Widget child) {
  return MaterialApp(
    theme: AppTheme.darkTheme,
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('Design System Tokens', () {
    test('AppColors verify exact Ivory & Charcoal design tokens', () {
      expect(AppColors.background, const Color(0xFFF7F7F5));
      expect(AppColors.primary, const Color(0xFF303030));
      expect(AppColors.surface, const Color(0xFFFFFFFF));
      expect(AppColors.textPrimary, const Color(0xFF242424));
      expect(AppColors.bubbleOutgoing, const Color(0xFF303030));
      expect(AppColors.bubbleIncoming, const Color(0xFFEAE9E4));
      expect(AppColors.surfaceInput, const Color(0xFFEDECE7));
      expect(AppColors.badgeRed, const Color(0xFFDC2626));
    });

    test('AppDimensions verify layout dimensions', () {
      expect(AppDimensions.navBarHeight, 62.0);
      expect(AppDimensions.radiusBase, 16.0);
      expect(AppDimensions.radiusPill, 9999.0);
      expect(AppDimensions.avatarBase, 48.0);
    });

    test('AppTypography has Plus Jakarta Sans font configuration', () {
      expect(AppTypography.fontFamily, 'Plus Jakarta Sans');
      expect(AppTypography.headerLarge.fontSize, 28.0);
    });
  });

  group('Reusable UI Components', () {
    testWidgets('AppSurface renders child and executes onTap', (tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        _wrapWithTheme(
          AppSurface(
            onTap: () => tapped = true,
            child: const Text('Surface Content'),
          ),
        ),
      );

      expect(find.text('Surface Content'), findsOneWidget);
      await tester.tap(find.text('Surface Content'));
      expect(tapped, isTrue);
    });

    testWidgets('AppIconButton renders icon and executes onPressed', (
      tester,
    ) async {
      bool pressed = false;
      await tester.pumpWidget(
        _wrapWithTheme(
          AppIconButton(
            icon: const Icon(Icons.search),
            onPressed: () => pressed = true,
          ),
        ),
      );

      expect(find.byIcon(Icons.search), findsOneWidget);
      await tester.tap(find.byType(AppIconButton));
      expect(pressed, isTrue);
    });

    testWidgets('AppButton renders label and handles tap', (tester) async {
      bool pressed = false;
      await tester.pumpWidget(
        _wrapWithTheme(
          AppButton(label: 'Follow', onPressed: () => pressed = true),
        ),
      );

      expect(find.text('Follow'), findsOneWidget);
      await tester.tap(find.text('Follow'));
      expect(pressed, isTrue);
    });

    testWidgets('AppFilterChip renders label, count, and selection states', (
      tester,
    ) async {
      bool selected = false;
      await tester.pumpWidget(
        _wrapWithTheme(
          AppFilterChip(
            label: 'Missed',
            isSelected: false,
            count: 3,
            onTap: () => selected = true,
          ),
        ),
      );

      expect(find.text('Missed'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      await tester.tap(find.text('Missed'));
      expect(selected, isTrue);
    });

    testWidgets('AppAvatar renders initials fallback and badges', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithTheme(
          const AppAvatar(
            name: 'Mohammed Sami',
            isOnline: true,
            unreadCount: 4,
          ),
        ),
      );

      expect(find.text('MS'), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
    });

    testWidgets('AppSearchField renders and updates text', (tester) async {
      String changedText = '';
      await tester.pumpWidget(
        _wrapWithTheme(
          AppSearchField(
            hintText: 'Search name or number',
            onChanged: (val) => changedText = val,
          ),
        ),
      );

      expect(find.text('Search name or number'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Kira');
      expect(changedText, 'Kira');
    });

    testWidgets(
      'AppChatBubble renders outgoing and incoming directional bubbles',
      (tester) async {
        await tester.pumpWidget(
          _wrapWithTheme(
            const Column(
              children: [
                AppChatBubble(
                  message: 'Do we need to prepare a van?',
                  isOutgoing: true,
                  timestamp: '8:16 PM',
                  isDelivered: true,
                ),
                AppChatBubble(
                  message: 'We can use my dad van',
                  isOutgoing: false,
                  senderName: 'Akbar Lazuardi',
                  timestamp: '8:19 PM',
                  reactions: [
                    AppReaction(emoji: '🔥', count: 3),
                    AppReaction(emoji: '❤️', count: 2),
                  ],
                ),
              ],
            ),
          ),
        );

        expect(find.text('Do we need to prepare a van?'), findsOneWidget);
        expect(find.text('We can use my dad van'), findsOneWidget);
        expect(find.text('Akbar Lazuardi'), findsOneWidget);
        expect(find.text('🔥'), findsOneWidget);
        expect(find.text('❤️'), findsOneWidget);
      },
    );

    testWidgets(
      'AppMediaStack renders overlapping cards and photo counter pill',
      (tester) async {
        await tester.pumpWidget(
          _wrapWithTheme(
            const AppMediaStack(centerImageUrl: '', additionalCount: 2),
          ),
        );

        expect(find.text('+2 photos'), findsOneWidget);
      },
    );
  });
}
