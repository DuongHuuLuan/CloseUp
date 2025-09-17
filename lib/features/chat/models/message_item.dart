class MessageItem {
  final String messageId;
  final String text;
  final DateTime timestamp;
  final LocketReply? locketReply;
  final String? emoji;
  final bool isMine;

  MessageItem({
    required this.messageId,
    required this.text,
    this.locketReply,
    this.emoji,
    required this.timestamp,
    required this.isMine,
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
