import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../navigation/app_routes.dart';
import '../models/status_update.dart';
import '../models/updates_sample_data.dart';
import '../widgets/discover_channel_card.dart';
import '../widgets/status_tile.dart';

/// Main Updates destination screen matching Google Stitch design export.
///
/// Features:
/// - Screen header with Camera and Text status compose actions
/// - "My status" with user avatar and '+' add badge
/// - "Recent updates" list with warm active story rings and unviewed counter
/// - "Viewed updates" list with subdued story rings and muted typography
/// - "Discover updates" section featuring channel discovery with interactive follow toggle
class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key});

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  late StatusUpdate _myStatus;
  late List<StatusUpdate> _recentUpdates;
  late List<StatusUpdate> _viewedUpdates;
  late UpdateChannel _channel;

  @override
  void initState() {
    super.initState();
    _myStatus = UpdatesSampleData.myStatus;
    _recentUpdates = List.of(UpdatesSampleData.recentUpdates);
    _viewedUpdates = List.of(UpdatesSampleData.viewedUpdates);
    _channel = UpdatesSampleData.defaultChannel;
  }

  void _openStatusViewer(StatusUpdate status) {
    context.pushNamed(AppRouteNames.statusViewer, extra: status);

    // If tapping an unviewed status, mark it as viewed locally
    if (!status.isViewed && _recentUpdates.contains(status)) {
      setState(() {
        _recentUpdates.remove(status);
        _viewedUpdates.insert(0, status.copyWith(isViewed: true));
      });
    }
  }

  void _openStatusSettings() {
    final themeColors = AppThemeColors.of(context);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: themeColors.surfaceDialog,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: BorderSide(color: themeColors.borderSubtle),
        ),
        margin: const EdgeInsets.fromLTRB(
          16.0,
          0.0,
          16.0,
          AppDimensions.navBarHeight + 24.0,
        ),
        duration: const Duration(seconds: 2),
        content: Text(
          'Status privacy: My contacts',
          style: AppTypography.caption.copyWith(
            color: themeColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  void _toggleChannelFollow() {
    final themeColors = AppThemeColors.of(context);
    final nextState = !_channel.isFollowing;
    setState(() {
      _channel = _channel.copyWith(isFollowing: nextState);
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: themeColors.surfaceDialog,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          side: BorderSide(color: themeColors.borderSubtle),
        ),
        margin: const EdgeInsets.fromLTRB(
          16.0,
          0.0,
          16.0,
          AppDimensions.navBarHeight + 24.0,
        ),
        duration: const Duration(seconds: 2),
        content: Text(
          nextState
              ? 'Following ${_channel.name}'
              : 'Unfollowed ${_channel.name}',
          style: AppTypography.caption.copyWith(
            color: themeColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: themeColors.background,
          gradient: RadialGradient(
            center: const Alignment(0.0, -0.64),
            radius: 0.85,
            colors: themeColors.ambientGlowGradient,
            stops: const [0.0, 0.45, 0.85],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              20.0,
              16.0,
              20.0,
              AppDimensions.navBarHeight + 40.0,
            ),
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Updates',
                    style: AppTypography.headerLarge.copyWith(
                      color: themeColors.textPrimary,
                    ),
                  ),
                  Row(
                    children: [
                      AppIconButton(
                        icon: const Icon(Icons.camera_alt_outlined),
                        tooltip: 'Camera',
                        size: 40.0,
                        iconSize: 20.0,
                        backgroundColor: themeColors.surfaceGlassDock,
                        borderColor: themeColors.borderSubtle,
                        iconColor: themeColors.textPrimary,
                        onPressed: () =>
                            context.pushNamed(AppRouteNames.createStatus),
                      ),
                      const SizedBox(width: AppDimensions.spaceSm),
                      AppIconButton(
                        icon: const Icon(Icons.edit_outlined),
                        tooltip: 'Text status',
                        size: 40.0,
                        iconSize: 20.0,
                        backgroundColor: themeColors.surfaceGlassDock,
                        borderColor: themeColors.borderSubtle,
                        iconColor: themeColors.textPrimary,
                        onPressed: () =>
                            context.pushNamed(AppRouteNames.createStatus),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20.0),

              // Section 1: My Status
              Text(
                'STATUS',
                style: AppTypography.caption.copyWith(
                  fontSize: 11.0,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: themeColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6.0),
              StatusTile(
                status: _myStatus,
                isUser: true,
                onTap: () => context.pushNamed(AppRouteNames.createStatus),
                onOptionsTap: _openStatusSettings,
              ),
              const SizedBox(height: 12.0),

              // Subtle separator
              Divider(
                height: 1.0,
                thickness: 1.0,
                color: themeColors.borderSubtle,
              ),
              const SizedBox(height: 16.0),

              // Section 2: Recent Updates
              if (_recentUpdates.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'RECENT UPDATES',
                      style: AppTypography.caption.copyWith(
                        fontSize: 11.0,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: themeColors.textSecondary,
                      ),
                    ),
                    Text(
                      '${_recentUpdates.length} new',
                      style: AppTypography.caption.copyWith(
                        fontSize: 11.0,
                        fontWeight: FontWeight.w500,
                        color: themeColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6.0),
                for (final update in _recentUpdates)
                  StatusTile(
                    key: ValueKey(update.id),
                    status: update,
                    onTap: () => _openStatusViewer(update),
                  ),
                const SizedBox(height: 16.0),
              ],

              // Section 3: Viewed Updates
              if (_viewedUpdates.isNotEmpty) ...[
                Text(
                  'VIEWED UPDATES',
                  style: AppTypography.caption.copyWith(
                    fontSize: 11.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: themeColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6.0),
                for (final update in _viewedUpdates)
                  StatusTile(
                    key: ValueKey(update.id),
                    status: update,
                    onTap: () => _openStatusViewer(update),
                  ),
                const SizedBox(height: 20.0),
              ],

              // Section 4: Channel Discovery
              Divider(
                height: 1.0,
                thickness: 1.0,
                color: themeColors.borderSubtle,
              ),
              const SizedBox(height: 16.0),
              Text(
                'DISCOVER UPDATES',
                style: AppTypography.caption.copyWith(
                  fontSize: 11.0,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: themeColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                'Find updates from channels and creators you follow.',
                style: AppTypography.bodySmall.copyWith(
                  fontSize: 13.0,
                  color: themeColors.textTertiary,
                ),
              ),
              const SizedBox(height: 12.0),
              DiscoverChannelCard(
                channel: _channel,
                onFollowToggle: _toggleChannelFollow,
                onTap: _toggleChannelFollow,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
