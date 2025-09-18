import 'package:flutter/material.dart';
import 'package:locket_clone/features/chat/models/chat_model.dart';
import 'package:locket_clone/features/chat/repositories/chat_repo.dart';

class ChatViewModel extends ChangeNotifier {
  ChatViewModel(this.repo);
  final ChatRepository repo;
  bool _isLoading = false;
  List<ChatModel> _chats = [];

  List<ChatModel> get chats => _chats;
  bool get isLoading => _isLoading;

  Future<void> loadChats() async {
    _isLoading = true;
    notifyListeners();

    _chats = await repo.getChats();

    _isLoading = false;
    notifyListeners();
  }
}
