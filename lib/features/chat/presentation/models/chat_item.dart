class ChatItem {
  final String userId;
  final String name;
  final String? avatar;
  final ChatStatus? status;

  ChatItem({
    required this.userId,
    required this.name,
    this.avatar,
    this.status
  });
}

class ChatStatus {
  final String lastMessage;
  final DateTime lastTime;
  final bool unread;

  ChatStatus({
    required this.lastMessage,
    required this.lastTime,
    required this.unread,
  });
}
