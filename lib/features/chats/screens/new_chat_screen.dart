import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_icon_button.dart';
import '../../../core/widgets/app_search_field.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_contact.dart';
import '../models/chat_sample_data.dart';
import '../widgets/contact_list_tile.dart';

/// Complete New Chat contact picker screen matching the Google Stitch design.
///
/// Features:
/// - Atmospheric dark canvas with subtle top radial gradient reacting to active theme.
/// - Header with circular Back button, screen title, and New Group action button.
/// - Search bar filtering contacts by name, status, or phone number in real-time.
/// - Quick actions: "New group" (with multi-select picker) and "New contact" (routed).
/// - Directory list of contacts with online status indicators.
/// - Empty search state when no contacts match.
/// - Contact selection opening Individual Chat for existing or new in-memory conversation.
class NewChatScreen extends StatefulWidget {
  const NewChatScreen({super.key});

  @override
  State<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends State<NewChatScreen> {
  late final TextEditingController _searchController;
  late List<ChatContact> _filteredContacts;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _filteredContacts = List.from(ChatSampleData.sampleContacts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearchChanged(String query) {
    setState(() {
      _searchQuery = query.trim().toLowerCase();
      if (_searchQuery.isEmpty) {
        _filteredContacts = List.from(ChatSampleData.sampleContacts);
      } else {
        _filteredContacts = ChatSampleData.sampleContacts.where((contact) {
          final nameMatch = contact.name.toLowerCase().contains(_searchQuery);
          final statusMatch = contact.status.toLowerCase().contains(
            _searchQuery,
          );
          final phoneDigits =
              contact.phoneNumber?.replaceAll(RegExp(r'[^0-9]'), '') ?? '';
          final queryDigits = _searchQuery.replaceAll(RegExp(r'[^0-9]'), '');
          final phoneMatch =
              queryDigits.isNotEmpty && phoneDigits.contains(queryDigits);
          return nameMatch || statusMatch || phoneMatch;
        }).toList();
      }
    });
  }

  void _handleClearSearch() {
    _searchController.clear();
    _handleSearchChanged('');
  }

  void _openConversation(ChatContact contact) {
    final existingIndex = ChatSampleData.conversations.indexWhere(
      (c) =>
          c.name.toLowerCase() == contact.name.toLowerCase() ||
          c.id == contact.id,
    );
    final targetId = existingIndex != -1
        ? ChatSampleData.conversations[existingIndex].id
        : contact.id;

    context.pushNamed(
      AppRouteNames.individualChat,
      pathParameters: {'id': targetId},
    );
  }

  void _showNewGroupModal() {
    final selectedContactIds = <String>{};
    final themeColors = AppThemeColors.of(context);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: themeColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Modal handle bar
                    Center(
                      child: Container(
                        width: 36.0,
                        height: 4.0,
                        decoration: BoxDecoration(
                          color: themeColors.textTertiary,
                          borderRadius: BorderRadius.circular(2.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16.0),

                    // Header row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'New Group',
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w600,
                            color: themeColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${selectedContactIds.length} selected',
                          style: TextStyle(
                            fontSize: 13.0,
                            color: themeColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12.0),

                    // Multi-select Contact List
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 280.0),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: ChatSampleData.sampleContacts.length,
                        itemBuilder: (context, index) {
                          final c = ChatSampleData.sampleContacts[index];
                          final isSelected = selectedContactIds.contains(c.id);
                          return CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            activeColor: themeColors.primary,
                            checkColor: themeColors.background,
                            title: Text(
                              c.name,
                              style: TextStyle(
                                color: themeColors.textPrimary,
                                fontSize: 14.5,
                              ),
                            ),
                            subtitle: Text(
                              c.status.isNotEmpty
                                  ? c.status
                                  : (c.phoneNumber ?? ''),
                              style: TextStyle(
                                color: themeColors.textSecondary,
                                fontSize: 12.0,
                              ),
                            ),
                            value: isSelected,
                            onChanged: (val) {
                              setModalState(() {
                                if (val == true) {
                                  selectedContactIds.add(c.id);
                                } else {
                                  selectedContactIds.remove(c.id);
                                }
                              });
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16.0),

                    // Create Group Action Button
                    SizedBox(
                      height: 46.0,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themeColors.primary,
                          foregroundColor: themeColors.background,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                        onPressed: selectedContactIds.isNotEmpty
                            ? () {
                                Navigator.of(ctx).pop();
                                ScaffoldMessenger.of(this.context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Group created with ${selectedContactIds.length} members',
                                    ),
                                    backgroundColor:
                                        themeColors.surfaceContainerHigh,
                                  ),
                                );
                              }
                            : null,
                        child: const Text(
                          'Create Group',
                          style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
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
            center: const Alignment(0.0, -0.76),
            radius: 0.9,
            colors: themeColors.ambientGlowGradient,
            stops: const [0.0, 0.38, 0.75],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Bar
              _buildHeader(themeColors),

              // 2. Search Field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: AppSearchField(
                  controller: _searchController,
                  hintText: 'Search name or number',
                  onChanged: _handleSearchChanged,
                  onClear: _handleClearSearch,
                ),
              ),
              const SizedBox(height: 12.0),

              // 3. Scrollable Content (Quick Actions & Contacts List)
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  children: [
                    // Quick Action: New Group
                    _buildQuickAction(
                      icon: Icons.groups_rounded,
                      title: 'New group',
                      subtitle: 'Create a group conversation',
                      onTap: _showNewGroupModal,
                      themeColors: themeColors,
                    ),
                    const SizedBox(height: 6.0),

                    // Quick Action: New Contact
                    _buildQuickAction(
                      icon: Icons.person_add_alt_1_rounded,
                      title: 'New contact',
                      subtitle: 'Add someone to your contacts',
                      onTap: () => context.pushNamed(AppRouteNames.newContact),
                      themeColors: themeColors,
                    ),
                    const SizedBox(height: 20.0),

                    // 4. Contacts Section Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'CONTACTS ON CHAT',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                            color: themeColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${_filteredContacts.length} ${_filteredContacts.length == 1 ? 'contact' : 'contacts'}',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: themeColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.0),

                    // 5. Contact Items or Empty State
                    if (_filteredContacts.isEmpty)
                      _buildEmptySearchState(themeColors)
                    else
                      ...List.generate(_filteredContacts.length, (index) {
                        final contact = _filteredContacts[index];
                        final isLast = index == _filteredContacts.length - 1;
                        return Column(
                          children: [
                            ContactListTile(
                              contact: contact,
                              onTap: () => _openConversation(contact),
                            ),
                            if (!isLast)
                              Divider(
                                height: 1.0,
                                thickness: 1.0,
                                color: themeColors.divider,
                              ),
                          ],
                        );
                      }),
                    const SizedBox(height: 24.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Top navigation header with Back button, title, and New Group action button.
  Widget _buildHeader(AppThemeColors themeColors) {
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
            iconColor: themeColors.textSand,
            onPressed: () => context.pop(),
          ),

          // Screen Title
          Text(
            'New chat',
            style: TextStyle(
              fontSize: 17.0,
              fontWeight: FontWeight.w600,
              color: themeColors.textPrimary,
              letterSpacing: -0.2,
            ),
          ),

          // New Group Header Action Button
          AppIconButton(
            icon: const Icon(Icons.group_add_rounded),
            tooltip: 'Create group',
            size: 40.0,
            iconSize: 20.0,
            backgroundColor: themeColors.surfaceButton,
            borderColor: themeColors.borderSubtle,
            iconColor: themeColors.textSand,
            onPressed: _showNewGroupModal,
          ),
        ],
      ),
    );
  }

  /// Reusable quick action item for "New group" and "New contact".
  Widget _buildQuickAction({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required AppThemeColors themeColors,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0),
      hoverColor: Colors.white.withValues(alpha: 0.04),
      splashColor: themeColors.primary.withValues(alpha: 0.1),
      highlightColor: Colors.white.withValues(alpha: 0.02),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
        child: Row(
          children: [
            // Circular Action Icon Container
            Container(
              width: 44.0,
              height: 44.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: themeColors.surfaceContainerHigh,
                border: Border.all(color: themeColors.borderSubtle, width: 1.0),
              ),
              child: Center(
                child: Icon(icon, size: 22.0, color: themeColors.primary),
              ),
            ),
            const SizedBox(width: 14.0),

            // Action Labels
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: themeColors.textPrimary,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.normal,
                      color: themeColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Trailing Chevron
            Icon(
              Icons.chevron_right_rounded,
              size: 18.0,
              color: themeColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }

  /// Empty state rendered when search query yields 0 matching contacts.
  Widget _buildEmptySearchState(AppThemeColors themeColors) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 48.0,
              height: 48.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: themeColors.surfaceContainerHigh,
                border: Border.all(color: themeColors.borderSubtle, width: 1.0),
              ),
              child: Center(
                child: Icon(
                  Icons.search_rounded,
                  size: 22.0,
                  color: themeColors.textTertiary,
                ),
              ),
            ),
            const SizedBox(height: 12.0),
            Text(
              'No contacts found',
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
                color: themeColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4.0),
            Text(
              'Check the spelling or try searching a number',
              style: TextStyle(
                fontSize: 12.0,
                color: themeColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16.0),
            TextButton(
              onPressed: _handleClearSearch,
              child: Text(
                'Clear search',
                style: TextStyle(
                  color: themeColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
