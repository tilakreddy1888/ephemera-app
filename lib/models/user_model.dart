class UserModel {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final bool isOnline;
  final String? lastSeen;
  final int score;
  final int friendsCount;
  final int storiesCount;
  final bool isGhostMode;

  const UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    this.isOnline = false,
    this.lastSeen,
    this.score = 0,
    this.friendsCount = 0,
    this.storiesCount = 0,
    this.isGhostMode = false,
  });

  static List<UserModel> mockFriends = const [
    UserModel(
      id: '1', name: 'Aria Chen', username: 'ariachen',
      avatarUrl: 'https://i.pravatar.cc/150?img=1', isOnline: true,
      score: 15420, friendsCount: 234, storiesCount: 89,
    ),
    UserModel(
      id: '2', name: 'Marcus Webb', username: 'marcuswebb',
      avatarUrl: 'https://i.pravatar.cc/150?img=3', isOnline: true,
      score: 8900, friendsCount: 156, storiesCount: 45,
    ),
    UserModel(
      id: '3', name: 'Luna Park', username: 'lunapark',
      avatarUrl: 'https://i.pravatar.cc/150?img=5', isOnline: false, lastSeen: '2m ago',
      score: 22100, friendsCount: 512, storiesCount: 203,
    ),
    UserModel(
      id: '4', name: 'Jake Morrison', username: 'jakemo',
      avatarUrl: 'https://i.pravatar.cc/150?img=8', isOnline: false, lastSeen: '15m ago',
      score: 6700, friendsCount: 98, storiesCount: 34,
    ),
    UserModel(
      id: '5', name: 'Sophie Liu', username: 'sophieliu',
      avatarUrl: 'https://i.pravatar.cc/150?img=9', isOnline: true,
      score: 31200, friendsCount: 678, storiesCount: 312,
    ),
    UserModel(
      id: '6', name: 'Ethan Cole', username: 'ethancole',
      avatarUrl: 'https://i.pravatar.cc/150?img=11', isOnline: false, lastSeen: '1h ago',
      score: 4500, friendsCount: 67, storiesCount: 21,
    ),
    UserModel(
      id: '7', name: 'Mia Santos', username: 'miasantos',
      avatarUrl: 'https://i.pravatar.cc/150?img=16', isOnline: true,
      score: 18300, friendsCount: 345, storiesCount: 156,
    ),
    UserModel(
      id: '8', name: 'Noah Kim', username: 'noahkim',
      avatarUrl: 'https://i.pravatar.cc/150?img=12', isOnline: false, lastSeen: '3h ago',
      score: 9200, friendsCount: 189, storiesCount: 67,
    ),
  ];

  static UserModel currentUser = const UserModel(
    id: '0', name: 'You', username: 'ephemera_user',
    avatarUrl: 'https://i.pravatar.cc/150?img=32', isOnline: true,
    score: 42500, friendsCount: 384, storiesCount: 156,
  );
}
