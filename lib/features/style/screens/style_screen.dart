import 'package:flutter/material.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/theme/app_theme_controller.dart';
import '../../../core/theme/app_theme_mode.dart';
import '../../../core/theme/app_typography.dart';
import '../models/writing_tone.dart';
import '../widgets/theme_preview_card.dart';

/// Style & Appearance screen accessible via the persistent floating bottom navigation.
///
/// Provides two independently configured sections:
/// 1. **App Appearance / Color Themes**: Instant reactive switching between Espresso,
///    Midnight Blue, and Obsidian AMOLED.
/// 2. **Writing Tone / Style**: Interactive selection of composition and smart-reply
///    tone without conflating with app appearance.
class StyleScreen extends StatefulWidget {
  const StyleScreen({super.key});

  @override
  State<StyleScreen> createState() => _StyleScreenState();
}

class _StyleScreenState extends State<StyleScreen> {
  WritingTone _selectedTone = WritingTone.casual;

  void _onThemeSelected(AppThemeMode mode) {
    AppThemeController.instance.setTheme(mode);
  }

  void _onToneSelected(WritingTone tone) {
    setState(() {
      _selectedTone = tone;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);
    final activeTheme = AppThemeController.instance.currentTheme;

    return Scaffold(
      backgroundColor: themeColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            20.0,
            16.0,
            20.0,
            AppDimensions.navBarHeight + 40.0,
          ),
          children: [
            // Screen Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Style & Theme',
                  style: AppTypography.headerLarge.copyWith(
                    color: themeColors.textPrimary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: themeColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(
                      color: themeColors.primary.withValues(alpha: 0.3),
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.palette_outlined,
                        size: 14.0,
                        color: themeColors.primary,
                      ),
                      const SizedBox(width: 4.0),
                      Text(
                        activeTheme.displayName,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: themeColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6.0),
            Text(
              'Customize your visual theme and message composition style.',
              style: AppTypography.bodySmall.copyWith(
                color: themeColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24.0),

            // -----------------------------------------------------------------
            // Section 1: App Appearance / Color Themes
            // -----------------------------------------------------------------
            _buildSectionHeader(
              title: 'COLOR THEMES',
              subtitle: 'Select an interface palette',
              themeColors: themeColors,
            ),
            const SizedBox(height: 12.0),

            // 3 Selectable Theme Cards
            for (final mode in AppThemeMode.values)
              ThemePreviewCard(
                mode: mode,
                isSelected: activeTheme == mode,
                onSelect: _onThemeSelected,
              ),

            const SizedBox(height: 24.0),

            // -----------------------------------------------------------------
            // Section 2: Writing Tone / Style
            // -----------------------------------------------------------------
            _buildSectionHeader(
              title: 'WRITING STYLE',
              subtitle: 'Smart reply and composition tone',
              themeColors: themeColors,
            ),
            const SizedBox(height: 12.0),

            // Writing Tone Selector Cards
            Container(
              decoration: BoxDecoration(
                color: themeColors.surface,
                borderRadius: AppDimensions.borderRadiusLg,
                border: Border.all(color: themeColors.border, width: 1.0),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Active Tone',
                    style: AppTypography.titleMedium.copyWith(
                      color: themeColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12.0),

                  // Tone selection chips
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: WritingTone.values.map((tone) {
                      final isSelected = _selectedTone == tone;
                      return ChoiceChip(
                        label: Text(tone.title),
                        selected: isSelected,
                        onSelected: (_) => _onToneSelected(tone),
                        selectedColor: themeColors.primary.withValues(
                          alpha: 0.2,
                        ),
                        backgroundColor: themeColors.surfaceContainerHigh,
                        labelStyle: TextStyle(
                          fontSize: 12.5,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isSelected
                              ? themeColors.primary
                              : themeColors.textSecondary,
                        ),
                        side: BorderSide(
                          color: isSelected
                              ? themeColors.primary
                              : themeColors.borderSubtle,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 6.0,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16.0),

                  // Selected Tone Description & Sample Output
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: themeColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(
                        color: themeColors.borderSubtle,
                        width: 1.0,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.auto_awesome_rounded,
                              size: 14.0,
                              color: themeColors.primary,
                            ),
                            const SizedBox(width: 6.0),
                            Expanded(
                              child: Text(
                                _selectedTone.subtitle,
                                style: AppTypography.caption.copyWith(
                                  color: themeColors.textSecondary,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Sample reply preview:',
                          style: TextStyle(
                            fontSize: 11.0,
                            fontWeight: FontWeight.w600,
                            color: themeColors.textTertiary,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 8.0,
                          ),
                          decoration: BoxDecoration(
                            color: themeColors.bubbleOutgoing,
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(color: themeColors.borderSubtle),
                          ),
                          child: Text(
                            _selectedTone.sample,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: themeColors.bubbleOutgoingText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
    required AppThemeColors themeColors,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTypography.caption.copyWith(
              fontSize: 11.0,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: themeColors.textSecondary,
            ),
          ),
          Text(
            subtitle,
            style: AppTypography.caption.copyWith(
              fontSize: 11.0,
              fontWeight: FontWeight.w500,
              color: themeColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
