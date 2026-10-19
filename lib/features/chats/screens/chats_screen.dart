import 'package:flutter/material.dart';

import '../../../core/theme/app_dimensions.dart';
import '../models/chat_category.dart';
import '../models/chat_conversation.dart';
import '../models/chat_sample_data.dart';
import '../widgets/chat_category_chips.dart';
import '../widgets/chats_header.dart';
import '../widgets/conversation_tile.dart';
import '../widgets/stories_tray.dart';

/// Complete Chats destination screen matching Google Stitch design specifications.
///
/// Implements:
/// - Rich ambient espresso-glow radial gradient background.
/// - Top header with title and frosted circular action buttons (Search, Camera, More).
/// - Horizontal status/stories tray with user add-story tile and contact status rings.
/// - Five category filter tabs (All, Favorites, Work, Groups, Communities) with active state.
/// - Full conversation list with avatar, timestamps, previews, delivery checkmarks,
///   pin indicators, and unread badges.
class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  ChatCategory _selectedCategory = ChatCategory.all;

  List<ChatConversation> get _filteredConversations {
    if (_selectedCategory == ChatCategory.all) {
      return ChatSampleData.conversations;
    }
    return ChatSampleData.conversations
        .where((c) => c.categories.contains(_selectedCategory))
        .toList();
  }

  void _onCategorySelected(ChatCategory category) {
    if (_selectedCategory != category) {
      setState(() {
        _selectedCategory = category;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final conversations = _filteredConversations;

    return Scaffold(
      backgroundColor: const Color(0xFF120D0A),
      body: Container(
        // Stitch ambient espresso glow radial gradients
        decoration: const BoxDecoration(
          color: Color(0xFF120D0A),
          gradient: RadialGradient(
            center: Alignment(0.0, -0.76), // circle at 50% 12%
            radius: 0.9,
            colors: [
              Color(0x478A4F2E), // rgba(138, 79, 46, 0.28)
              Color(0x26371E12), // rgba(55, 30, 18, 0.15)
              Color(0x00120D0A), // transparent outer
            ],
            stops: [0.0, 0.38, 0.75],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header Bar (Chats title + Search / Camera / More buttons)
              const ChatsHeader(),

              // Scrollable Content
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    // Horizontal Stories / Status Row
                    const SliverToBoxAdapter(
                      child: StoriesTray(stories: ChatSampleData.stories),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 12.0)),

                    // Horizontal Category Filter Chips Row
                    SliverToBoxAdapter(
                      child: ChatCategoryChips(
                        selectedCategory: _selectedCategory,
                        onCategorySelected: _onCategorySelected,
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 8.0)),

                    // Conversation List or Empty State
                    if (conversations.isEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20.0,
                            vertical: 48.0,
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.chat_bubble_outline_rounded,
                                  size: 48.0,
                                  color: Color(0xFF574439),
                                ),
                                const SizedBox(height: AppDimensions.spaceMd),
                                Text(
                                  'No conversations in ${_selectedCategory.label}',
                                  style: const TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF9C8F85),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    else
                      SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final conversation = conversations[index];
                          return ConversationTile(conversation: conversation);
                        }, childCount: conversations.length),
                      ),

                    // Bottom padding spacer so bottom-most conversation is not
                    // obscured by the persistent floating navigation bar capsule
                    const SliverToBoxAdapter(
                      child: SizedBox(
                        height: AppDimensions.navBarHeight + 36.0,
                      ),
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
