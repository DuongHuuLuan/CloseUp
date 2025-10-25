enum FriendStatus { pending, accepted, blocked }

class Friend {
  final String id;
  final String aUserId;
  final String bUserId;
  final FriendStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Friend({
    required this.id,
    required this.aUserId,
    required this.bUserId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
}
