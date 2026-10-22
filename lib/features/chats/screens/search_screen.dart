import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_contact.dart';
import '../models/chat_conversation.dart';
import '../models/chat_media_item.dart';
import '../models/chat_sample_data.dart';

/// Complete Search screen matching the Google Stitch design reference.
///
/// Features:
/// - Atmospheric espresso radial glow background.
/// - Top header with Back button, screen title, and Filter Options button.
/// - Search input bar with live keystroke updates and clear action.
/// - Category filter chips: All, Messages, People, Groups, Media.
/// - Initial/Empty state: Recent searches (with individual remove and Clear all)
///   and Recent conversations.
/// - Results state:
///   - Results counter header with query label.
///   - Messages results with highlighted query terms and conversation source.
///   - Media results with 3-column photo grid and reaction/time overlays.
///   - People results with contact avatar, subtitle, and Message button.
///   - Groups results with group emblem, member previews, and last message.
///   - Clean empty state when no results match the active query/filter.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedFilterIndex = 0;
  String _searchQuery = '';

  static const List<String> _filters = [
    'All',
    'Messages',
    'People',
    'Groups',
    'Media',
  ];

  /// In-memory recent searches list initialized from the Stitch export.
  final List<String> _recentSearches = [
    'Kira Lindegaard',
    'van',
    'Khadija Dubois',
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchInputChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchInputChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchInputChanged() {
    final query = _searchController.text.trim();
    if (query != _searchQuery) {
      setState(() {
        _searchQuery = query;
      });
    }
  }

  void _handleClearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
    });
  }

  void _handleRecentSearchSelected(String query) {
    _searchController.text = query;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: query.length),
    );
    setState(() {
      _searchQuery = query;
    });
  }

  void _handleRemoveRecent(int index) {
    setState(() {
      _recentSearches.removeAt(index);
    });
  }

  void _handleClearAllRecents() {
    setState(() {
      _recentSearches.clear();
    });
  }

  void _openConversation(String conversationId) {
    context.pushNamed(
      AppRouteNames.individualChat,
      pathParameters: {'id': conversationId},
    );
  }

  void _openMediaViewer() {
    context.pushNamed(AppRouteNames.mediaViewer);
  }

  void _showFilterOptionsSheet() {
    final themeColors = AppThemeColors.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: themeColors.surfaceDialog,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20.0)),
        side: BorderSide(color: themeColors.borderSubtle),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 16.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36.0,
                    height: 4.0,
                    decoration: BoxDecoration(
                      color: themeColors.border,
                      borderRadius: BorderRadius.circular(2.0),
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Search Options',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                    color: themeColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12.0),
                Text(
                  'Filter by category, date range, and sort preference.',
                  style: TextStyle(
                    fontSize: 13.0,
                    color: themeColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20.0),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.sort_rounded,
                    color: themeColors.primaryAccent,
                  ),
                  title: Text(
                    'Sorted by relevance',
                    style: TextStyle(
                      color: themeColors.textPrimary,
                      fontSize: 14.5,
                    ),
                  ),
                  trailing: Icon(
                    Icons.check_rounded,
                    color: themeColors.primaryAccent,
                  ),
                ),
                const SizedBox(height: 12.0),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: themeColors.primaryAccent,
                      foregroundColor: themeColors.inverseText,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Data Filtering Methods
  // ---------------------------------------------------------------------------

  List<SearchMessageResult> _getMatchingMessages() {
    if (_searchQuery.isEmpty) return const [];
    final lower = _searchQuery.toLowerCase();
    return ChatSampleData.getAllSearchableMessages()
        .where((m) => m.messageText.toLowerCase().contains(lower))
        .toList();
  }

  List<ChatMediaItem> _getMatchingMedia() {
    if (_searchQuery.isEmpty) return const [];
    final lower = _searchQuery.toLowerCase();
    return ChatSampleData.sampleMedia
        .where(
          (item) =>
              item.title.toLowerCase().contains(lower) ||
              item.conversationName.toLowerCase().contains(lower),
        )
        .toList();
  }

  List<ChatContact> _getMatchingPeople() {
    if (_searchQuery.isEmpty) return const [];
    final lower = _searchQuery.toLowerCase();
    final digits = _searchQuery.replaceAll(RegExp(r'[^0-9]'), '');

    return ChatSampleData.sampleContacts.where((contact) {
      final nameMatch = contact.name.toLowerCase().contains(lower);
      final statusMatch = contact.status.toLowerCase().contains(lower);
      final phoneDigits =
          contact.phoneNumber?.replaceAll(RegExp(r'[^0-9]'), '') ?? '';
      final phoneMatch = digits.isNotEmpty && phoneDigits.contains(digits);
      // Also match specific context like "van" offering
      final contextMatch = lower == 'van' && contact.id == 'akbar-lazwardi';

      return nameMatch || statusMatch || phoneMatch || contextMatch;
    }).toList();
  }

  List<ChatConversation> _getMatchingGroups() {
    if (_searchQuery.isEmpty) return const [];
    final lower = _searchQuery.toLowerCase();

    return ChatSampleData.conversations.where((conv) {
      if (!conv.isGroup) return false;
      final nameMatch = conv.name.toLowerCase().contains(lower);
      final memberMatch = conv.members.any(
        (m) => m.toLowerCase().contains(lower),
      );
      final lastMsgMatch = conv.lastMessage.toLowerCase().contains(lower);
      final messagesInGroup = ChatSampleData.getMessagesForChat(conv.id);
      final messageMatch = messagesInGroup.any(
        (m) => m.text.toLowerCase().contains(lower),
      );
      return nameMatch || memberMatch || lastMsgMatch || messageMatch;
    }).toList();
  }

  int _calculateTotalResults(
    List<SearchMessageResult> messages,
    List<ChatMediaItem> media,
    List<ChatContact> people,
    List<ChatConversation> groups,
  ) {
    switch (_selectedFilterIndex) {
      case 1: // Messages
        return messages.length;
      case 2: // People
        return people.length;
      case 3: // Groups
        return groups.length;
      case 4: // Media
        return media.length;
      case 0: // All
      default:
        return messages.length + media.length + people.length + groups.length;
    }
  }

  // ---------------------------------------------------------------------------
  // Build Methods
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final matchingMessages = _getMatchingMessages();
    final matchingMedia = _getMatchingMedia();
    final matchingPeople = _getMatchingPeople();
    final matchingGroups = _getMatchingGroups();
    final totalResults = _calculateTotalResults(
      matchingMessages,
      matchingMedia,
      matchingPeople,
      matchingGroups,
    );
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Ambient glow matching active theme
        decoration: BoxDecoration(
          color: themeColors.background,
          gradient: RadialGradient(
            center: const Alignment(0.0, -0.8),
            radius: 0.9,
            colors: themeColors.ambientGlowGradient,
            stops: const [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Header
              _buildTopHeader(),

              // 2. Search Input Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4.0,
                ),
                child: AppSearchField(
                  controller: _searchController,
                  hintText: 'Search messages or people',
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val.trim();
                    });
                  },
                  onClear: _handleClearSearch,
                  autofocus: false,
                ),
              ),
              const SizedBox(height: 10.0),

              // 3. Category Filter Chips
              _buildCategoryChips(),
              const SizedBox(height: 8.0),

              // 4. Main Scrollable Content
              Expanded(
                child: _searchQuery.isEmpty
                    ? _buildEmptyStateInitialView()
                    : _buildSearchResultsView(
                        totalResults: totalResults,
                        messages: matchingMessages,
                        media: matchingMedia,
                        people: matchingPeople,
                        groups: matchingGroups,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Top header with Back button, screen title, and Filter Options button.
  Widget _buildTopHeader() {
    final themeColors = AppThemeColors.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          AppIconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            tooltip: 'Back',
            size: 40.0,
            iconSize: 20.0,
            backgroundColor: themeColors.surfaceButton,
            borderColor: themeColors.borderSubtle,
            iconColor: themeColors.textPrimary,
            onPressed: () => context.pop(),
          ),

          // Screen Title
          Expanded(
            child: Text(
              'Search',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
                color: themeColors.textPrimary,
              ),
            ),
          ),

          // Filter Options Button
          AppIconButton(
            icon: const Icon(Icons.tune_rounded),
            tooltip: 'Filter options',
            size: 40.0,
            iconSize: 20.0,
            backgroundColor: themeColors.surfaceButton,
            borderColor: themeColors.borderSubtle,
            iconColor: themeColors.textSand,
            onPressed: _showFilterOptionsSheet,
          ),
        ],
      ),
    );
  }

  /// Horizontal category filter chips row.
  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: List.generate(_filters.length, (index) {
          final isSelected = _selectedFilterIndex == index;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: AppFilterChip(
              label: _filters[index],
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  _selectedFilterIndex = index;
                });
              },
            ),
          );
        }),
      ),
    );
  }

  // ===========================================================================
  // STATE A: Initial / Empty Query View (Recent Searches + Conversations)
  // ===========================================================================

  Widget _buildEmptyStateInitialView() {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      children: [
        // Recent Searches Section
        _buildRecentSearchesSection(),
        const SizedBox(height: 24.0),

        // Recent Conversations Section
        _buildRecentConversationsSection(),
        const SizedBox(height: 24.0),
      ],
    );
  }

  Widget _buildRecentSearchesSection() {
    final themeColors = AppThemeColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'RECENT SEARCHES',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.1,
                color: themeColors.textSecondary,
              ),
            ),
            if (_recentSearches.isNotEmpty)
              GestureDetector(
                onTap: _handleClearAllRecents,
                child: Text(
                  'Clear all',
                  style: TextStyle(
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                    color: themeColors.primaryAccent,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10.0),

        if (_recentSearches.isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            alignment: Alignment.center,
            child: Text(
              'No recent searches',
              style: TextStyle(
                fontSize: 12.5,
                color: themeColors.textSecondary,
              ),
            ),
          )
        else
          ...List.generate(_recentSearches.length, (index) {
            final query = _recentSearches[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: InkWell(
                onTap: () => _handleRecentSearchSelected(query),
                borderRadius: BorderRadius.circular(10.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4.0,
                    vertical: 6.0,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32.0,
                        height: 32.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: themeColors.surfaceInput,
                          border: Border.all(
                            color: themeColors.border,
                            width: 1.0,
                          ),
                        ),
                        child: Icon(
                          Icons.access_time_rounded,
                          size: 16.0,
                          color: themeColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 12.0),
                      Expanded(
                        child: Text(
                          query,
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                            color: themeColors.textPrimary,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          size: 15.0,
                          color: themeColors.textSecondary,
                        ),
                        tooltip: 'Remove',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => _handleRemoveRecent(index),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildRecentConversationsSection() {
    final themeColors = AppThemeColors.of(context);
    // 3 recent conversations matching Stitch reference
    final recentConvs = ChatSampleData.conversations.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RECENT CONVERSATIONS',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
            color: themeColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8.0),

        ...recentConvs.map((conv) {
          return InkWell(
            onTap: () => _openConversation(conv.id),
            borderRadius: BorderRadius.circular(12.0),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 10.0,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: themeColors.divider, width: 1.0),
                ),
              ),
              child: Row(
                children: [
                  AppAvatar(
                    imageUrl: conv.avatarUrl,
                    name: conv.name,
                    size: 44.0,
                    isOnline: conv.isOnline,
                  ),
                  const SizedBox(width: 14.0),

                  // Conversation Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                conv.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: themeColors.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8.0),
                            Text(
                              conv.timestamp,
                              style: TextStyle(
                                fontSize: 11.0,
                                color: themeColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3.0),
                        Row(
                          children: [
                            if (conv.isOutgoing) ...[
                              Icon(
                                Icons.done_all_rounded,
                                size: 14.0,
                                color: themeColors.textSecondary,
                              ),
                              const SizedBox(width: 4.0),
                            ],
                            Expanded(
                              child: Text(
                                conv.isGroup && conv.senderPrefix != null
                                    ? '${conv.senderPrefix} ${conv.lastMessage}'
                                    : conv.lastMessage,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: themeColors.textSecondary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (conv.unreadCount > 0) ...[
                              const SizedBox(width: 6.0),
                              Container(
                                width: 18.0,
                                height: 18.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: themeColors.primaryAccent,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  conv.unreadCount.toString(),
                                  style: TextStyle(
                                    fontSize: 10.0,
                                    fontWeight: FontWeight.bold,
                                    color: themeColors.inverseText,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  // ===========================================================================
  // STATE B: Search Results View
  // ===========================================================================

  Widget _buildSearchResultsView({
    required int totalResults,
    required List<SearchMessageResult> messages,
    required List<ChatMediaItem> media,
    required List<ChatContact> people,
    required List<ChatConversation> groups,
  }) {
    if (totalResults == 0) {
      return _buildEmptyResultsState();
    }

    final showAll = _selectedFilterIndex == 0;
    final showMessages = showAll || _selectedFilterIndex == 1;
    final showPeople = showAll || _selectedFilterIndex == 2;
    final showGroups = showAll || _selectedFilterIndex == 3;
    final showMedia = showAll || _selectedFilterIndex == 4;

    final themeColors = AppThemeColors.of(context);
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      children: [
        // 1. Results Header Counter
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 12.0,
                    color: themeColors.textSecondary,
                  ),
                  children: [
                    const TextSpan(text: 'Found '),
                    TextSpan(
                      text:
                          '$totalResults ${totalResults == 1 ? 'result' : 'results'} ',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: themeColors.textPrimary,
                      ),
                    ),
                    const TextSpan(text: 'for '),
                    TextSpan(
                      text: '"$_searchQuery"',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: themeColors.primaryAccent,
                      ),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8.0),
            Text(
              'Sorted by relevance',
              style: TextStyle(
                fontSize: 11.0,
                color: themeColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16.0),

        // 2. Messages Results Section
        if (showMessages && messages.isNotEmpty) ...[
          _buildMessagesResultsSection(messages),
          const SizedBox(height: 20.0),
        ],

        // 3. Media Results Section
        if (showMedia && media.isNotEmpty) ...[
          _buildMediaResultsSection(media),
          const SizedBox(height: 20.0),
        ],

        // 4. People Results Section
        if (showPeople && people.isNotEmpty) ...[
          _buildPeopleResultsSection(people),
          const SizedBox(height: 20.0),
        ],

        // 5. Groups Results Section
        if (showGroups && groups.isNotEmpty) ...[
          _buildGroupsResultsSection(groups),
          const SizedBox(height: 20.0),
        ],

        const SizedBox(height: 24.0),
      ],
    );
  }

  Widget _buildMessagesResultsSection(List<SearchMessageResult> messages) {
    final themeColors = AppThemeColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'MESSAGES',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.1,
                color: themeColors.textSecondary,
              ),
            ),
            const SizedBox(width: 6.0),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6.0,
                vertical: 1.0,
              ),
              decoration: BoxDecoration(
                color: themeColors.surfaceInput,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Text(
                messages.length.toString(),
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: themeColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10.0),

        ...messages.map((msg) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () => _openConversation(msg.conversationId),
              borderRadius: BorderRadius.circular(16.0),
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: themeColors.surfacePrimary,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: themeColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              AppAvatar(
                                imageUrl: msg.avatarUrl,
                                name: msg.conversationTitle,
                                size: 24.0,
                              ),
                              const SizedBox(width: 8.0),
                              Expanded(
                                child: Text(
                                  msg.conversationTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: themeColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          msg.timestamp,
                          style: TextStyle(
                            fontSize: 11.0,
                            color: themeColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6.0),
                    Padding(
                      padding: const EdgeInsets.only(left: 32.0),
                      child: _buildHighlightedText(
                        msg.messageText,
                        _searchQuery,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildMediaResultsSection(List<ChatMediaItem> media) {
    final themeColors = AppThemeColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  'MEDIA',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.1,
                    color: themeColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 6.0),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                    vertical: 1.0,
                  ),
                  decoration: BoxDecoration(
                    color: themeColors.surfaceInput,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    '${media.length} photos',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: themeColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              media.first.conversationName,
              style: TextStyle(
                fontSize: 11.0,
                color: themeColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10.0),

        Container(
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: themeColors.surfacePrimary,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(color: themeColors.border),
          ),
          child: Row(
            children: List.generate(media.length, (index) {
              final item = media[index];
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: index == 0 ? 0 : 4.0,
                    right: index == media.length - 1 ? 0 : 4.0,
                  ),
                  child: GestureDetector(
                    onTap: _openMediaViewer,
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              item.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                color: themeColors.surfaceInput,
                                child: Center(
                                  child: Icon(
                                    Icons.photo_rounded,
                                    color: themeColors.textSecondary,
                                    size: 24.0,
                                  ),
                                ),
                              ),
                            ),
                            if (item.reactionsSummary != null)
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6.0,
                                    vertical: 4.0,
                                  ),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Colors.black87,
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                  child: Text(
                                    item.reactionsSummary!,
                                    style: const TextStyle(
                                      fontSize: 9.0,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              )
                            else
                              Positioned(
                                right: 4.0,
                                bottom: 4.0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4.0,
                                    vertical: 2.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.6),
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                  child: Text(
                                    item.timestamp,
                                    style: const TextStyle(
                                      fontSize: 9.0,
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
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildPeopleResultsSection(List<ChatContact> people) {
    final themeColors = AppThemeColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RELATED PEOPLE',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
            color: themeColors.textSecondary,
          ),
        ),
        const SizedBox(height: 10.0),

        ...people.map((contact) {
          final subtitle =
              _searchQuery.toLowerCase() == 'van' &&
                  contact.id == 'akbar-lazwardi'
              ? "Offered dad's van"
              : (contact.status.isNotEmpty
                    ? contact.status
                    : contact.phoneNumber ?? '');

          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () => _openConversation(contact.id),
              borderRadius: BorderRadius.circular(16.0),
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: themeColors.surfacePrimary,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: themeColors.border),
                ),
                child: Row(
                  children: [
                    AppAvatar(
                      imageUrl: contact.avatarUrl,
                      name: contact.name,
                      size: 40.0,
                      isOnline: contact.isOnline,
                    ),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contact.name,
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: themeColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2.0),
                          _buildHighlightedText(subtitle, _searchQuery),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: themeColors.primaryAccent,
                        foregroundColor: themeColors.inverseText,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 6.0,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                      onPressed: () => _openConversation(contact.id),
                      child: const Text(
                        'Message',
                        style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildGroupsResultsSection(List<ChatConversation> groups) {
    final themeColors = AppThemeColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'GROUPS',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
            color: themeColors.textSecondary,
          ),
        ),
        const SizedBox(height: 10.0),

        ...groups.map((group) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () => _openConversation(group.id),
              borderRadius: BorderRadius.circular(16.0),
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: themeColors.surfacePrimary,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: themeColors.border),
                ),
                child: Row(
                  children: [
                    AppAvatar(
                      imageUrl: group.avatarUrl,
                      name: group.name,
                      size: 40.0,
                    ),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  group.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: themeColors.textPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8.0),
                              Text(
                                group.timestamp,
                                style: TextStyle(
                                  fontSize: 11.0,
                                  color: themeColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2.0),
                          Text(
                            group.members.join(', '),
                            style: TextStyle(
                              fontSize: 12.0,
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
        }),
      ],
    );
  }

  /// Empty search state rendered when query matches 0 results.
  Widget _buildEmptyResultsState() {
    final themeColors = AppThemeColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 24.0),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 52.0,
              height: 52.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: themeColors.surfaceInput,
                border: Border.all(color: themeColors.border, width: 1.0),
              ),
              child: Icon(
                Icons.search_off_rounded,
                size: 24.0,
                color: themeColors.textSecondary,
              ),
            ),
            const SizedBox(height: 14.0),
            Text(
              'No results found for "$_searchQuery"',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: themeColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6.0),
            Text(
              'Try searching for a different keyword, person, or group',
              style: TextStyle(
                fontSize: 12.5,
                color: themeColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18.0),
            TextButton(
              onPressed: _handleClearSearch,
              child: Text(
                'Clear search',
                style: TextStyle(
                  color: themeColors.primaryAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper that highlights occurrences of query in target text.
  Widget _buildHighlightedText(String text, String query) {
    final themeColors = AppThemeColors.of(context);
    if (query.trim().isEmpty) {
      return Text(
        text,
        style: TextStyle(
          fontSize: 12.5,
          color: themeColors.textSecondary,
          height: 1.3,
        ),
      );
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final spans = <TextSpan>[];
    int start = 0;

    while (start < text.length) {
      final index = lowerText.indexOf(lowerQuery, start);
      if (index == -1) {
        spans.add(TextSpan(text: text.substring(start)));
        break;
      }
      if (index > start) {
        spans.add(TextSpan(text: text.substring(start, index)));
      }
      spans.add(
        TextSpan(
          text: text.substring(index, index + lowerQuery.length),
          style: TextStyle(
            color: themeColors.textPrimary,
            fontWeight: FontWeight.w700,
            backgroundColor: themeColors.surfaceSecondary,
          ),
        ),
      );
      start = index + lowerQuery.length;
    }

    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: 12.5,
          color: themeColors.textSecondary,
          height: 1.3,
        ),
        children: spans,
      ),
    );
  }
}
