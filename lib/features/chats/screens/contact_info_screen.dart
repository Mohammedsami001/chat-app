import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_icon_button.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_conversation.dart';
import '../models/chat_sample_data.dart';
import '../widgets/contact_settings_tile.dart';

/// Complete Contact Information screen matching the Google Stitch design.
///
/// Features:
/// - Custom ambient glow espresso background (`.ambient-glow`).
/// - Top navigation bar with circular Back and More Options buttons.
/// - Profile header with 96px circular avatar, contact/group name, and phone/status.
/// - 3-card overview statistics row (Messages, Groups/Members, Spaces/Media).
/// - 4-thumbnail Media & photos preview with `+42` counter overlay and viewer navigation.
/// - Primary settings group: Notification, Media visibility, Bookmarked, Lock Chat (with switch).
/// - Secondary settings group: Encryption details and Disappearing messages (with duration toggle).
/// - Group members list (when conversation is a group).
/// - Danger zone action (Block contact or Exit group) with confirmation dialog.
class ContactInfoScreen extends StatefulWidget {
  const ContactInfoScreen({super.key, this.conversation, this.chatId});

  /// The active conversation being inspected, if passed directly.
  final ChatConversation? conversation;

  /// The conversation ID, if passed via route parameter or query string.
  final String? chatId;

  @override
  State<ContactInfoScreen> createState() => _ContactInfoScreenState();
}

class _ContactInfoScreenState extends State<ContactInfoScreen> {
  late ChatConversation _conversation;

  // Local interactive settings state
  bool _notificationsEnabled = true;
  String _mediaVisibility = 'Default (Yes)';
  bool _isChatLocked = false;
  String _disappearingMessages = 'Off';
  bool _isBlocked = false;

  // Stitch exported media thumbnail image URLs
  static const List<String> _mediaThumbnails = [
    'https://lh3.googleusercontent.com/aida-public/AB6AXuAo89N-4C_PyFkzq1B6UoaUhT8gysLuFPI0lwH9cyPj-XF324UbIPI-FBGGE_xmN2ge_unIe87VoZc6WEs-HqzTKImt8dVqcnBY9KcM24jbsn2ZJABpTrcmcEwF9jSPBA83MuchL6NtuW11WWeGSDz9Torw0DmREeaBV39mI08qy9EMbQYUt4xQlNOlq3FKciQNsVusuIMWBFSfC_qAzRrDiVZC1t7RhjQOvu9u8GN5QNoY353tOAck',
    'https://lh3.googleusercontent.com/aida-public/AB6AXuBHosidCDHJ5ii3QSOG67g_0O_NoJS_p6nXjq2ED_cExpAn0lxMyTlkrcxXq-1FzSpfYoOS6L3YzPKQRUvSPL-Ko4EK0vY_yuc1mr4OG8TLfe_h3qL4mP4B9mf-JRW9MvNQLDqGNwPUHT6JTqTZzPMGbhytHbrZEIX5s1g3Q1iy_a1HPy_d7TJUlH5iEzqXQGuROqCfTCEpr_pYa20SMY4kFcfgd1fa41MO1ErWY7ywwONwM-KZWjB5',
    'https://lh3.googleusercontent.com/aida-public/AB6AXuDSAVijLH9pjVWOoOgBsP9w4SPo--hwmkmOMrH_qhNl8citAQvh55qPh1pfJd52B-0tVQRXhF_EbMcbCQv7zavXYOQYU_QsFsnQ0WG7y7k_EEjEo9afyCWCSXEglpxSAJWSjAAsi90K2gfxhbdidoA7mABZ1y8AH-suC3QZj_wkjSa9X_g70kiTs1l0xTD3uoUhFIoumEA7sEWcAjdPtounwxuB0sXLsaTSCDVaVGKdOqVvvI4Ks6hF',
    'https://lh3.googleusercontent.com/aida-public/AB6AXuDzcDgCN3S5r3FS8wAojwy8cnsER6GUU3T9ZXfdcHxQRA9m9PmLjAr-X-Mw18AEPIeyP1UmPYH-ziJZeVOO0v5dPp_VG2x6n0CrWk_ibAulUlql98gw2k-6yj-aEB4_SfUvDQA47V6fzD3qADdB7kKMHU-jusG3g7swrph2I7l9vo8kRy2Xd5sWGgdb_YHLrC_ePME-QD6p4TvXQLLRkUBK9i6qXuTCfyaqd_2h-NQWC2de17oGlLyk',
  ];

  @override
  void initState() {
    super.initState();
    _resolveConversation();
  }

  void _resolveConversation() {
    if (widget.conversation != null) {
      _conversation = widget.conversation!;
    } else if (widget.chatId != null && widget.chatId!.isNotEmpty) {
      _conversation = ChatSampleData.getConversationById(widget.chatId!);
    } else {
      // Default to Stitch reference primary contact Khadija Dubois
      _conversation = ChatSampleData.getConversationById('khadija-dubois');
    }
  }

  void _openMediaViewer() {
    context.pushNamed(AppRouteNames.mediaViewer);
  }

  void _cycleDisappearingMessages() {
    const options = ['Off', '24 hours', '7 days', '90 days'];
    final currentIndex = options.indexOf(_disappearingMessages);
    final nextIndex = (currentIndex + 1) % options.length;
    setState(() {
      _disappearingMessages = options[nextIndex];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Disappearing messages set to $_disappearingMessages'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showMediaVisibilityDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C140F),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
            side: const BorderSide(color: Color(0x1AFFFFFF)),
          ),
          title: const Text(
            'Media visibility',
            style: TextStyle(color: Color(0xFFF6EFEB), fontSize: 17.0),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: ['Default (Yes)', 'Yes', 'No'].map((option) {
              final isSelected = _mediaVisibility == option;
              return InkWell(
                onTap: () {
                  setState(() => _mediaVisibility = option);
                  Navigator.of(ctx).pop();
                },
                borderRadius: BorderRadius.circular(8.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 12.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        option,
                        style: TextStyle(
                          color: isSelected
                              ? const Color(0xFFE07A3B)
                              : const Color(0xFFF6EFEB),
                          fontSize: 14.5,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_rounded,
                          color: Color(0xFFE07A3B),
                          size: 20.0,
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _showEncryptionInfoDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C140F),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
            side: const BorderSide(color: Color(0x1AFFFFFF)),
          ),
          title: Row(
            children: const [
              Icon(Icons.shield_outlined, color: Color(0xFFE07A3B), size: 24.0),
              SizedBox(width: 8.0),
              Text(
                'Encryption',
                style: TextStyle(color: Color(0xFFF6EFEB), fontSize: 17.0),
              ),
            ],
          ),
          content: const Text(
            'Messages and calls are end-to-end encrypted. No one outside of this chat, not even Stitch, can read or listen to them.',
            style: TextStyle(color: Color(0xFF9A8E85), fontSize: 13.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(
                'OK',
                style: TextStyle(color: Color(0xFFE07A3B)),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showBlockConfirmationDialog() {
    final actionName = _conversation.isGroup
        ? 'Exit ${_conversation.name}'
        : 'Block ${_conversation.name}';
    final message = _conversation.isGroup
        ? 'Are you sure you want to exit ${_conversation.name}?'
        : 'Blocked contacts will no longer be able to call you or send you messages.';

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C140F),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
            side: const BorderSide(color: Color(0x1AFFFFFF)),
          ),
          title: Text(
            '$actionName?',
            style: const TextStyle(color: Color(0xFFF6EFEB), fontSize: 17.0),
          ),
          content: Text(
            message,
            style: const TextStyle(color: Color(0xFF9A8E85), fontSize: 13.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Color(0xFF9A8E85)),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() => _isBlocked = true);
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _conversation.isGroup
                          ? 'You exited ${_conversation.name}'
                          : '${_conversation.name} has been blocked',
                    ),
                    backgroundColor: const Color(0xFF221611),
                  ),
                );
              },
              child: Text(
                _conversation.isGroup ? 'Exit' : 'Block',
                style: const TextStyle(
                  color: Color(0xFFF87171),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B09), // brand.bg
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Stitch .ambient-glow radial gradient matching original design
        decoration: const BoxDecoration(
          color: Color(0xFF0F0B09),
          gradient: RadialGradient(
            center: Alignment(0.0, -0.64), // circle at 50% 18%
            radius: 0.85,
            colors: [
              Color(0x478A4F2C), // rgba(138, 79, 44, 0.28)
              Color(0x26372114), // rgba(55, 33, 20, 0.15)
              Color(0xFF0F0B09),
            ],
            stops: [0.0, 0.45, 0.85],
          ),
        ),
        child: SafeArea(
          bottom: true,
          child: Column(
            children: [
              // Top Navigation Bar
              _buildTopNavBar(),

              // Scrollable Content
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 32.0),
                  children: [
                    // Profile Header (Avatar, Name, Subtitle)
                    _buildProfileHeader(),

                    // Statistics Cards Row (Messages, Groups, Spaces)
                    _buildStatisticsRow(),

                    // Media and Photos Gallery Preview
                    _buildMediaGalleryPreview(),

                    // Primary Settings Group (Notification, Media visibility, Bookmarked, Lock Chat)
                    _buildPrimarySettingsGroup(),

                    // Secondary Settings Group (Encryption, Disappearing messages)
                    _buildSecondarySettingsGroup(),

                    // Group Members Section (if group conversation)
                    if (_conversation.isGroup) _buildGroupMembersSection(),

                    // Danger Zone / Destructive Action
                    _buildDangerZone(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Top Navigation Bar with Back button, centered screen title, and options button.
  Widget _buildTopNavBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Action Button
          AppIconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            tooltip: 'Back',
            size: 40.0,
            iconSize: 20.0,
            backgroundColor: const Color(0x12FFFFFF),
            borderColor: const Color(0x0FFFFFFF),
            iconColor: const Color(0xFFF6EFEB),
            onPressed: () => context.pop(),
          ),

          // Screen Title
          const Expanded(
            child: Text(
              'Contact Information',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
                color: Color(0xFFF6EFEB),
                letterSpacing: -0.2,
              ),
            ),
          ),

          // More Options Button
          AppIconButton(
            icon: const Icon(Icons.more_vert_rounded),
            tooltip: 'Options',
            size: 40.0,
            iconSize: 20.0,
            backgroundColor: const Color(0x12FFFFFF),
            borderColor: const Color(0x0FFFFFFF),
            iconColor: const Color(0xFFF6EFEB),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Contact options menu'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// Profile Header with avatar, subtle ring, name, and phone/status subtitle.
  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, left: 24.0, right: 24.0),
      child: Column(
        children: [
          // 96px Avatar with subtle gradient ring and shadow
          Container(
            width: 96.0,
            height: 96.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0x1AFFFFFF), width: 1.0),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x1AFFFFFF), Colors.transparent],
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black45,
                  blurRadius: 20.0,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            padding: const EdgeInsets.all(2.0),
            child: ClipOval(
              child: _conversation.avatarUrl != null
                  ? Image.network(
                      _conversation.avatarUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildAvatarFallback(),
                    )
                  : _buildAvatarFallback(),
            ),
          ),
          const SizedBox(height: 14.0),

          // Contact or Group Name
          Text(
            _conversation.name,
            style: const TextStyle(
              fontSize: 21.0,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
              color: Color(0xFFF6EFEB),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4.0),

          // Contact Phone Number or Group Status/Summary
          Text(
            _conversation.isGroup
                ? (_conversation.statusMessage ?? '6 members')
                : (_conversation.phoneNumber ?? '+12-6541-1234'),
            style: const TextStyle(
              fontSize: 13.0,
              fontWeight: FontWeight.normal,
              letterSpacing: 0.2,
              color: Color(0xFF9A8E85),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarFallback() {
    return Container(
      color: _conversation.groupEmblemColor ?? const Color(0xFF2E2018),
      child: Center(
        child: _conversation.isGroup
            ? Icon(
                _conversation.groupEmblemIcon ?? Icons.groups_rounded,
                size: 40.0,
                color: const Color(0xFFF6EFEB),
              )
            : Text(
                _conversation.name.isNotEmpty
                    ? _conversation.name[0].toUpperCase()
                    : '?',
                style: const TextStyle(
                  fontSize: 32.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFF6EFEB),
                ),
              ),
      ),
    );
  }

  /// 3-Card Statistics Row (Messages, Groups/Members, Spaces/Media).
  Widget _buildStatisticsRow() {
    final label2 = _conversation.isGroup ? 'Members' : 'Groups';
    final label3 = _conversation.isGroup ? 'Spaces' : 'Spaces';

    return Padding(
      padding: const EdgeInsets.only(top: 24.0, left: 16.0, right: 16.0),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              label: 'Messages',
              value: _conversation.messageCount,
            ),
          ),
          const SizedBox(width: 10.0),
          Expanded(
            child: _buildStatCard(
              label: label2,
              value: _conversation.groupCount,
            ),
          ),
          const SizedBox(width: 10.0),
          Expanded(
            child: _buildStatCard(
              label: label3,
              value: _conversation.spaceCount,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 14.0),
      decoration: BoxDecoration(
        color: const Color(0xB3201813), // brand.card 70% espresso-800
        border: Border.all(color: const Color(0x0FFFFFFF), width: 1.0),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.normal,
              color: Color(0xFF9A8E85),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6.0),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17.0,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.2,
              color: Color(0xFFF6EFEB),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  /// 4-Thumbnail Media & Photos Preview with +42 frosted badge and navigation hook.
  Widget _buildMediaGalleryPreview() {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, left: 16.0, right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    'Media and photos',
                    style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFF6EFEB),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Interactive Media Viewer Link
                InkWell(
                  onTap: _openMediaViewer,
                  borderRadius: BorderRadius.circular(8.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4.0,
                      vertical: 2.0,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'Open Media Viewer',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.normal,
                            color: Color(0xFF9A8E85),
                          ),
                        ),
                        SizedBox(width: 4.0),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 16.0,
                          color: Color(0xFF9A8E85),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12.0),

          // 4-Column Thumbnails
          Row(
            children: List.generate(4, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: index == 0 ? 0.0 : 4.0,
                    right: index == 3 ? 0.0 : 4.0,
                  ),
                  child: AspectRatio(
                    aspectRatio: 1.0,
                    child: InkWell(
                      onTap: _openMediaViewer,
                      borderRadius: BorderRadius.circular(12.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0x0FFFFFFF),
                              width: 1.0,
                            ),
                          ),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                _mediaThumbnails[index],
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      color: const Color(0xFF2A1C16),
                                      child: const Icon(
                                        Icons.image_outlined,
                                        size: 20.0,
                                        color: Color(0xFF9A8E85),
                                      ),
                                    ),
                              ),
                              // 4th thumbnail has frosted +42 overlay badge
                              if (index == 3)
                                Container(
                                  color: const Color(0x8C000000), // black 55%
                                  child: const Center(
                                    child: Text(
                                      '+42',
                                      style: TextStyle(
                                        fontSize: 15.0,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// Primary Settings Group (Notification, Media visibility, Bookmarked, Lock Chat).
  Widget _buildPrimarySettingsGroup() {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, left: 16.0, right: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xB3201813), // brand.card
          border: Border.all(color: const Color(0x0FFFFFFF), width: 1.0),
          borderRadius: BorderRadius.circular(16.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            // Setting 1: Notification
            ContactSettingsTile(
              icon: Icons.notifications_none_rounded,
              title: 'Notification',
              trailingText: _notificationsEnabled ? null : 'Muted',
              onTap: () {
                setState(() => _notificationsEnabled = !_notificationsEnabled);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _notificationsEnabled
                          ? 'Notifications unmuted'
                          : 'Notifications muted for this conversation',
                    ),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
            const Divider(
              height: 1.0,
              thickness: 1.0,
              color: Color(0x0AFFFFFF),
            ),

            // Setting 2: Media visibility
            ContactSettingsTile(
              icon: Icons.photo_outlined,
              title: 'Media visibility',
              trailingText: _mediaVisibility,
              onTap: _showMediaVisibilityDialog,
            ),
            const Divider(
              height: 1.0,
              thickness: 1.0,
              color: Color(0x0AFFFFFF),
            ),

            // Setting 3: Bookmarked
            ContactSettingsTile(
              icon: Icons.bookmark_outline_rounded,
              title: 'Bookmarked',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('No bookmarked messages yet'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
            const Divider(
              height: 1.0,
              thickness: 1.0,
              color: Color(0x0AFFFFFF),
            ),

            // Setting 4: Lock Chat with iOS style toggle switch
            ContactSettingsTile(
              icon: Icons.lock_outline_rounded,
              title: 'Lock Chat',
              showChevron: false,
              trailing: Switch.adaptive(
                value: _isChatLocked,
                activeThumbColor: const Color(0xFFE07A3B), // brand.accentAmber
                activeTrackColor: const Color(0x66E07A3B),
                inactiveTrackColor: const Color(0x4044403C),
                onChanged: (val) {
                  setState(() => _isChatLocked = val);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        val
                            ? 'Chat locked with device security'
                            : 'Chat unlocked',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              onTap: () {
                setState(() => _isChatLocked = !_isChatLocked);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Secondary Settings Group (Encryption, Disappearing messages).
  Widget _buildSecondarySettingsGroup() {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xB3201813),
          border: Border.all(color: const Color(0x0FFFFFFF), width: 1.0),
          borderRadius: BorderRadius.circular(16.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            // Setting: Encryption
            ContactSettingsTile(
              icon: Icons.shield_outlined,
              title: 'Encryption',
              subtitle: 'Messages are end-to-end encrypted',
              onTap: _showEncryptionInfoDialog,
            ),
            const Divider(
              height: 1.0,
              thickness: 1.0,
              color: Color(0x0AFFFFFF),
            ),

            // Setting: Disappearing messages
            ContactSettingsTile(
              icon: Icons.timer_outlined,
              title: 'Disappearing messages',
              trailingText: _disappearingMessages,
              onTap: _cycleDisappearingMessages,
            ),
          ],
        ),
      ),
    );
  }

  /// Group Members Card when conversation is a group.
  Widget _buildGroupMembersSection() {
    final members = _conversation.members.isNotEmpty
        ? _conversation.members
        : [
            'Khadija Dubois',
            'Akbar Lazuardi',
            'Kira Lindegaard',
            'Khai Azzahra',
          ];

    return Padding(
      padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xB3201813),
          border: Border.all(color: const Color(0x0FFFFFFF), width: 1.0),
          borderRadius: BorderRadius.circular(16.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Text(
                '${members.length} participants',
                style: const TextStyle(
                  fontSize: 13.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF9A8E85),
                ),
              ),
            ),
            const Divider(
              height: 1.0,
              thickness: 1.0,
              color: Color(0x0AFFFFFF),
            ),
            ...members.map((member) {
              final isAdmin = member == 'Khadija Dubois';
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 10.0,
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18.0,
                          backgroundColor: const Color(0xFF35231C),
                          child: Text(
                            member[0],
                            style: const TextStyle(
                              color: Color(0xFFF6EFEB),
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                member,
                                style: const TextStyle(
                                  color: Color(0xFFF6EFEB),
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              if (isAdmin)
                                const Text(
                                  'Group Admin',
                                  style: TextStyle(
                                    color: Color(0xFFE07A3B),
                                    fontSize: 11.5,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    height: 1.0,
                    thickness: 1.0,
                    color: Color(0x0AFFFFFF),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  /// Destructive action card (Block or Exit Group).
  Widget _buildDangerZone() {
    final actionLabel = _conversation.isGroup
        ? 'Exit ${_conversation.name}'
        : 'Block ${_conversation.name}';

    return Padding(
      padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xB3201813),
          border: Border.all(color: const Color(0x0FFFFFFF), width: 1.0),
          borderRadius: BorderRadius.circular(16.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: ContactSettingsTile(
          icon: Icons.block_rounded,
          title: _isBlocked ? 'Blocked' : actionLabel,
          isDestructive: true,
          showChevron: false,
          onTap: _showBlockConfirmationDialog,
        ),
      ),
    );
  }
}
