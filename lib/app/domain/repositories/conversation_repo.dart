import 'package:locket_clone/app/domain/models/conversation.dart';

abstract class ConversationRepository {
  Stream<List<Conversation>> watchConversations();
  Future<List<Conversation>> getConversations();
  
  void dispose();
}
