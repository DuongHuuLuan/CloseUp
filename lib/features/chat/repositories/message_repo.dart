import 'package:locket_clone/features/chat/entities/message.dart';

abstract class MessageRepository {
  Stream<List<Message>> watchMessages(String conversationId);
  Future<List<Message>> getMessages(String conversationId);
  Future<bool> sendMessage(String conversationId, String text);
  Future<bool> sendEmoji(String conversationId, String messageId, String emoji);
  Future<bool> revokeMessage(String conversationId, String messageId);
  void dispose();
}
