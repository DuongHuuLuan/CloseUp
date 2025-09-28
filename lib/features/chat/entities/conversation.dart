import 'package:locket_clone/features/friends/models/friend.dart';

class Conversation {
  final String conversationId;
  final Friend partner;
  final ConversationInfo? info;

  Conversation({
    required this.conversationId,
    required this.partner,
    this.info,
  });
}

class ConversationInfo {
  final String lastMessage;
  final DateTime lastUpdate;
  final bool unread;

  ConversationInfo({
    required this.lastMessage,
    required this.lastUpdate,
    required this.unread,
  });
}
