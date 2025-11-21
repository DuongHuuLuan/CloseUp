class Message {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;
  final String? shareId;
  final String? emoji;
  final bool seen;
  final bool available;
  final DateTime createdAt;
  final DateTime updatedAt;

  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.seen,
    required this.emoji,
    required this.shareId,
    required this.available,
    required this.createdAt,
    required this.updatedAt,
  });

  Message copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? content,
    String? shareId = '',
    String? emoji = '',
    bool? seen,
    bool? available,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Message(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      content: content ?? this.content,
      shareId: (shareId == null) ? shareId : (shareId.isNotEmpty ? senderId : this.shareId),
      emoji: (emoji == null) ? emoji : (emoji.isNotEmpty ? emoji : this.emoji),
      seen: seen ?? this.seen,
      available: available ?? this.available,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
