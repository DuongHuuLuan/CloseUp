import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/profile.dart';

typedef ConversationItem = ({Profile profile, Message? message});
typedef MessageItem = ({Message message, Post? post});

abstract class MessageRepository {
  Stream<List<MessageItem>> watchMessages(String partnerId);
  Future<void> sendMessage(String partnerId, String content);
  Future<void> sendEmoji(Message message, String? emoji);
  Future<void> recallMessage(Message message);
  Future<void> seenMessages(List<MessageItem> messages);
  Stream<List<ConversationItem>> watchConversations();
  Future<List<ConversationItem>> getConversations();
}
