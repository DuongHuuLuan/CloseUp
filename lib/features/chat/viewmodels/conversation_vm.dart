import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/entities/conversation.dart';
import 'package:locket_clone/features/chat/repositories/conversation_repo.dart';

class ConversationViewModel extends ChangeNotifier {
  ConversationViewModel(this.repo) {
    repo.watchConversations().listen((event) {
      _chats = event;
      notifyListeners();
    });
  }

  final ConversationRepository repo;
  bool _isLoading = false;
  List<Conversation> _chats = [];

  List<Conversation> get chats => _chats;
  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _chats = await repo.getConversations();

    _isLoading = false;
    notifyListeners();
  }
}
