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

  Share copyWith({
    String? id,
    String? postId,
    String? receiverId,
    String? emoji = '',
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Share(
      id: id ?? this.id,
      postId: postId ?? this.postId,
      receiverId: receiverId ?? this.receiverId,
      emoji: (emoji == null) ? emoji : (emoji.isNotEmpty ? emoji : this.emoji),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
