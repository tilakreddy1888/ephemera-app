import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../providers/app_provider.dart';
import '../../models/message_model.dart';

class ChatDetailScreen extends StatefulWidget {
  final ChatModel chat;
  const ChatDetailScreen({super.key, required this.chat});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _showExpiration = false;
  ExpirationMode _selectedExpiration = ExpirationMode.twentyFourHours;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<AppProvider>().themeMode == ThemeMode.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [AppColors.darkBg, const Color(0xFF12122a)]
                : [AppColors.lightBg, Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(isDark),
              Expanded(child: _buildMessageList(isDark)),
              if (_showExpiration) _buildExpirationPicker(isDark),
              _buildInputBar(isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(bool isDark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface.withAlpha(200) : Colors.white.withAlpha(230),
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: isDark ? Colors.white : const Color(0xFF1A1A2E),
              size: 20,
            ),
          ),
          Stack(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(widget.chat.friendAvatar),
              ),
              if (widget.chat.isOnline)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(color: isDark ? AppColors.darkSurface : Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chat.friendName,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                  ),
                ),
                Text(
                  widget.chat.isOnline ? 'Online now' : 'Last seen recently',
                  style: TextStyle(
                    fontSize: 12,
                    color: widget.chat.isOnline
                        ? AppColors.success
                        : (isDark ? Colors.white38 : const Color(0xFF8A8AA0)),
                  ),
                ),
              ],
            ),
          ),
          _buildAppBarAction(Icons.videocam_outlined, isDark),
          const SizedBox(width: 4),
          _buildAppBarAction(Icons.call_outlined, isDark),
          const SizedBox(width: 4),
          _buildAppBarAction(Icons.more_vert, isDark),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildAppBarAction(IconData icon, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18, color: isDark ? Colors.white70 : const Color(0xFF4A4A6A)),
    );
  }

  Widget _buildMessageList(bool isDark) {
    final messages = widget.chat.messages;
    if (messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color: isDark ? Colors.white12 : const Color(0xFFD0D0E0),
            ),
            const SizedBox(height: 16),
            Text(
              'Start a conversation',
              style: TextStyle(
                color: isDark ? Colors.white30 : const Color(0xFF8A8AA0),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        final isMe = message.isFromMe;
        return _buildMessageBubble(message, isMe, isDark, index);
      },
    );
  }

  Widget _buildMessageBubble(MessageModel message, bool isMe, bool isDark, int index) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: message.type == MessageType.photo || message.type == MessageType.video
                  ? const EdgeInsets.all(4)
                  : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: isMe ? AppColors.gradientPrimary : null,
                color: isMe
                    ? null
                    : (isDark ? AppColors.darkCard : AppColors.lightCard),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isMe ? 20 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 20),
                ),
              ),
              child: message.type == MessageType.photo || message.type == MessageType.video
                  ? _buildMediaMessage(message, isMe, isDark)
                  : Text(
                      message.content,
                      style: TextStyle(
                        color: isMe
                            ? Colors.white
                            : (isDark ? Colors.white : const Color(0xFF1A1A2E)),
                        fontSize: 15,
                      ),
                    ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.timeAgo,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.white24 : const Color(0xFF8A8AA0),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  _buildStatusWidget(message.status),
                ],
                if (message.replayCount > 0) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withAlpha(30),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.replay, size: 10, color: AppColors.primary),
                        const SizedBox(width: 2),
                        Text(
                          '${message.replayCount}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ).animate().fadeIn(delay: (index * 60).ms).slideY(begin: 0.1),
    );
  }

  Widget _buildMediaMessage(MessageModel message, bool isMe, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 200,
            height: 260,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isMe
                    ? [const Color(0xFF667eea), const Color(0xFF764ba2)]
                    : [const Color(0xFF2d1b69), const Color(0xFF1a1a2e)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    message.type == MessageType.photo
                        ? Icons.image
                        : Icons.play_circle_outline,
                    size: 40,
                    color: Colors.white.withAlpha(80),
                  ),
                ),
                // Replay button overlay
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(100),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.replay, size: 14, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          message.replayCount > 0 ? '${message.replayCount}' : 'Replay',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Expiration badge
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(80),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.timer, size: 12, color: AppColors.accentLight),
                        SizedBox(width: 4),
                        Text(
                          '24h',
                          style: TextStyle(
                            color: AppColors.accentLight,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusWidget(MessageStatus status) {
    Color color;
    String label;
    IconData icon;

    switch (status) {
      case MessageStatus.sent:
        color = Colors.white30;
        label = 'Sent';
        icon = Icons.check;
      case MessageStatus.delivered:
        color = Colors.white54;
        label = 'Delivered';
        icon = Icons.done_all;
      case MessageStatus.opened:
        color = AppColors.accent;
        label = 'Opened';
        icon = Icons.done_all;
      case MessageStatus.replayed:
        color = AppColors.primary;
        label = 'Replayed';
        icon = Icons.replay;
      case MessageStatus.screenshotted:
        color = AppColors.warm;
        label = '⚠ Screenshot';
        icon = Icons.screenshot;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 2),
        Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildExpirationPicker(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border(
          top: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: ExpirationMode.values.map((mode) {
          final isSelected = _selectedExpiration == mode;
          String label;
          switch (mode) {
            case ExpirationMode.oneHour: label = '1h';
            case ExpirationMode.twentyFourHours: label = '24h';
            case ExpirationMode.custom: label = 'Custom';
            case ExpirationMode.manual: label = 'Manual';
            case ExpirationMode.infinite: label = '∞';
          }
          return GestureDetector(
            onTap: () => setState(() => _selectedExpiration = mode),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withAlpha(30) : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppColors.primary : (isDark ? Colors.white54 : const Color(0xFF8A8AA0)),
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.2);
  }

  Widget _buildInputBar(bool isDark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // Camera button
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              gradient: AppColors.gradientPrimary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          // Text input
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Send a message...',
                        hintStyle: TextStyle(
                          color: isDark ? Colors.white24 : const Color(0xFF8A8AA0),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _showExpiration = !_showExpiration),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: Icon(
                        Icons.timer_outlined,
                        size: 20,
                        color: _showExpiration
                            ? AppColors.primary
                            : (isDark ? Colors.white24 : const Color(0xFF8A8AA0)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Sticker
          Icon(Icons.emoji_emotions_outlined, color: isDark ? Colors.white38 : const Color(0xFF8A8AA0), size: 24),
          const SizedBox(width: 10),
          // Mic / Send
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: AppColors.gradientCool,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mic, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
