class StoryModel {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final List<StoryItem> items;
  final bool isCollaborative;
  final List<String>? collaborators;
  final bool isViewed;

  const StoryModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.items,
    this.isCollaborative = false,
    this.collaborators,
    this.isViewed = false,
  });

  static List<StoryModel> mockStories = [
    StoryModel(
      id: 's1', userId: '1', userName: 'Aria Chen',
      userAvatar: 'https://i.pravatar.cc/150?img=1',
      items: [
        StoryItem(id: 'si1', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=1', caption: 'Morning vibes ☀️', timestamp: DateTime.now().subtract(const Duration(hours: 2)), musicTitle: 'Blinding Lights'),
        StoryItem(id: 'si2', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=2', caption: 'Coffee time ☕', timestamp: DateTime.now().subtract(const Duration(hours: 1))),
      ],
    ),
    StoryModel(
      id: 's2', userId: '2', userName: 'Marcus Webb',
      userAvatar: 'https://i.pravatar.cc/150?img=3',
      items: [
        StoryItem(id: 'si3', type: StoryItemType.video, url: 'https://picsum.photos/400/800?random=3', caption: 'Gym session 💪', timestamp: DateTime.now().subtract(const Duration(hours: 4))),
      ],
    ),
    StoryModel(
      id: 's3', userId: '5', userName: 'Sophie Liu',
      userAvatar: 'https://i.pravatar.cc/150?img=9',
      items: [
        StoryItem(id: 'si4', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=4', caption: 'New art piece 🎨', timestamp: DateTime.now().subtract(const Duration(hours: 6))),
        StoryItem(id: 'si5', type: StoryItemType.text, text: 'Feeling inspired today ✨', timestamp: DateTime.now().subtract(const Duration(hours: 5))),
        StoryItem(id: 'si6', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=5', timestamp: DateTime.now().subtract(const Duration(hours: 3))),
      ],
    ),
    StoryModel(
      id: 's4', userId: 'collab1', userName: 'Weekend Trip 🏔️',
      userAvatar: 'https://picsum.photos/150?random=10',
      isCollaborative: true,
      collaborators: ['Aria Chen', 'Marcus Webb', 'Luna Park'],
      items: [
        StoryItem(id: 'si7', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=6', caption: 'Road trip begins! 🚗', timestamp: DateTime.now().subtract(const Duration(hours: 20)), contributorName: 'Aria Chen'),
        StoryItem(id: 'si8', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=7', caption: 'The view from here 😍', timestamp: DateTime.now().subtract(const Duration(hours: 16)), contributorName: 'Marcus Webb'),
        StoryItem(id: 'si9', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=8', caption: 'Campfire nights 🔥', timestamp: DateTime.now().subtract(const Duration(hours: 8)), contributorName: 'Luna Park'),
      ],
    ),
    StoryModel(
      id: 's5', userId: '7', userName: 'Mia Santos',
      userAvatar: 'https://i.pravatar.cc/150?img=16',
      isViewed: true,
      items: [
        StoryItem(id: 'si10', type: StoryItemType.photo, url: 'https://picsum.photos/400/800?random=9', caption: 'Beach day 🏖️', timestamp: DateTime.now().subtract(const Duration(hours: 10))),
      ],
    ),
    StoryModel(
      id: 's6', userId: '8', userName: 'Noah Kim',
      userAvatar: 'https://i.pravatar.cc/150?img=12',
      isViewed: true,
      items: [
        StoryItem(id: 'si11', type: StoryItemType.text, text: 'Big announcement coming soon! 🚀', timestamp: DateTime.now().subtract(const Duration(hours: 12))),
      ],
    ),
  ];
}

enum StoryItemType { photo, video, text, music }

class StoryItem {
  final String id;
  final StoryItemType type;
  final String? url;
  final String? text;
  final String? caption;
  final String? musicTitle;
  final DateTime timestamp;
  final String? contributorName;

  const StoryItem({
    required this.id,
    required this.type,
    this.url,
    this.text,
    this.caption,
    this.musicTitle,
    required this.timestamp,
    this.contributorName,
  });
}
