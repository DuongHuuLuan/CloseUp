class ChatModel {
  final String userId;
  final String name;
  final String? avatarUrl;
  final ChatInfo? info;

  ChatModel({
    required this.userId,
    required this.name,
    this.avatarUrl,
    this.info,
  });
}

class ChatInfo {
  final String lastMessage;
  final DateTime lastTime;
  final bool unread;

  ChatInfo({
    required this.lastMessage,
    required this.lastTime,
    required this.unread,
  });
}
