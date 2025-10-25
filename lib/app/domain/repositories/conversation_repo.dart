import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/user.dart';

typedef ConversationItem = ({User user, Message? message});

abstract class ConversationRepository {
  Stream<List<ConversationItem>> watchConversations();
  Future<List<ConversationItem>> getConversations();
  void dispose();
}
