import 'package:locket_clone/features/chat/models/message_model.dart';

abstract class MessageRepo {
  Future<List<MessageModel>> getMessages(String friendId);
  Future<bool> sendMessage(String friendId, MessageModel message);
  Future<bool> sendEmoji(String friendId, String messageId, String emoji);
  Future<bool> revokeMessage(String friendId, String messageId);
}
