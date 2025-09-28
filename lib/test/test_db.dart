import 'package:locket_clone/features/friends/models/models/friend.dart';

class TestDb {
  static final accounts = <String, (String email, String password)>{
    '1': ('tho@email.com', '1234'),
    '2': ('luan@email.com', '1234'),
    '3': ('duc@email.com', '1234'),
  };

  static Map<String, (String email, String password)>? getAccount({
    required String email,
  }) {
    final entry = accounts.entries.firstWhere(
      (e) => e.value.$1 == email,
      orElse: () => const MapEntry('', ('', '')),
    );
    if (entry.key.isEmpty) return null;
    return {entry.key: (entry.value.$1, entry.value.$2)};
  }

  static final users =
      <String, (String accountId, String name, String? avatarUrl)>{
        '1': ('1', 'Thọ', null),
        '2': ('2', 'Luân', null),
        '3': ('3', 'Đức', null),
      };

  static final friends =
      <String, (String aUserId, String bUserId, FriendStatus status)>{
        '1': ('1', '2', FriendStatus.accepted),
        '2': ('1', '3', FriendStatus.accepted),
        '3': ('2', '3', FriendStatus.pending),
      };

  static final posts =
      <
        String,
        (String userId, String imageUrl, String? content, DateTime timestamp)
      >{
        '1': (
          '1',
          'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
          null,
          DateTime(2025, 9, 16),
        ),
        '2': (
          '2',
          'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
          'User 2 post',
          DateTime(2025, 9, 16),
        ),
        '3': (
          '3',
          'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
          'User 3 post',
          DateTime(2025, 9, 16),
        ),
      };

  static final shares = <String, (String postId, String userId)>{
    '1': ('2', '1'),
    '2': ('3', '1'),
  };

  static final conversations =
      <
        String,
        (String aUserId, String bUserId, DateTime aLastRead, DateTime bLastRead)
      >{
        '1': ('1', '2', DateTime(2025, 9, 16), DateTime(2025, 9, 16)),
        '2': ('1', '3', DateTime(2025, 9, 16), DateTime(2025, 9, 16)),
      };

  static final messages =
      <
        String,
        (
          String conversationId,
          String senderId,
          String content,
          DateTime timestamp,
          String? emoji,
          String? shareId,
        )
      >{
        '1': ('1', '1', 'Hi', DateTime(2025, 9, 16, 6, 0), null, null),
        '2': (
          '1',
          '2',
          'Hello',
          DateTime(2025, 9, 16, 6, 1),
          '\u2764\uFE0F',
          null,
        ),
        '3': ('1', '1', 'Wow', DateTime(2025, 9, 16, 18, 0), null, '1'),
      };
}