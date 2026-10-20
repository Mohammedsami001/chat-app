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
/// - Reactive theming using AppThemeColors
class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  CallFilter _selectedFilter = CallFilter.all;
  late List<CallRecord> _calls;

  @override
  void initState() {
    super.initState();
    _calls = List.from(CallSampleData.calls);
  }

  void _onFilterSelected(CallFilter filter) {
    if (_selectedFilter != filter) {
      setState(() {
        _selectedFilter = filter;
      });
    }
  }

  /// Triggers a simulated voice or video call interaction.
  void _startCallSimulation({required String mode, required String recipient}) {
    final themeColors = AppThemeColors.of(context);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: themeColors.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: BorderSide(color: themeColors.borderWarm),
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
              decoration: BoxDecoration(
                color: themeColors.statusOnline,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: Text(
                '$mode simulation: Calling $recipient...',
                style: AppTypography.caption.copyWith(
                  color: themeColors.textPrimary,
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
    final themeColors = AppThemeColors.of(context);
    final modeLabel = type == CallType.voice ? 'Voice Call' : 'Video Call';
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: themeColors.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: BorderSide(color: themeColors.borderWarm),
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
          textColor: themeColors.primary,
          onPressed: () => context.pushNamed(AppRouteNames.newChat),
        ),
        content: Row(
          children: [
            Icon(
              type == CallType.voice
                  ? Icons.phone_rounded
                  : Icons.videocam_rounded,
              size: 16.0,
              color: themeColors.primary,
            ),
            const SizedBox(width: AppDimensions.spaceSm),
            Expanded(
              child: Text(
                '$modeLabel simulation: Select a contact from history or New Chat.',
                style: AppTypography.caption.copyWith(
                  color: themeColors.textPrimary,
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
    final themeColors = AppThemeColors.of(context);
    final filteredCalls = _calls
        .where((call) => call.matchesFilter(_selectedFilter))
        .toList();

    return Scaffold(
      backgroundColor: themeColors.background,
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
                    Text(
                      'Calls',
                      style: AppTypography.headerLarge.copyWith(
                        color: themeColors.textPrimary,
                      ),
                    ),
                    Row(
                      children: [
                        AppIconButton(
                          icon: const Icon(Icons.search_rounded),
                          tooltip: 'Search calls',
                          size: 40.0,
                          iconSize: 19.0,
                          backgroundColor: themeColors.surfaceButton,
                          borderColor: themeColors.borderSubtle,
                          iconColor: themeColors.textSand,
                          onPressed: () =>
                              context.pushNamed(AppRouteNames.search),
                        ),
                        const SizedBox(width: AppDimensions.spaceSm),
                        AppIconButton(
                          icon: const Icon(Icons.more_vert_rounded),
                          tooltip: 'More options',
                          size: 40.0,
                          iconSize: 19.0,
                          backgroundColor: themeColors.surfaceButton,
                          borderColor: themeColors.borderSubtle,
                          iconColor: themeColors.textSand,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text('More options menu'),
                                backgroundColor:
                                    themeColors.surfaceContainerHigh,
                                duration: const Duration(milliseconds: 1200),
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
                        color: themeColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      'Reach your people anytime.',
                      style: AppTypography.bodySmall.copyWith(
                        fontSize: 11.0,
                        color: themeColors.textTertiary,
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

            // Category Filter Chips
            SliverToBoxAdapter(
              child: SizedBox(
                height: 38.0,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  children: [
                    AppFilterChip(
                      label: 'All',
                      isSelected: _selectedFilter == CallFilter.all,
                      onTap: () => _onFilterSelected(CallFilter.all),
                    ),
                    const SizedBox(width: AppDimensions.spaceSm),
                    AppFilterChip(
                      label: 'Missed',
                      isSelected: _selectedFilter == CallFilter.missed,
                      onTap: () => _onFilterSelected(CallFilter.missed),
                    ),
                    const SizedBox(width: AppDimensions.spaceSm),
                    AppFilterChip(
                      label: 'Incoming',
                      isSelected: _selectedFilter == CallFilter.incoming,
                      onTap: () => _onFilterSelected(CallFilter.incoming),
                    ),
                    const SizedBox(width: AppDimensions.spaceSm),
                    AppFilterChip(
                      label: 'Outgoing',
                      isSelected: _selectedFilter == CallFilter.outgoing,
                      onTap: () => _onFilterSelected(CallFilter.outgoing),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12.0)),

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
                        color: themeColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Call history list or Empty state
            if (filteredCalls.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _buildEmptyState(),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    _buildGroupedCallList(filteredCalls),
                  ),
                ),
              ),

            // Bottom padding for persistent bottom navigation dock
            const SliverToBoxAdapter(
              child: SizedBox(height: AppDimensions.navBarHeight + 32.0),
            ),
          ],
        ),
      ),
    );
  }

  /// Groups calls by date group (e.g. 'Today', 'Yesterday') and renders
  /// section headers and rows matching Stitch design.
  List<Widget> _buildGroupedCallList(List<CallRecord> calls) {
    final themeColors = AppThemeColors.of(context);
    final widgets = <Widget>[];
    String? currentGroup;

    for (int i = 0; i < calls.length; i++) {
      final record = calls[i];
      if (record.dateGroup != currentGroup) {
        currentGroup = record.dateGroup;
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 10.0, bottom: 6.0),
            child: Text(
              currentGroup.toUpperCase(),
              style: AppTypography.caption.copyWith(
                fontSize: 11.0,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8,
                color: themeColors.textSecondary,
              ),
            ),
          ),
        );
      }

      widgets.add(
        CallHistoryTile(
          record: record,
          onTap: () {
            context.pushNamed(AppRouteNames.callDetails, extra: record);
          },
          onAvatarTap: () {
            context.pushNamed(AppRouteNames.callDetails, extra: record);
          },
          onCallAction: () {
            _startCallSimulation(
              mode: record.type == CallType.voice ? 'Voice call' : 'Video call',
              recipient: record.name,
            );
          },
        ),
      );

      // Subtle divider between calls in the same group
      final isLastInGroup =
          i == calls.length - 1 || calls[i + 1].dateGroup != currentGroup;
      if (!isLastInGroup) {
        widgets.add(
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: themeColors.divider,
            indent: AppDimensions.avatarMd + AppDimensions.spaceMd,
          ),
        );
      }
    }

    return widgets;
  }

  /// Builds the empty state container matching Stitch design.
  Widget _buildEmptyState() {
    final themeColors = AppThemeColors.of(context);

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
                color: themeColors.surfaceContainer,
                shape: BoxShape.circle,
                border: Border.all(color: themeColors.border),
              ),
              child: Icon(
                Icons.phone_missed_rounded,
                size: 22.0,
                color: themeColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            Text(
              'No calls found',
              style: AppTypography.titleMedium.copyWith(
                color: themeColors.textSand,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4.0),
            Text(
              'There are no calls in this filter category.',
              style: AppTypography.bodySmall.copyWith(
                color: themeColors.textTertiary,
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
    final themeColors = AppThemeColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.0),
        hoverColor: themeColors.surfaceContainerHigh.withValues(alpha: 0.5),
        splashColor: themeColors.primary.withValues(alpha: 0.1),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 9.0),
          decoration: BoxDecoration(
            color: themeColors.surfaceContainer.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(color: themeColors.borderWarm),
          ),
          child: Row(
            children: [
              Container(
                width: 32.0,
                height: 32.0,
                decoration: BoxDecoration(
                  color: themeColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: themeColors.borderSubtle),
                ),
                child: Icon(icon, size: 16.0, color: themeColors.textSand),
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
                        color: themeColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1.0),
                    Text(
                      subtitle,
                      style: AppTypography.caption.copyWith(
                        fontSize: 10.0,
                        color: themeColors.textSecondary,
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
