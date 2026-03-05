enum MessageStatus { sent, delivered, opened, replayed, screenshotted }
enum MessageType { text, photo, video, audio, sticker }
enum ExpirationMode { oneHour, twentyFourHours, custom, manual, infinite }

class MessageModel {
  final String id;
  final String senderId;
  final String receiverId;
  final MessageType type;
  final String content;
  final DateTime timestamp;
  final MessageStatus status;
  final ExpirationMode expiration;
  final int replayCount;
  final bool isFromMe;

  const MessageModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.type,
    required this.content,
    required this.timestamp,
    this.status = MessageStatus.sent,
    this.expiration = ExpirationMode.twentyFourHours,
    this.replayCount = 0,
    this.isFromMe = false,
  });

  String get statusIcon {
    switch (status) {
      case MessageStatus.sent: return '✓';
      case MessageStatus.delivered: return '✓✓';
      case MessageStatus.opened: return '👁';
      case MessageStatus.replayed: return '🔁';
      case MessageStatus.screenshotted: return '📸';
    }
  }

  String get timeAgo {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}

class ChatModel {
  final String id;
  final String friendId;
  final String friendName;
  final String friendAvatar;
  final bool isOnline;
  final MessageModel? lastMessage;
  final int unreadCount;
  final List<MessageModel> messages;

  const ChatModel({
    required this.id,
    required this.friendId,
    required this.friendName,
    required this.friendAvatar,
    this.isOnline = false,
    this.lastMessage,
    this.unreadCount = 0,
    this.messages = const [],
  });

  static List<ChatModel> mockChats = [
    ChatModel(
      id: 'c1', friendId: '1', friendName: 'Aria Chen',
      friendAvatar: 'https://i.pravatar.cc/150?img=1', isOnline: true,
      unreadCount: 3,
      lastMessage: MessageModel(
        id: 'm1', senderId: '1', receiverId: '0', type: MessageType.photo,
        content: '📷 Snap', timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
        status: MessageStatus.delivered,
      ),
      messages: [
        MessageModel(id: 'm0a', senderId: '0', receiverId: '1', type: MessageType.text, content: 'Hey! What are you up to?', timestamp: DateTime.now().subtract(const Duration(hours: 2)), status: MessageStatus.opened, isFromMe: true),
        MessageModel(id: 'm0b', senderId: '1', receiverId: '0', type: MessageType.text, content: 'Just chilling at the cafe ☕', timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 45))),
        MessageModel(id: 'm0c', senderId: '0', receiverId: '1', type: MessageType.text, content: 'Nice! Send me a pic', timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)), status: MessageStatus.opened, isFromMe: true),
        MessageModel(id: 'm0d', senderId: '1', receiverId: '0', type: MessageType.photo, content: '📷 Snap', timestamp: DateTime.now().subtract(const Duration(hours: 1)), status: MessageStatus.replayed, replayCount: 2),
        MessageModel(id: 'm0e', senderId: '0', receiverId: '1', type: MessageType.text, content: 'Looks amazing! 🤩', timestamp: DateTime.now().subtract(const Duration(minutes: 30)), status: MessageStatus.delivered, isFromMe: true),
        MessageModel(id: 'm1', senderId: '1', receiverId: '0', type: MessageType.photo, content: '📷 Snap', timestamp: DateTime.now().subtract(const Duration(minutes: 2)), status: MessageStatus.delivered),
      ],
    ),
    ChatModel(
      id: 'c2', friendId: '2', friendName: 'Marcus Webb',
      friendAvatar: 'https://i.pravatar.cc/150?img=3', isOnline: true,
      lastMessage: MessageModel(
        id: 'm2', senderId: '0', receiverId: '2', type: MessageType.text,
        content: 'See you tonight! 🎉', timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        status: MessageStatus.opened, isFromMe: true,
      ),
    ),
    ChatModel(
      id: 'c3', friendId: '3', friendName: 'Luna Park',
      friendAvatar: 'https://i.pravatar.cc/150?img=5',
      unreadCount: 1,
      lastMessage: MessageModel(
        id: 'm3', senderId: '3', receiverId: '0', type: MessageType.video,
        content: '🎥 Video', timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
        status: MessageStatus.sent,
      ),
    ),
    ChatModel(
      id: 'c4', friendId: '5', friendName: 'Sophie Liu',
      friendAvatar: 'https://i.pravatar.cc/150?img=9', isOnline: true,
      lastMessage: MessageModel(
        id: 'm4', senderId: '5', receiverId: '0', type: MessageType.text,
        content: 'That filter is so cool!', timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        status: MessageStatus.replayed, replayCount: 3,
      ),
    ),
    ChatModel(
      id: 'c5', friendId: '7', friendName: 'Mia Santos',
      friendAvatar: 'https://i.pravatar.cc/150?img=16', isOnline: true,
      lastMessage: MessageModel(
        id: 'm5', senderId: '0', receiverId: '7', type: MessageType.photo,
        content: '📷 Snap', timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        status: MessageStatus.screenshotted, isFromMe: true,
      ),
    ),
    ChatModel(
      id: 'c6', friendId: '4', friendName: 'Jake Morrison',
      friendAvatar: 'https://i.pravatar.cc/150?img=8',
      lastMessage: MessageModel(
        id: 'm6', senderId: '4', receiverId: '0', type: MessageType.audio,
        content: '🎤 Voice note', timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        status: MessageStatus.opened,
      ),
    ),
  ];
}
