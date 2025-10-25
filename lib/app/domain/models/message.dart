enum MessageStatus { pending, unread, read, failed }

class Message {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;
  final MessageStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? shareId;
  final String? emoji;

  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.emoji,
    required this.shareId,
  });
}
