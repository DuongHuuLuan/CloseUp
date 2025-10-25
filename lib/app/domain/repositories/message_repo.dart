import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/message.dart';

typedef MessageItem = ({Message message, Post? post});

abstract class MessageRepository {
  Stream<List<MessageItem>> watchMessages(String partnerId);
  Future<List<MessageItem>> getMessages(String partnerId);
  Future<bool> sendMessage(String partnerId, String content);
  Future<bool> sendEmoji(String messageId, String emoji);
  Future<bool> revokeMessage(String messageId);
  void dispose();
}
