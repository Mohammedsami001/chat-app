import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// An overlapping 3-card media collage matching the Stitch chat feed specification:
/// left card rotated -7°, right card rotated +6°, center elevated card with
/// bottom gradient and a frosted '+N photos' counter pill.
class AppMediaStack extends StatelessWidget {
  const AppMediaStack({
    super.key,
    required this.centerImageUrl,
    this.leftImageUrl,
    this.rightImageUrl,
    this.additionalCount = 2,
    this.onTap,
  });

  /// The hero image shown on the center elevated card.
  final String centerImageUrl;

  /// Left tilted card image URL.
  final String? leftImageUrl;

  /// Right tilted card image URL.
  final String? rightImageUrl;

  /// Additional photos count shown on the counter pill (e.g. 2 for '+2 photos').
  final int additionalCount;

  /// Tap callback for the collage.
  final VoidCallback? onTap;

  Widget _buildCard({
    required AppThemeColors themeColors,
    required String? imageUrl,
    required double width,
    required double height,
    required double rotation,
    required Offset translation,
    required BoxShadow shadow,
    Border? border,
    Widget? overlay,
  }) {
    return Transform.translate(
      offset: translation,
      child: Transform.rotate(
        angle: rotation,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: themeColors.surfaceContainerHigh,
            borderRadius: AppDimensions.borderRadiusMd,
            border: border ?? Border.all(color: themeColors.borderSubtle),
            boxShadow: [shadow],
          ),
          child: ClipRRect(
            borderRadius: AppDimensions.borderRadiusMd,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (imageUrl != null && imageUrl.isNotEmpty)
                  Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => _buildPlaceholder(themeColors),
                  )
                else
                  _buildPlaceholder(themeColors),
                ?overlay,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(AppThemeColors themeColors) {
    return Container(
      color: themeColors.surfaceContainerHigh,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          color: themeColors.textSecondary,
          size: 28.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    Widget stack = SizedBox(
      width: AppDimensions.mediaStackWidth,
      height: AppDimensions.mediaStackHeight,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Left tilted card (-7°)
          Positioned(
            left: 2.0,
            top: 10.0,
            child: _buildCard(
              themeColors: themeColors,
              imageUrl: leftImageUrl,
              width: AppDimensions.mediaCardSideWidth,
              height: AppDimensions.mediaCardSideHeight,
              rotation: AppDimensions.mediaCardLeftRotation,
              translation: const Offset(0, 4.0),
              shadow: BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 16.0,
                offset: const Offset(-4, 6),
              ),
            ),
          ),

          // Right tilted card (+6°)
          Positioned(
            right: 8.0,
            top: 12.0,
            child: _buildCard(
              themeColors: themeColors,
              imageUrl: rightImageUrl,
              width: AppDimensions.mediaCardSideWidth,
              height: AppDimensions.mediaCardSideHeight,
              rotation: AppDimensions.mediaCardRightRotation,
              translation: const Offset(0, 6.0),
              shadow: BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 16.0,
                offset: const Offset(4, 6),
              ),
            ),
          ),

          // Center elevated card with counter pill
          Positioned(
            top: 2.0,
            child: _buildCard(
              themeColors: themeColors,
              imageUrl: centerImageUrl,
              width: AppDimensions.mediaCardCenterWidth,
              height: AppDimensions.mediaCardCenterHeight,
              rotation: 0.0,
              translation: const Offset(0, -4.0),
              border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
              shadow: BoxShadow(
                color: Colors.black.withValues(alpha: 0.60),
                blurRadius: 24.0,
                offset: const Offset(0, 10),
              ),
              overlay: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 48.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.85),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  if (additionalCount > 0)
                    Transform.translate(
                      offset: const Offset(0, -8.0),
                      child: ClipRRect(
                        borderRadius: AppDimensions.borderRadiusPill,
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 3.0,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.60),
                              borderRadius: AppDimensions.borderRadiusPill,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.15),
                              ),
                            ),
                            child: Text(
                              '+$additionalCount photos',
                              style: AppTypography.caption.copyWith(
                                color: Colors.white,
                                fontSize: 10.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      stack = GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: stack,
      );
    }

    return stack;
  }
}
