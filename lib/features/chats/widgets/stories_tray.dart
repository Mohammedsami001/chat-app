import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../navigation/app_routes.dart';
import '../models/story_item.dart';

/// Horizontal Stories/Status tray section matching the Stitch reference.
///
/// Displays the current user's 'You' add-status affordance followed by
/// contact status bubbles with custom espresso-amber rings and count badges.
class StoriesTray extends StatelessWidget {
  const StoriesTray({
    super.key,
    required this.stories,
    this.onAddStoryTap,
    this.onStoryTap,
  });

  /// The list of status/story items to display.
  final List<StoryItem> stories;

  /// Optional custom callback when 'You' is tapped.
  final VoidCallback? onAddStoryTap;

  /// Optional custom callback when a story is tapped.
  final ValueChanged<StoryItem>? onStoryTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 94.0,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        itemCount: stories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16.0),
        itemBuilder: (context, index) {
          final item = stories[index];
          if (item.isUser) {
            return _buildAddStoryTile(context, item);
          }
          return _buildStoryTile(context, item);
        },
      ),
    );
  }

  Widget _buildAddStoryTile(BuildContext context, StoryItem item) {
    return InkWell(
      onTap:
          onAddStoryTap ?? () => context.pushNamed(AppRouteNames.createStatus),
      borderRadius: BorderRadius.circular(30.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56.0,
            height: 56.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF29201B),
              border: Border.all(color: const Color(0xFF574439), width: 1.5),
            ),
            child: const Center(
              child: Icon(
                Icons.add_rounded,
                size: 20.0,
                color: Color(0xFFC2B2A6),
              ),
            ),
          ),
          const SizedBox(height: 6.0),
          Text(
            item.name,
            style: AppTypography.caption.copyWith(
              fontSize: 11.0,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFAB9E94),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryTile(BuildContext context, StoryItem item) {
    final ringColor =
        item.ringColor ??
        (item.isViewed ? const Color(0xFF5A3A26) : AppColors.primaryWarm);
    final isViewed = item.isViewed;

    return Opacity(
      opacity: isViewed ? 0.75 : 1.0,
      child: InkWell(
        onTap: () {
          if (onStoryTap != null) {
            onStoryTap!(item);
          } else {
            context.pushNamed(AppRouteNames.statusViewer);
          }
        },
        borderRadius: BorderRadius.circular(30.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Story ring outer container
                Container(
                  width: 56.0,
                  height: 56.0,
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ringColor,
                      width: isViewed ? 1.5 : 2.0,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(2.0),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.background,
                    ),
                    child: ClipOval(
                      child:
                          item.avatarUrl != null && item.avatarUrl!.isNotEmpty
                          ? Image.network(
                              item.avatarUrl!,
                              fit: BoxFit.cover,
                              width: 44.0,
                              height: 44.0,
                              errorBuilder: (context, error, stackTrace) =>
                                  _buildAvatarFallback(item.name),
                            )
                          : _buildAvatarFallback(item.name),
                    ),
                  ),
                ),

                // Top-right unread segment count badge (e.g. '1', '2')
                if (item.unreadCount != null && item.unreadCount! > 0)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 16.0,
                      height: 16.0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 4.0,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          item.unreadCount.toString(),
                          style: const TextStyle(
                            color: Color(0xFF1C1410),
                            fontSize: 10.0,
                            fontWeight: FontWeight.w700,
                            height: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6.0),
            Text(
              item.name,
              style: AppTypography.caption.copyWith(
                fontSize: 11.0,
                fontWeight: FontWeight.w500,
                color: isViewed
                    ? const Color(0xFFAB9E94)
                    : const Color(0xFFD9CECA),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarFallback(String name) {
    final initials = name.isNotEmpty ? name[0].toUpperCase() : '?';
    return Container(
      color: AppColors.surfaceContainerHigh,
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
