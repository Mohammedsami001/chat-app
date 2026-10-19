import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_icon_button.dart';
import '../../../core/widgets/app_search_field.dart';
import '../../../navigation/app_routes.dart';
import '../models/chat_contact.dart';
import '../models/chat_sample_data.dart';
import '../widgets/contact_list_tile.dart';

/// Complete New Chat contact picker screen matching the Google Stitch design.
///
/// Features:
/// - Atmospheric dark espresso canvas with subtle top radial gradient.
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
    context.pushNamed(
      AppRouteNames.individualChat,
      pathParameters: {'id': contact.id},
    );
  }

  void _showNewGroupModal() {
    final selectedContactIds = <String>{};

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF18120E), // espresso-900
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
        side: BorderSide(color: Color(0x14FFFFFF), width: 1.0),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 16.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle Bar
                    Center(
                      child: Container(
                        width: 36.0,
                        height: 4.0,
                        decoration: BoxDecoration(
                          color: const Color(0x33A99789),
                          borderRadius: BorderRadius.circular(2.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16.0),

                    // Sheet Title & Selected Counter
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'New Group',
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFF5EFEA),
                          ),
                        ),
                        Text(
                          '${selectedContactIds.length} selected',
                          style: const TextStyle(
                            fontSize: 13.0,
                            color: Color(0xFFE0A364),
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
                            activeColor: const Color(0xFFE07A3B),
                            checkColor: Colors.white,
                            title: Text(
                              c.name,
                              style: const TextStyle(
                                color: Color(0xFFF5EFEA),
                                fontSize: 14.5,
                              ),
                            ),
                            subtitle: Text(
                              c.status.isNotEmpty
                                  ? c.status
                                  : (c.phoneNumber ?? ''),
                              style: const TextStyle(
                                color: Color(0xFF9C897D),
                                fontSize: 12.0,
                              ),
                            ),
                            value: isSelected,
                            onChanged: (bool? val) {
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

                    // Confirm Create Group Button
                    SizedBox(
                      width: double.infinity,
                      height: 48.0,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF35231C),
                          foregroundColor: const Color(0xFFF5EFEA),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.0),
                            side: const BorderSide(
                              color: Color(0x33E0A364),
                              width: 1.0,
                            ),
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
                                    backgroundColor: const Color(0xFF221611),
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
    return Scaffold(
      backgroundColor: const Color(0xFF130E0B), // espresso-950
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Atmospheric radial glow matching Stitch reference
        decoration: const BoxDecoration(
          color: Color(0xFF130E0B),
          gradient: RadialGradient(
            center: Alignment(0.0, -0.7),
            radius: 0.85,
            colors: [Color(0x332E1D15), Color(0x1A1F140F), Color(0xFF130E0B)],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          bottom: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Bar
              _buildHeader(),

              // 2. Search Field
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4.0,
                ),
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
                    ),
                    const SizedBox(height: 6.0),

                    // Quick Action: New Contact
                    _buildQuickAction(
                      icon: Icons.person_add_alt_1_rounded,
                      title: 'New contact',
                      subtitle: 'Add someone to your contacts',
                      onTap: () => context.pushNamed(AppRouteNames.newContact),
                    ),
                    const SizedBox(height: 20.0),

                    // 4. Contacts Section Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'CONTACTS ON CHAT',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                            color: Color(0xFFA99789), // warm-400
                          ),
                        ),
                        Text(
                          '${_filteredContacts.length} ${_filteredContacts.length == 1 ? 'contact' : 'contacts'}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF8A776A), // warm-500
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.0),

                    // 5. Contact Items or Empty State
                    if (_filteredContacts.isEmpty)
                      _buildEmptySearchState()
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
                              const Divider(
                                height: 1.0,
                                thickness: 1.0,
                                color: Color(0x1F2A1C16), // espresso-750/30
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
  Widget _buildHeader() {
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
            backgroundColor: const Color(0xCC241712), // espresso-800/80
            borderColor: const Color(0x6632221A), // espresso-700/40
            iconColor: const Color(0xFFE8DDD4), // warm-200
            onPressed: () => context.pop(),
          ),

          // Screen Title
          const Text(
            'New chat',
            style: TextStyle(
              fontSize: 17.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFFF5EFEA), // warm-100
              letterSpacing: -0.2,
            ),
          ),

          // New Group Header Action Button
          AppIconButton(
            icon: const Icon(Icons.group_add_rounded),
            tooltip: 'Create group',
            size: 40.0,
            iconSize: 20.0,
            backgroundColor: const Color(0xCC241712), // espresso-800/80
            borderColor: const Color(0x6632221A), // espresso-700/40
            iconColor: const Color(0xFFE8DDD4), // warm-200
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
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0),
      hoverColor: const Color(0x0AFFFFFF),
      splashColor: const Color(0x14FFFFFF),
      highlightColor: const Color(0x08FFFFFF),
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
                color: const Color(0xB3221611), // 70% espresso container
                border: Border.all(
                  color: const Color(0x66382319), // border
                  width: 1.0,
                ),
              ),
              child: Center(
                child: Icon(
                  icon,
                  size: 22.0,
                  color: const Color(0xFFE8DDD4), // warm-200
                ),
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
                    style: const TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFF5EFEA), // warm-100
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.normal,
                      color: Color(0xFFA99789), // warm-400
                    ),
                  ),
                ],
              ),
            ),

            // Trailing Chevron
            const Icon(
              Icons.chevron_right_rounded,
              size: 18.0,
              color: Color(0xFF8A776A), // warm-500
            ),
          ],
        ),
      ),
    );
  }

  /// Empty state rendered when search query yields 0 matching contacts.
  Widget _buildEmptySearchState() {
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
                color: const Color(0xCC241712),
                border: Border.all(color: const Color(0x6632221A), width: 1.0),
              ),
              child: const Center(
                child: Icon(
                  Icons.search_rounded,
                  size: 22.0,
                  color: Color(0xFFA99789),
                ),
              ),
            ),
            const SizedBox(height: 12.0),
            const Text(
              'No contacts found',
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
                color: Color(0xFFE8DDD4),
              ),
            ),
            const SizedBox(height: 4.0),
            const Text(
              'Check the spelling or try searching a number',
              style: TextStyle(fontSize: 12.0, color: Color(0xFF8A776A)),
            ),
            const SizedBox(height: 16.0),
            TextButton(
              onPressed: _handleClearSearch,
              child: const Text(
                'Clear search',
                style: TextStyle(
                  color: Color(0xFFE07A3B),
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
