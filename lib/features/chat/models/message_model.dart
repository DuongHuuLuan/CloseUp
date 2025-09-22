enum MessageStatus { pending, success, failed }

enum MessageRole { me, friend }

class MessageModel {
  final String messageId;
  final String text;
  final MessageRole role;
  final DateTime timestamp;
  final MessageStatus status;
  final LocketReply? locketReply;
  final String? emoji;

  MessageModel({
    required this.messageId,
    required this.text,
    required this.role,
    required this.timestamp,
    required this.status,
    this.locketReply,
    this.emoji,
  });
}

class LocketReply {
  final String locketId;
  final String imageUrl;
  final DateTime timestamp;

  LocketReply({
    required this.locketId,
    required this.imageUrl,
    required this.timestamp,
  });
}
