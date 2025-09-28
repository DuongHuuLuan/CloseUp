import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/entities/conversation.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/chat/repositories/conversation_repo.dart';
import 'package:locket_clone/features/chat/repositories/message_repo.dart';
import 'package:locket_clone/features/friends/models/friend.dart';

class MessageViewModel extends ChangeNotifier {
  MessageViewModel(
    this.conversationRepo,
    this.messageRepo,
    this.conversationId,
  ) {
    messageRepo.watchMessages(conversationId).listen((event) {
      _messages = event;
      notifyListeners();
    });
  }
  final ConversationRepository conversationRepo;
  final MessageRepository messageRepo;
  final String conversationId;

  Conversation _conversation = Conversation(
    conversationId: '',
    partner: Friend(
      friendId: '',
      username: '',
      firstName: 'No',
      lastName: 'Name',
    ),
  );
  Conversation get conversation => _conversation;
  List<Message> _messages = [];
  List<Message> get messages => _messages;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _conversation = await conversationRepo.getConversationById(conversationId);
    _messages = await messageRepo.getMessages(conversationId);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    await messageRepo.sendMessage(conversationId, text.trim());
    await load();
  }
}
