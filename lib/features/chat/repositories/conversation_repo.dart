import 'package:locket_clone/features/chat/entities/conversation.dart';

abstract class ConversationRepository {
  Stream<List<Conversation>> watchChats();
  Future<List<Conversation>> getChats();
  Future<Conversation> getConversationById(String conversationId);
  void dispose();
}
