import 'package:flutter/material.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_theme_colors.dart';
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
/// - Rich ambient glow radial gradient background adapting to the active theme.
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
    final themeColors = AppThemeColors.of(context);

    return Scaffold(
      backgroundColor: themeColors.background,
      body: Container(
        // Ambient glow radial gradients adapting to active theme
        decoration: BoxDecoration(
          color: themeColors.background,
          gradient: RadialGradient(
            center: const Alignment(0.0, -0.76), // circle at 50% 12%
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
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.chat_bubble_outline_rounded,
                                  size: 48.0,
                                  color: themeColors.textTertiary,
                                ),
                                const SizedBox(height: 12.0),
                                Text(
                                  'No conversations in this category',
                                  style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w500,
                                    color: themeColors.textSecondary,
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
