import 'package:locket_clone/features/chat/models/chat_model.dart';

abstract class ChatRepository {
  Future<List<ChatModel>> getChats();
}
