import 'package:locket_clone/features/chat/entities/message.dart';

abstract class MessageRepository {
  Stream<List<Message>> watchMessages(String partnerId);
  Future<List<Message>> getMessages(String partnerId);
  Future<bool> sendMessage(String partnerId, String content);
  Future<bool> sendEmoji(String messageId, String emoji);
  Future<bool> revokeMessage(String messageId);
  void dispose();
}
