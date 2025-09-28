enum MessageStatus { pending, success, failed }

enum MessageRole { me, friend }

class Message {
  final String messageId;
  final String text;
  final MessageRole role;
  final DateTime timestamp;
  final MessageStatus status;
  final LocketReply? closeUpReply;
  final String? emoji;

  Message({
    required this.messageId,
    required this.text,
    required this.role,
    required this.timestamp,
    required this.status,
    this.closeUpReply,
    this.emoji,
  });
}

class LocketReply {
  final String shareId;
  final String imageUrl;
  final DateTime timestamp;

  LocketReply({
    required this.shareId,
    required this.imageUrl,
    required this.timestamp,
  });
}
