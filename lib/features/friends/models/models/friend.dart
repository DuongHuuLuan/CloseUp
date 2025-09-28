import 'package:locket_clone/features/auth/entities/user.dart';

enum FriendStatus { pending, accepted, blocked }

class Friend {
  final String friendId;
  final FriendStatus status;
  final User friend;

  Friend({
    required this.friendId,
    required this.status,
    required this.friend,
  });
}
