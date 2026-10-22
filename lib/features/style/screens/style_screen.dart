import 'package:flutter/material.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../models/writing_tone.dart';

/// Style & Tone screen accessible via the persistent floating bottom navigation.
///
/// Houses the independent Writing Tone / Style composition preferences
/// adhering to the unified Ivory & Charcoal design system.
class StyleScreen extends StatefulWidget {
  const StyleScreen({super.key});

  @override
  State<StyleScreen> createState() => _StyleScreenState();
}

class _StyleScreenState extends State<StyleScreen> {
  WritingTone _selectedTone = WritingTone.casual;

  void _onToneSelected(WritingTone tone) {
    setState(() {
      _selectedTone = tone;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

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
            Text(
              'Style & Tone',
              style: AppTypography.headerLarge.copyWith(
                color: themeColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6.0),
            Text(
              'Customize smart replies and message composition tone.',
              style: AppTypography.bodySmall.copyWith(
                color: themeColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24.0),

            // -----------------------------------------------------------------
            // Writing Tone / Style Section
            // -----------------------------------------------------------------
            _buildSectionHeader(
              title: 'WRITING STYLE',
              subtitle: 'Smart reply and composition tone',
              themeColors: themeColors,
            ),
            const SizedBox(height: 12.0),

            // Writing Tone Selector Card
            Container(
              decoration: BoxDecoration(
                color: themeColors.surface,
                borderRadius: AppDimensions.borderRadiusLg,
                border: Border.all(color: themeColors.border, width: 1.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10.0,
                    offset: const Offset(0, 2),
                  ),
                ],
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
                        selectedColor: themeColors.primary,
                        backgroundColor: themeColors.chipInactive,
                        labelStyle: TextStyle(
                          fontSize: 12.5,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isSelected
                              ? Colors.white
                              : themeColors.textSecondary,
                        ),
                        side: BorderSide(
                          color: isSelected
                              ? themeColors.primary
                              : themeColors.border,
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
                      color: themeColors.surfaceInput,
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(color: themeColors.border, width: 1.0),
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
                            color: themeColors.textSecondary,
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
