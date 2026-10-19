import 'package:flutter/material.dart';

import '../../../core/widgets/app_chat_bubble.dart';
import 'chat_category.dart';
import 'chat_contact.dart';
import 'chat_conversation.dart';
import 'chat_media_item.dart';
import 'chat_message.dart';
import 'story_item.dart';

/// Local sample data derived directly from the Google Stitch Chats Home export.
///
/// Contains exact contacts, messages, timestamps, categories, and story rings
/// matching `design_reference/chats_home/code.html`.
abstract final class ChatSampleData {
  ChatSampleData._();

  /// Sample stories for the horizontal status tray.
  static const List<StoryItem> stories = [
    // Current user's add-story affordance
    StoryItem(id: 'you', name: 'You', isUser: true),
    // Story 1: Kaja
    StoryItem(
      id: 'kaja',
      name: 'Kaja',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCIcm1Qzfnyc3qCScZTTSXU5HZyP52ibkDzm0qVbKUnFOxWCqK-wf65IAhzj5tUyZMW5RosPyICOaJKQ2_4qTAEQRCLqU1IJHU7ATK0wg8hHO2lGYRLXIkD4h2DSb5WvtpcZn4ylltboa5JdSGTeZFS2EP-3tZHHgLDse3txGO55Y-TrKvQPJEX1qxjeQF1NXDRGH95HhKrKD59lt5oPG1vI11Kpshzr5NV0y2fdqEhaQ0eCRU3Up3x',
      hasUnreadStory: true,
      unreadCount: 1,
      ringColor: Color(0xFF995D3A),
    ),
    // Story 2: Imran
    StoryItem(
      id: 'imran',
      name: 'Imran',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBUAzpDwSNC3YE6T3PYPi7QWxo4WC1bFoktyK2GHLaqWn-dfgSVuAkY89SRIwZ9rfnF342pPOsvnKWUA25xaeHNuOdb7DYwnemhSJP41tBftdlZuCSf9N9hwf_DN10ou1gp9EqwI0d2FM9ccs_ONhWyequo1m55GwjcI-F4ocI_T-l_YJCSzpqqPyC-Z5VH7LEgD0o0dCxLP8HA2tWokIhlzXICPeeQ0kewotrKeyPD0nCs4TOmIBgO',
      hasUnreadStory: true,
      unreadCount: 1,
      ringColor: Color(0xFF855333),
    ),
    // Story 3: Stella
    StoryItem(
      id: 'stella',
      name: 'Stella',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAgdWrgYVsooQnnc_jgpAtI6xODuSJUWjcXlaPS6wexZjs2_TPuu7pLptCaDcQiGKd03kEXpW2_q4GCSxHkDnYwpHw7TW1GvcxxnKm9x-XHZFAY8gOhga0gnu2b3_L5EbMHF69I54XsZzA_e5NaujEJ3Rd3dKVIGzUX0ZmMXsXSpvTHEVS7F8espjG3wdiUKiTPijvsDHMZP4xiiAZMIzW8NqM71kclYoN6MjbzxZ66FU0pzTIsjVqy',
      hasUnreadStory: true,
      unreadCount: 1,
      ringColor: Color(0xFFA3633D),
    ),
    // Story 4: Dina
    StoryItem(
      id: 'dina',
      name: 'Dina',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBAw8U4aGBguOCOZxMEZoD0z_KKPKYNDLL0BwCGtjcnE48w9yWhBh54cmYGBVvv_uTdiHOGo6BkOIzXgeVsJ8wbe7PrBzpccqnYb9gf0zpcZboa0AFeO3Iv04Hn2v9WqZSFlcDZ_LvwyXz71syzxBxl0rJw7wF27cSV-XytblXtp69lhw31xn7_5YLrMNaf8Z6wrnGECN1x3TBepS2eQo5ThMgR6jlldvey2HauOc1yipfPNheTWvVC',
      hasUnreadStory: true,
      unreadCount: 2,
      ringColor: Color(0xFF704830),
    ),
    // Story 5: Jim (viewed status)
    StoryItem(
      id: 'jim',
      name: 'Jim',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBOk9_x3yX-sHqGsdOqWGWZcQg2W7yhAtI6MaaOOwR2M77NgAu7Vm9ZChtrTMXfS3fWdbpjT7Ceh2-ma7ffezqWBsJShrBFjxrwptgoEaptiJ9-aoeDC1GCbiBz5fRPUEWnZ87syR8kaZhWH2_UM_QUPwKr6P5D4ywJZWy9VQQfq752zVxHtzDVgtVhstisM_MsaayMc68xL9ZjS5pYQnzcen2awRHdnpzYeXc4x0E-K2F4YNZ6JRsZ',
      hasUnreadStory: false,
      isViewed: true,
      ringColor: Color(0xFF5A3A26),
    ),
  ];

  /// Sample conversations for the main chat list.
  static const List<ChatConversation> conversations = [
    // Conversation 1: Visit Denpasar (Group, pinned, 4 unread)
    ChatConversation(
      id: 'visit-denpasar',
      name: 'Visit Denpasar',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBRzizJfSW1ECefOyJ-nf2IaE5Pt446kV7ViK6IYJZXi6dc4YmdZ79Kp5Wb0VjBKQYg_6MDcYySwfQaSUjNjSlOdCLrjuVPNuPE5bfevtGeskV-0skAK3EVLPL67r3SvGq8XVcP4PEVhioYzsZFAY0B1H7e584TwKoE_pMKLix2PkICi8IIzhPVVOnQBS4Fvg6HOrk24SYMCyym_Ns_dhXV6iRoS7IgnqogfmlZI7aSPDKph9DVCCOv',
      isGroup: true,
      timestamp: '24 mins',
      senderPrefix: 'Khai :',
      lastMessage: 'Are they still open at sunday?',
      isPinned: true,
      unreadCount: 4,
      categories: [ChatCategory.all, ChatCategory.groups, ChatCategory.work],
      statusMessage: 'Akbar, Fawsy, Khai, Kira, Musa, Smi...',
      messageCount: '12,145',
      groupCount: '6',
      spaceCount: '48',
      members: [
        'Khadija Dubois',
        'Akbar Lazuardi',
        'Kira Lindegaard',
        'Khai Azzahra',
        'Fawsy',
        'Musa',
      ],
    ),
    // Conversation 2: Kira Lindegaard (Online, double blue check)
    ChatConversation(
      id: 'kira-lindegaard',
      name: 'Kira Lindegaard',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA65MVFde0PZQ0r6QfBlgDMRcZLRUIUsHKVb1_uTJzugR7X47eI-1hmUo1fVOxaXTfJYLGXieMqeHON3SEjO1onCl4jRN_1P7Vs7MgHNE6RyCYGml6dYOt6wEb5Gs1QoF2Ly1s7BuiL9275BCoeFgEBK7uqbvjhKwRmfhYxNZYYm-4mJ5toESBQqW3nEkWpxrSY7V3EyEwe13sd8hC4I5Gx3SRD92BHbljYIPGQVvP6czSe_tklXTXg',
      phoneNumber: '+12-8921-5521',
      isOnline: true,
      timestamp: '2 mins',
      lastMessage: 'Got it, thanks Kira!',
      isOutgoing: true,
      deliveryStatus: MessageDeliveryStatus.read,
      categories: [ChatCategory.all, ChatCategory.favorites],
    ),
    // Conversation 3: Kaja Kumar (Online, double blue check)
    ChatConversation(
      id: 'kaja-kumar',
      name: 'Kaja Kumar',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCF40bqE3j9k8l1E_ngafY0dSXnrezfMggN1yTO9v3_1M2Y0wjZMiSuaLXRWjhoD13iDlwCk_zvWobdHhw8oe9B_aVhKI05l4x9usLHPt8u86Bwu2TMtGlH14LXLMuG5clfRBTsYx6G76F8powdK-o--RFWCGLaY_rbi4NQV6jfSe4p6xUN3lc4g6mQTvLIWGf9WiUoTTh-Nw8Kcb67GomLt1lD7RrIl8CW-aeJiohKdWjx-qYPSB5v',
      phoneNumber: '+12-3342-9988',
      isOnline: true,
      timestamp: '2 mins',
      lastMessage: 'Thanks bro, see you later',
      isOutgoing: true,
      deliveryStatus: MessageDeliveryStatus.read,
      categories: [ChatCategory.all, ChatCategory.work],
    ),
    // Conversation 4: Ayana Izquierdo
    ChatConversation(
      id: 'ayana-izquierdo',
      name: 'Ayana Izquierdo',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBr3VshEmYIT6_Ux1hVKsGE9RdFOuPY-zvPzF59kDlYkGHJG-PoLd15AzyBsdOQ2m5fne-9svluNdF7RmUfVTaq8xJ_fUG0PZ_B3A9a71uoQxGNqpCPJ0gFGKNdb6CwPbJsY2fG7E-bT38Q6sVvnA4XpFFgE7ANVg4eiI0QO-FOiAw-Hok7GnwABXlTkSSnMT6D5LjtdVwzhZsV_61TEwxSwqvR_EE3088J1hsW72CsbPi_iKRX0U2c',
      phoneNumber: '+12-4412-7766',
      timestamp: '5 mins',
      lastMessage: 'Sure hahaha',
      categories: [ChatCategory.all, ChatCategory.favorites],
    ),
    // Conversation 5: Khadija Dubois (2 unread)
    ChatConversation(
      id: 'khadija-dubois',
      name: 'Khadija Dubois',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCIy2lYTIVQnDqRjOTWyNjGGlN-yiq4n_tthqnH4kmEwCu2fcCusuVMiR8CngWqPdE0-eL7XONbGFzhFf-f7CmUu71dtSmfqPEiDb5S-4b5KSPzRH_X3WsiF87Fv3rUaP3go-d0FsXrbfa9E8t-m1cHnnMA1b7OasTtA9iiss0QBMHftG4Laj98yCzlYQ8vWw9voPj29g4ZlSmbNOWm9INAdXVR0PGHiLLoQWUgM9GSbYe-3qZcGuH_',
      phoneNumber: '+12-6541-1234',
      statusMessage: 'Available',
      timestamp: '12 mins',
      lastMessage: 'No, I think we can start at 8pm, wdyt?',
      unreadCount: 2,
      categories: [ChatCategory.all, ChatCategory.work],
      messageCount: '12,145',
      groupCount: '94',
      spaceCount: '48',
    ),
    // Conversation 6: Cansaas (Community / Group with emerald star emblem, photo attachment)
    ChatConversation(
      id: 'cansaas',
      name: 'Cansaas',
      isGroup: true,
      groupEmblemColor: Color(0xFF084B3D),
      groupEmblemIcon: Icons.star_rounded,
      timestamp: '18 mins',
      senderPrefix: 'You :',
      hasPhoto: true,
      lastMessage: 'Looking good guys, btw anyone have differe...',
      categories: [
        ChatCategory.all,
        ChatCategory.groups,
        ChatCategory.communities,
      ],
    ),
    // Conversation 7: Zoya Ziegler
    ChatConversation(
      id: 'zoya-ziegler',
      name: 'Zoya Ziegler',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC6pGLkkNr0x_oI_m0L91HvR1BXZuqPhYfU6Zm_uxWXNty7MIS-njcPH4WQMrRv769yXsfT6nIx405V-qpU41icn_yr5pLxMRvqDVsUMMlhUjTr0sWEoFQw2SLS66KOO3JMAErpZzTZFHooZj1kGOeTCbqFho6scUKHhm9HVF09Pll90C4vQ0z-ZOORuarvf7ngFTxRDVe6lWNsoWpTR-jNN8w10pLzPRL-m3rtvwh6M7dJe-TkvQmI',
      timestamp: '20 mins',
      lastMessage: 'Sure, no worries!',
      categories: [ChatCategory.all, ChatCategory.favorites],
    ),
  ];

  /// Sample messages for 'Visit Denpasar' group conversation matching Stitch reference.
  static const List<ChatMessage> visitDenpasarMessages = [
    // Message 1: Outgoing question
    ChatMessage(
      id: 'msg-1',
      text: 'Do we need to prepare a van?',
      timestamp: '8:16 PM',
      isOutgoing: true,
      timeDividerText: '8:16 PM',
    ),
    // Message 2: Incoming from Kira
    ChatMessage(
      id: 'msg-2',
      senderId: 'kira',
      senderName: 'Kira Lindegaard',
      senderAvatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAhblUyGto1DmYFV3Lz6tZpMxuObVRfPrl4nuH3IsE9iGQz14rrQ5sCcpTQdKDFueOxki16i2pbjzBc75ycr0qir-Z6NQgTMyp-IGHss1vQjN5q0E5FQQQUnZGYRUJRHtI5HhxlULOfUBoOcxhXpl1os8NXNlXR34zmQZRFsXbZaom_jtRuoIz6Vw3roIRvNc8w2yCFpvOCvlf7o5RAqA8WcFvrp8Txe5-W-H-crbstecQmd-kJDx-Q',
      text: "Oh, I think that's a good idea",
      timestamp: '8:19 PM',
      isOutgoing: false,
      showSender: true,
      timeDividerText: '8:19 PM',
    ),
    // Message 3: Consecutive from Kira
    ChatMessage(
      id: 'msg-3',
      senderId: 'kira',
      senderName: 'Kira Lindegaard',
      senderAvatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAhblUyGto1DmYFV3Lz6tZpMxuObVRfPrl4nuH3IsE9iGQz14rrQ5sCcpTQdKDFueOxki16i2pbjzBc75ycr0qir-Z6NQgTMyp-IGHss1vQjN5q0E5FQQQUnZGYRUJRHtI5HhxlULOfUBoOcxhXpl1os8NXNlXR34zmQZRFsXbZaom_jtRuoIz6Vw3roIRvNc8w2yCFpvOCvlf7o5RAqA8WcFvrp8Txe5-W-H-crbstecQmd-kJDx-Q',
      text: 'Now how we get that? 🤔',
      timestamp: '8:19 PM',
      isOutgoing: false,
      showSender: false,
    ),
    // Message 4: Incoming from Akbar with 3-card photo collage and reactions
    ChatMessage(
      id: 'msg-4',
      senderId: 'akbar',
      senderName: 'Akbar Lazuardi',
      senderAvatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCp5yTeLOY0d3Wni8Uc1hudfpTar9d7l_zEvqFL7qWjVM9e1Bz218RqA_12db-BdRoM3-bDQkyo8BF3DwKgFaAsLSnYwVXZLSECVTIGhVoF7jIOc-_e_LyuSpJhcehErRELXDRUc0zOU2UM8Mfhapiv9oQhjOJiX-4KGxzfpifElvcKABUhTTfa5-qqyST8Ugp0mc9u7y8V5q2UdCvTNt8ySgNGdGK7Mfoa6XkUGAicrnIqwGnj4rw6',
      text: 'We can use my dad van',
      timestamp: '8:21 PM',
      isOutgoing: false,
      showSender: true,
      timeDividerText: '8:21 PM',
      mediaCollage: ChatMediaCollage(
        leftImageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAo5H_RPyVhACOE8z_huQAbYuIFId1HoQdW1VsoFawqfjxPPEvviQnbjaROcNGO2p6FfIxB-wrX5uOyJTI1o0v3oPqvM0NLHDxj96e4bwVvrYcHGJRgkaUAHddUdAk2_I9hTojIs5jPm0F-qDzdFej6KBbju3JmmsuantZC-vdICmCOa-EPUZ3adqa459QpS6u4kLfWIUXwjUjywNGI_-psaDgsGsH8O1Exe6rzpObSEamCQNLBiSL9',
        rightImageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCOZHF6r9ffDu_7pvlTOgSOS9XnTExdbahLaoXeGw8QJYWzMlbL_zr-BkoHxFes84cECaoZSWODYgTNmyFv1efS6yqzH-FtaQHNTkLVGZjYx1AqKQlifBLBuuV7sBs16DkO5WhFF0f83FYZnkqzzXP9YB8MXGCcjzO8yfj_DEMKBzRpvuLUY-7qZhEuE6ambzHTEd1eIWpOH-kFsaWtKV1aO-8Fqr29vkFBg4oW59ol9q_wuWlfNXp1',
        centerImageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC_ygdI1oFxmuhY4rT4cQV6A8QW5YW5RkxAvGMKzUuMHQw-hoFTGfZ-w7-kIBMA0EodglOe_siHysFWOHM1TOeC1LqEcT856WzXndr33z4bFkhVReyv1xZyym-rVq4L5F_xK9ALoAzQSAypA-uzmUKKDmqsrYsVJqOX-Zj44YmQLiDM_3ciVwcwCxjo_jIaPR_1SB-QxV0oKCmltus7uYlY65XzZVfFgnnI44aoKVi7CsQOrQTAaOJx',
        additionalCount: 2,
      ),
      reactions: [
        AppReaction(emoji: '🔥', count: 3),
        AppReaction(emoji: '❤️', count: 2),
      ],
    ),
    // Message 5: Incoming from Khai
    ChatMessage(
      id: 'msg-5',
      senderId: 'khai',
      senderName: 'Khai Azzahra',
      senderAvatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBv_PErCno9zVV3f3Xj1ghr1d-EZZeDGAm6Udj3lYT-v1umJ03n1CVnZ15jgQEXrqvX_p8Iun9PMhAQXWBSV_-kTmMPle-U46pxI0EhCY8xwOd7T6-9GLSuJlbdVL1snn7zpLJXEUr-08iHsEjJk0leJh75QGK3R_hUXV-57TbfKt-pS1l-8RqhPBTlOCqH-AnfXYouCe5JzddGVcddNWR6J-qxhClXIYiy8AU3DG4eaOeAm5EjzxLM',
      text: "Oh that's nice Akbar",
      timestamp: '8:21 PM',
      isOutgoing: false,
      showSender: true,
    ),
    // Message 6: Outgoing mention with emoji
    ChatMessage(
      id: 'msg-6',
      text: '@Rohmad would be the driver for the van 😉',
      highlightedMention: '@Rohmad',
      timestamp: '8:22 PM',
      isOutgoing: true,
      deliveryStatus: MessageDeliveryStatus.read,
    ),
  ];

  /// Sample contacts for the New Chat contact picker matching Stitch reference.
  static const List<ChatContact> sampleContacts = [
    // 1. Ayana Izquierdo
    ChatContact(
      id: 'ayana-izquierdo',
      name: 'Ayana Izquierdo',
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-4412-7766',
      status: 'At the studio 🎨',
      isOnline: true,
    ),
    // 2. Akbar Lazwardi
    ChatContact(
      id: 'akbar-lazwardi',
      name: 'Akbar Lazwardi',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-9811-2345',
      status: 'Road trips & coffee lover 🚐',
      isOnline: true,
    ),
    // 3. Iman Rahman
    ChatContact(
      id: 'iman-rahman',
      name: 'Iman Rahman',
      avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-7712-4433',
      status: 'Busy with product launch',
      isOnline: false,
    ),
    // 4. Kaja Kumar
    ChatContact(
      id: 'kaja-kumar',
      name: 'Kaja Kumar',
      avatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-3342-9988',
      status: 'Catch me on the weekend',
      isOnline: false,
    ),
    // 5. Khadija Dubois
    ChatContact(
      id: 'khadija-dubois',
      name: 'Khadija Dubois',
      avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-6541-1234',
      status: 'Available after 8 PM',
      isOnline: true,
    ),
    // 6. Kira Lindegaard
    ChatContact(
      id: 'kira-lindegaard',
      name: 'Kira Lindegaard',
      avatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-8921-5521',
      status: 'Exploring new trails 🌿',
      isOnline: true,
    ),
    // 7. Stella Martin
    ChatContact(
      id: 'stella-martin',
      name: 'Stella Martin',
      avatarUrl: 'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-5544-3322',
      status: 'In a meeting · urgent calls only',
      isOnline: false,
    ),
    // 8. Zoya Ziegler
    ChatContact(
      id: 'zoya-ziegler',
      name: 'Zoya Ziegler',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=128&q=80',
      phoneNumber: '+12-6677-8899',
      status: 'Working remotely from Bali 🌴',
      isOnline: false,
    ),
  ];

  /// Retrieves a conversation by its unique ID, or constructs one from contacts, or returns a fallback.
  static ChatConversation getConversationById(String id) {
    // 1. Check existing conversations
    final existingIndex = conversations.indexWhere((c) => c.id == id);
    if (existingIndex != -1) {
      return conversations[existingIndex];
    }

    // 2. Check contacts and convert to conversation
    final contactIndex = sampleContacts.indexWhere((c) => c.id == id);
    if (contactIndex != -1) {
      return sampleContacts[contactIndex].toConversation();
    }

    // 3. Fallback to first conversation
    return conversations.first;
  }

  /// Sample media items for the Search screen matching Stitch reference.
  static const List<ChatMediaItem> sampleMedia = [
    ChatMediaItem(
      id: 'media-1',
      conversationId: 'visit-denpasar',
      conversationName: 'Visit Denpasar',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCRKRe0qyblASM3l3NClXu9QbdHUk9PP6G6mvzaBv250DqmM_Fky4ZMIycnYk9pSnXMEbEKyZuQnPVafq6Uvk7i4WI4Im_BoE1ogYKx4m1l7h10g3V8DzR5ataZbbk91OmZPUWw8uLKz0XYo8xAt35dfH0w7jcBhQ9kKsA8XBV65vlrSMmWMG8RKt_dMvcVrIB1oArbi-cs2COy_SlkGiM2i12-Czr56cfV8wGTiHI--jbYI-pxlzTf',
      title: 'Camper Van Interior setup',
      timestamp: '8:20 PM',
    ),
    ChatMediaItem(
      id: 'media-2',
      conversationId: 'visit-denpasar',
      conversationName: 'Visit Denpasar',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAJkxdpVeZ5TfNM9OfDzy7ct33pOy1N_f3NGnt6rqULge6PHZl5sXcmnEbHCQCW85pLRqrKXs-RUz2KJKPEjGjP05WUmZPLkFclNknYwccB_DJ3xG2nHbAED3nS_utkgdAX7WBVFTYm9RCYAIpCdTYx7K8KKI36XJgWDR9IxU2xtdqC5IcUH4N_hGPXL4O3VwzMpISTR1UTNm_xbGGC-OypafzVB0WBCWiQFe9ZJEYUK0GY73kJNeJh',
      title: 'Van road trip sunset',
      timestamp: '8:20 PM',
      reactionsSummary: '🔥 3  ❤️ 2',
    ),
    ChatMediaItem(
      id: 'media-3',
      conversationId: 'visit-denpasar',
      conversationName: 'Visit Denpasar',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA0is29UrhYBoaG9OHFCNlViC9Cobr73Bn6pWTEzPANSF0ceKTCBHH7NqrVlnYAMVrEkVVBcOF62iXnqt-BGOu7LTTVUGH3aa6PTFS82J9ColIHMK0ULHEYl8vqldisyu74qqK8UBtcAN56ggIsBg4ajKq-mKL4-dyKDRIGm1r8kT8yeUVLAXGpSnnftyy-LhG1a_y_NZoyjh643so7_ZUtlHaO8dAQlQcxTYoGoQjr9tzlKcObxHi1',
      title: 'Camper Van trunk storage bed',
      timestamp: '8:20 PM',
    ),
  ];

  /// Retrieves initial messages for a given chat ID.
  static List<ChatMessage> getMessagesForChat(String id) {
    if (id == 'visit-denpasar') {
      return List<ChatMessage>.from(visitDenpasarMessages);
    }
    final conv = getConversationById(id);
    return [
      ChatMessage(
        id: 'msg-$id-1',
        senderName: conv.name,
        senderAvatarUrl: conv.avatarUrl,
        text: conv.lastMessage,
        timestamp: conv.timestamp,
        isOutgoing: conv.isOutgoing,
        deliveryStatus: conv.deliveryStatus,
        timeDividerText: conv.timestamp,
      ),
    ];
  }

  /// Returns all messages across conversations formatted for search results.
  static List<SearchMessageResult> getAllSearchableMessages() {
    final results = <SearchMessageResult>[];

    // 1. Visit Denpasar messages
    for (final msg in visitDenpasarMessages) {
      results.add(
        SearchMessageResult(
          conversationId: 'visit-denpasar',
          conversationTitle: msg.senderName ?? 'Visit Denpasar',
          avatarUrl:
              msg.senderAvatarUrl ??
              conversations
                  .firstWhere((c) => c.id == 'visit-denpasar')
                  .avatarUrl,
          messageText: msg.text,
          timestamp: msg.timestamp,
          senderName: msg.senderName,
        ),
      );
    }

    // 2. Individual conversations last message
    for (final conv in conversations) {
      if (conv.id == 'visit-denpasar') continue;
      results.add(
        SearchMessageResult(
          conversationId: conv.id,
          conversationTitle: conv.name,
          avatarUrl: conv.avatarUrl,
          messageText: conv.lastMessage,
          timestamp: conv.timestamp,
          senderName: conv.name,
        ),
      );
    }

    return results;
  }
}

/// Search result model providing message text and associated conversation metadata.
class SearchMessageResult {
  const SearchMessageResult({
    required this.conversationId,
    required this.conversationTitle,
    this.avatarUrl,
    required this.messageText,
    required this.timestamp,
    this.senderName,
  });

  final String conversationId;
  final String conversationTitle;
  final String? avatarUrl;
  final String messageText;
  final String timestamp;
  final String? senderName;
}
