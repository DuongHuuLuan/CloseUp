class Share {
  final String id;
  final String postId;
  final String receiverId;
  final String? emoji;
  final DateTime createdAt;
  final DateTime updatedAt;

  Share({
    required this.id,
    required this.postId,
    required this.receiverId,
    required this.emoji,
    required this.createdAt,
    required this.updatedAt,
  });
}
