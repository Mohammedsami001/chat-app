import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../navigation/app_routes.dart';
import '../models/call_record.dart';
import '../models/call_sample_data.dart';
import '../widgets/call_history_tile.dart';

/// Main Calls screen matching the Google Stitch design export.
///
/// Features:
/// - Top header with large title, search button, and more options menu
/// - "Stay connected" quick-action section with voice and video tiles
/// - Category filter chips: All, Missed, Incoming, Outgoing
/// - Grouped call history list (Today, Yesterday) with contact avatars, direction,
///   timestamp, missed call highlights, and action buttons
/// - Responsive layout and empty state handling
class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  CallFilter _selectedFilter = CallFilter.all;

  /// Local list of call records.
  final List<CallRecord> _calls = List.of(CallSampleData.calls);

  /// Shows a simulated call action notification without claiming a real call took place.
  void _showSimulatedCallNotice({
    required String mode,
    required String recipient,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: const BorderSide(color: AppColors.borderWarm),
        ),
        margin: const EdgeInsets.fromLTRB(
          16.0,
          0.0,
          16.0,
          AppDimensions.navBarHeight + 24.0,
        ),
        duration: const Duration(seconds: 2),
        content: Row(
          children: [
            Container(
              width: 8.0,
              height: 8.0,
              decoration: const BoxDecoration(
                color: AppColors.statusOnline,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: Text(
                '$mode simulation: Calling $recipient...',
                style: AppTypography.caption.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Shows the quick action contact selection dialog for starting a voice or video call.
  void _showQuickActionSheet({required CallType type}) {
    final modeLabel = type == CallType.voice ? 'Voice Call' : 'Video Call';
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: const BorderSide(color: AppColors.borderWarm),
        ),
        margin: const EdgeInsets.fromLTRB(
          16.0,
          0.0,
          16.0,
          AppDimensions.navBarHeight + 24.0,
        ),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'New Chat',
          textColor: AppColors.primary,
          onPressed: () => context.pushNamed(AppRouteNames.newChat),
        ),
        content: Row(
          children: [
            Icon(
              type == CallType.voice
                  ? Icons.phone_rounded
                  : Icons.videocam_rounded,
              size: 16.0,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: Text(
                '$modeLabel simulation: Select a contact from history or New Chat.',
                style: AppTypography.caption.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredCalls = _calls
        .where((call) => call.matchesFilter(_selectedFilter))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // Top App Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Calls', style: AppTypography.headerLarge),
                    Row(
                      children: [
                        AppIconButton(
                          icon: const Icon(Icons.search_rounded),
                          tooltip: 'Search calls',
                          size: 40.0,
                          iconSize: 19.0,
                          backgroundColor: Colors.white.withValues(alpha: 0.05),
                          borderColor: Colors.white.withValues(alpha: 0.04),
                          iconColor: AppColors.textSand,
                          onPressed: () =>
                              context.pushNamed(AppRouteNames.search),
                        ),
                        const SizedBox(width: AppDimensions.spaceSm),
                        AppIconButton(
                          icon: const Icon(Icons.more_vert_rounded),
                          tooltip: 'More options',
                          size: 40.0,
                          iconSize: 19.0,
                          backgroundColor: Colors.white.withValues(alpha: 0.05),
                          borderColor: Colors.white.withValues(alpha: 0.04),
                          iconColor: AppColors.textSand,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('More options menu'),
                                duration: Duration(milliseconds: 1200),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Stay connected quick initiation tiles
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 6.0, 20.0, 14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'STAY CONNECTED',
                      style: AppTypography.caption.copyWith(
                        fontSize: 11.0,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.8,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      'Reach your people anytime.',
                      style: AppTypography.bodySmall.copyWith(
                        fontSize: 11.0,
                        color: AppColors.textTertiary,
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    Row(
                      children: [
                        // Start Voice Tile
                        Expanded(
                          child: _QuickCallActionCard(
                            title: 'Start voice',
                            subtitle: 'Audio call',
                            icon: Icons.phone_rounded,
                            onTap: () =>
                                _showQuickActionSheet(type: CallType.voice),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        // Start Video Tile
                        Expanded(
                          child: _QuickCallActionCard(
                            title: 'Start video',
                            subtitle: 'Face to face',
                            icon: Icons.videocam_rounded,
                            onTap: () =>
                                _showQuickActionSheet(type: CallType.video),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Filter Chips Bar (All, Missed, Incoming, Outgoing)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        AppFilterChip(
                          label: 'All',
                          isSelected: _selectedFilter == CallFilter.all,
                          onTap: () {
                            setState(() => _selectedFilter = CallFilter.all);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        AppFilterChip(
                          label: 'Missed',
                          isSelected: _selectedFilter == CallFilter.missed,
                          onTap: () {
                            setState(() => _selectedFilter = CallFilter.missed);
                          },
                        ),
                        const SizedBox(width: 8.0),
                        AppFilterChip(
                          label: 'Incoming',
                          isSelected: _selectedFilter == CallFilter.incoming,
                          onTap: () {
                            setState(
                              () => _selectedFilter = CallFilter.incoming,
                            );
                          },
                        ),
                        const SizedBox(width: 8.0),
                        AppFilterChip(
                          label: 'Outgoing',
                          isSelected: _selectedFilter == CallFilter.outgoing,
                          onTap: () {
                            setState(
                              () => _selectedFilter = CallFilter.outgoing,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Call History Section Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 6.0),
                child: Row(
                  children: [
                    Text(
                      'RECENT',
                      style: AppTypography.caption.copyWith(
                        fontSize: 11.0,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.8,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Call History List or Empty State
            if (filteredCalls.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _buildEmptyState(),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  16.0,
                  0.0,
                  16.0,
                  AppDimensions.navBarHeight + 40.0,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    _buildGroupedCallList(filteredCalls),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Builds grouped call history items separated by date headers (Today, Yesterday).
  List<Widget> _buildGroupedCallList(List<CallRecord> calls) {
    final widgets = <Widget>[];

    // Extract unique groups preserving order
    final groups = <String>[];
    for (final call in calls) {
      if (!groups.contains(call.dateGroup)) {
        groups.add(call.dateGroup);
      }
    }

    for (var g = 0; g < groups.length; g++) {
      final groupName = groups[g];
      final groupCalls = calls
          .where((call) => call.dateGroup == groupName)
          .toList();

      // Date group label
      widgets.add(
        Padding(
          padding: EdgeInsets.fromLTRB(4.0, g == 0 ? 4.0 : 16.0, 4.0, 6.0),
          child: Text(
            groupName.toUpperCase(),
            style: AppTypography.caption.copyWith(
              fontSize: 11.0,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      );

      // List of call items in this group
      for (var i = 0; i < groupCalls.length; i++) {
        final record = groupCalls[i];
        widgets.add(
          CallHistoryTile(
            record: record,
            onTap: () {
              // Open Call Details screen with the selected record
              context.pushNamed(AppRouteNames.callDetails, extra: record);
            },
            onAvatarTap: () {
              // Open Contact Info screen for this contact
              context.pushNamed(
                AppRouteNames.contactInfo,
                queryParameters: {'id': record.contactId},
              );
            },
            onCallAction: () {
              _showSimulatedCallNotice(
                mode: record.type == CallType.voice
                    ? 'Voice call'
                    : 'Video call',
                recipient: record.name,
              );
            },
          ),
        );

        // Divider between rows in the same group
        if (i < groupCalls.length - 1) {
          widgets.add(
            const Divider(
              height: 1.0,
              thickness: 1.0,
              color: AppColors.divider,
              indent: AppDimensions.avatarMd + AppDimensions.spaceMd,
            ),
          );
        }
      }
    }

    return widgets;
  }

  /// Builds the empty state container matching Stitch design.
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 48.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52.0,
              height: 52.0,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.phone_missed_rounded,
                size: 22.0,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            Text(
              'No calls found',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textSand,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4.0),
            Text(
              'There are no calls in this filter category.',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// A quick action initiation card for "Start voice" or "Start video"
/// matching the exact styling in Stitch Screen 06.
class _QuickCallActionCard extends StatelessWidget {
  const _QuickCallActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.0),
        hoverColor: AppColors.surfaceContainerHigh.withValues(alpha: 0.5),
        splashColor: AppColors.primary.withValues(alpha: 0.1),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 9.0),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: AppColors.borderWarm),
          ),
          child: Row(
            children: [
              Container(
                width: 32.0,
                height: 32.0,
                decoration: BoxDecoration(
                  color: const Color(0xFF2F1E16),
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: const Color(0xFF442C20)),
                ),
                child: Icon(icon, size: 16.0, color: AppColors.textSand),
              ),
              const SizedBox(width: 10.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppTypography.caption.copyWith(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1.0),
                    Text(
                      subtitle,
                      style: AppTypography.caption.copyWith(
                        fontSize: 10.0,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
