import 'package:locket_clone/features/chat/entities/conversation.dart';

abstract class ConversationRepository {
  Stream<List<Conversation>> watchConversations();
  Future<List<Conversation>> getConversations();
  
  void dispose();
}
