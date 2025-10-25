enum MessageStatus { pending, unread, read, failed }

enum MessageRole { me, partner }

class Message {
  final String messageId;
  final String content;
  final MessageRole role;
  final DateTime timestamp;
  final MessageStatus status;
  final MessageReplyCloseup? messageReplyCloseup;
  final String? emoji;

  Message({
    required this.messageId,
    required this.content,
    required this.role,
    required this.timestamp,
    required this.status,
    this.messageReplyCloseup,
    this.emoji,
  });
}

class MessageReplyCloseup {
  final String shareId;
  final String imageUrl;
  final DateTime timestamp;

  MessageReplyCloseup({
    required this.shareId,
    required this.imageUrl,
    required this.timestamp,
  });
}
