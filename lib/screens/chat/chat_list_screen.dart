import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../providers/app_provider.dart';
import '../../models/message_model.dart';
import 'chat_detail_screen.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<AppProvider>().themeMode == ThemeMode.dark;
    final chats = ChatModel.mockChats;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isDark),
            // Search
            _buildSearchBar(isDark),
            // Quick access friends
            _buildQuickAccess(),
            // Chat list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: chats.length,
                itemBuilder: (context, index) {
                  return _buildChatItem(context, chats[index], isDark, index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Messages',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                ),
              ),
              Text(
                '${ChatModel.mockChats.length} conversations',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white38 : const Color(0xFF8A8AA0),
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildHeaderIcon(Icons.group_add_outlined, isDark),
              const SizedBox(width: 8),
              _buildHeaderIcon(Icons.more_horiz, isDark),
            ],
          ),
        ],
      ).animate().fadeIn(duration: 400.ms),
    );
  }

  Widget _buildHeaderIcon(IconData icon, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: isDark ? Colors.white70 : const Color(0xFF4A4A6A)),
    );
  }

  Widget _buildSearchBar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(16),
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => _isSearching = v.isNotEmpty),
          style: TextStyle(color: isDark ? Colors.white : const Color(0xFF1A1A2E)),
          decoration: InputDecoration(
            hintText: 'Search friends...',
            hintStyle: TextStyle(color: isDark ? Colors.white30 : const Color(0xFF8A8AA0)),
            prefixIcon: Icon(Icons.search, color: isDark ? Colors.white30 : const Color(0xFF8A8AA0), size: 20),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 13),
          ),
        ),
      ).animate().fadeIn(delay: 100.ms),
    );
  }

  Widget _buildQuickAccess() {
    final chats = ChatModel.mockChats;
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: chat.isOnline ? AppColors.gradientPrimary : null,
                        border: chat.isOnline ? null : Border.all(color: Colors.white12, width: 2),
                      ),
                      padding: const EdgeInsets.all(2),
                      child: CircleAvatar(
                        backgroundImage: NetworkImage(chat.friendAvatar),
                      ),
                    ),
                    if (chat.isOnline)
                      Positioned(
                        bottom: 2,
                        right: 2,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.darkBg, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  chat.friendName.split(' ').first,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ).animate().fadeIn(delay: (100 + index * 50).ms).slideX(begin: 0.2);
        },
      ),
    );
  }

  Widget _buildChatItem(BuildContext context, ChatModel chat, bool isDark, int index) {
    final lastMsg = chat.lastMessage;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, _, _) => ChatDetailScreen(chat: chat),
            transitionsBuilder: (_, animation, _, child) {
              return SlideTransition(
                position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                    .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
                child: child,
              );
            },
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard.withAlpha(130) : AppColors.lightCard,
          borderRadius: BorderRadius.circular(16),
          border: chat.unreadCount > 0
              ? Border.all(color: AppColors.primary.withAlpha(40))
              : null,
        ),
        child: Row(
          children: [
            // Avatar
            Stack(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundImage: NetworkImage(chat.friendAvatar),
                ),
                if (chat.isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark ? AppColors.darkCard : Colors.white,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat.friendName,
                        style: TextStyle(
                          fontWeight: chat.unreadCount > 0
                              ? FontWeight.w700
                              : FontWeight.w600,
                          fontSize: 15,
                          color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                        ),
                      ),
                      if (lastMsg != null)
                        Text(
                          lastMsg.timeAgo,
                          style: TextStyle(
                            fontSize: 11,
                            color: chat.unreadCount > 0
                                ? AppColors.primary
                                : (isDark ? Colors.white30 : const Color(0xFF8A8AA0)),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (lastMsg != null && lastMsg.isFromMe)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: _buildStatusIcon(lastMsg.status),
                        ),
                      Expanded(
                        child: Text(
                          lastMsg?.content ?? '',
                          style: TextStyle(
                            fontSize: 13,
                            color: chat.unreadCount > 0
                                ? (isDark ? Colors.white70 : const Color(0xFF4A4A6A))
                                : (isDark ? Colors.white38 : const Color(0xFF8A8AA0)),
                            fontWeight: chat.unreadCount > 0
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Unread badge
            if (chat.unreadCount > 0)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  gradient: AppColors.gradientPrimary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${chat.unreadCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            // Message type icon
            if (chat.unreadCount == 0 && lastMsg != null)
              _buildMessageTypeIcon(lastMsg.type),
          ],
        ),
      ).animate().fadeIn(delay: (100 + index * 80).ms).slideX(begin: -0.1),
    );
  }

  Widget _buildStatusIcon(MessageStatus status) {
    IconData icon;
    Color color;
    switch (status) {
      case MessageStatus.sent:
        icon = Icons.check;
        color = Colors.white30;
      case MessageStatus.delivered:
        icon = Icons.done_all;
        color = Colors.white38;
      case MessageStatus.opened:
        icon = Icons.done_all;
        color = AppColors.accent;
      case MessageStatus.replayed:
        icon = Icons.replay;
        color = AppColors.primary;
      case MessageStatus.screenshotted:
        icon = Icons.screenshot;
        color = AppColors.warm;
    }
    return Icon(icon, size: 14, color: color);
  }

  Widget _buildMessageTypeIcon(MessageType type) {
    IconData icon;
    switch (type) {
      case MessageType.photo:
        icon = Icons.camera_alt;
      case MessageType.video:
        icon = Icons.videocam;
      case MessageType.audio:
        icon = Icons.mic;
      case MessageType.sticker:
        icon = Icons.emoji_emotions;
      case MessageType.text:
        icon = Icons.chat_bubble_outline;
    }
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Icon(icon, size: 16, color: Colors.white24),
    );
  }
}
